//
//  PersonalViewController.m
//  learnApp
//
//  Created by Ringme on 26/9/25.
//

#import "PersonalViewController.h"
#import "../AppDelegate.h"
#import "../SceneDelegate.h"
#import "LoginViewController.h"
#import "../LanguageManager.h"
#import <SDWebImage/SDWebImage.h>
#import "../Component/VideoCell.h"
#import "WatchVideoViewController.h"

@interface PersonalViewController ()<NSFetchedResultsControllerDelegate>
@property(nonatomic,strong)UITextField *userNameTextField;
@property(nonatomic,strong)UITextField *passwordTextField;
@property (nonatomic,strong)NSManagedObjectID *objID;
@property (nonatomic,strong)NSMutableString *currentUserName;
@property (nonatomic,strong)UICollectionView *videoCollection;
@property (nonatomic,strong)NSFetchedResultsController *fetchedResultsController;
@property (nonatomic,strong) NSMutableArray * videos;
@end

@implementation PersonalViewController
- (void)viewDidLoad {
    [super viewDidLoad];
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    // 1. Tạo fetch request
        NSFetchRequest *fetchRequest = [Video fetchRequest]; // Video là NSManagedObject subclass
        fetchRequest.predicate = [NSPredicate predicateWithFormat:@"isLiked == YES"];
        fetchRequest.sortDescriptors = @[[NSSortDescriptor sortDescriptorWithKey:@"title" ascending:YES]];

        // 2. Tạo NSFetchedResultsController
        self.fetchedResultsController = [[NSFetchedResultsController alloc] initWithFetchRequest:fetchRequest
                                                                            managedObjectContext:context
                                                                              sectionNameKeyPath:nil
                                                                                       cacheName:nil];
        self.fetchedResultsController.delegate = self;

        // 3. Thực hiện fetch
        NSError *error = nil;
        if (![self.fetchedResultsController performFetch:&error]) {
            NSLog(@"Failed to fetch videos: %@", error);
        } else {
            NSLog(@"Fetched liked videos: %lu", (unsigned long)self.fetchedResultsController.fetchedObjects.count);
        }
    
    
   
    [self fetchLikedVideo];
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *uriString = [defaults stringForKey:@"userId"];
    NSMutableString *username = [NSMutableString string];
    NSMutableString *password = [NSMutableString string];
    self.currentUserName   = [NSMutableString string];
    
    if (uriString) {
        NSURL *uri = [NSURL URLWithString:uriString];
        NSPersistentStoreCoordinator *coordinator = context.persistentStoreCoordinator;
        self.objID = [coordinator managedObjectIDForURIRepresentation:uri];
        
        if (self.objID) {
            NSError *error = nil;
            NSManagedObject *user = [context existingObjectWithID:self.objID error:&error];
            if (user) {
                [username setString:[user valueForKey:@"username"]];
                [self.currentUserName setString:[user valueForKey:@"username"]];
                [password setString:[user valueForKey:@"password"]];
                NSLog(@"user loaded");
            }
        }
    }
    
    self.userNameTextField  = [[UITextField alloc]init];
    self.userNameTextField.translatesAutoresizingMaskIntoConstraints = NO;
    self.userNameTextField.borderStyle = UITextBorderStyleRoundedRect;
    self.userNameTextField.placeholder = @"Enter username";
    self.userNameTextField.text = username;
    self.userNameTextField.textColor = [UIColor blackColor];
    self.userNameTextField.backgroundColor = [UIColor whiteColor];
    self.userNameTextField.font = [UIFont systemFontOfSize:16];
    self.userNameTextField.clearButtonMode = UITextFieldViewModeWhileEditing; // hiện nút X khi nhập
    self.userNameTextField.returnKeyType = UIReturnKeyDone; // phím return
    
    
    self.passwordTextField  = [[UITextField alloc]init];
    self.passwordTextField.translatesAutoresizingMaskIntoConstraints = NO;
    self.passwordTextField.borderStyle = UITextBorderStyleRoundedRect;
    self.passwordTextField.placeholder = @"Enter username";
    self.passwordTextField.textColor = [UIColor blackColor];
    self.passwordTextField.text = password;
    self.passwordTextField.backgroundColor = [UIColor whiteColor];
    self.passwordTextField.font = [UIFont systemFontOfSize:16];
    self.passwordTextField.clearButtonMode = UITextFieldViewModeWhileEditing; // hiện nút X khi nhập
    self.passwordTextField.returnKeyType = UIReturnKeyDone; // phím return
    self.passwordTextField.secureTextEntry = YES;
    
    UIButton* saveBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    saveBtn.translatesAutoresizingMaskIntoConstraints = NO;
    
    [saveBtn setTitle:[[LanguageManager shared] localizedStringForKey:@"save"] forState:UIControlStateNormal];
    [saveBtn addTarget:self action:@selector(saveAction) forControlEvents:UIControlEventTouchUpInside];
    
    
    UIButton*  logoutBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    logoutBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [logoutBtn setTitle:NSLocalizedString(@"logout", @"Greeting text") forState:UIControlStateNormal];
    [logoutBtn addTarget:self action:@selector(logoutAction) forControlEvents:UIControlEventTouchUpInside];
    
    UIImageView *personalImage = [[UIImageView alloc]initWithFrame:CGRectMake(100, 100, 80, 80)];
    personalImage.image= [UIImage imageNamed:@"avatar"];
    personalImage.contentMode = UIViewContentModeScaleAspectFill;
    personalImage.clipsToBounds = YES;
    // Bo tròn
    personalImage.layer.cornerRadius = personalImage.frame.size.width / 2.0;
    personalImage.layer.masksToBounds = YES;
    // Viền trắng xung quanh (nếu muốn)
    personalImage.layer.borderWidth = 2.0;
    personalImage.layer.borderColor = [UIColor whiteColor].CGColor;
    personalImage.translatesAutoresizingMaskIntoConstraints = NO;
    
    UIButton *menuButton = [UIButton buttonWithType:UIButtonTypeSystem];
    menuButton.frame = CGRectMake(50, 200, 200, 40);
    [menuButton setTitle:@"Change language" forState:UIControlStateNormal];
    
    UIAction *option1 = [UIAction actionWithTitle:@"English" image:nil identifier:nil handler:^(__kindof UIAction * _Nonnull action) {
        [menuButton setTitle:@"English" forState:UIControlStateNormal];
        [[LanguageManager shared] setLanguage:@"en"];
        UIWindowScene *windowScene = (UIWindowScene *)[UIApplication sharedApplication].connectedScenes.allObjects.firstObject;
        SceneDelegate *sceneDelegate = (SceneDelegate *)windowScene.delegate;
        
        sceneDelegate.window.rootViewController = [sceneDelegate createTabBarController];
    }];
    UIAction *option2 = [UIAction actionWithTitle:@"Vietnamese" image:nil identifier:nil handler:^(__kindof UIAction * _Nonnull action) {
        [menuButton setTitle:@"Vietnamese" forState:UIControlStateNormal];
        [[LanguageManager shared] setLanguage:@"vi"];
        UIWindowScene *windowScene = (UIWindowScene *)[UIApplication sharedApplication].connectedScenes.allObjects.firstObject;
        SceneDelegate *sceneDelegate = (SceneDelegate *)windowScene.delegate;
        
        sceneDelegate.window.rootViewController = [sceneDelegate createTabBarController];
    }];
    menuButton.menu = [UIMenu menuWithTitle:@"" children:@[option1, option2]];
    menuButton.showsMenuAsPrimaryAction = YES; // nhấn là xổ menu
    
    UIView *temp = [[UIView alloc]init];
    UIStackView *languageStack = [[UIStackView alloc]initWithArrangedSubviews:@[temp,menuButton]];
    
    languageStack.axis  = UILayoutConstraintAxisHorizontal;
    languageStack.alignment = UIStackViewAlignmentFill;
    [self.view addSubview:languageStack];
    languageStack.translatesAutoresizingMaskIntoConstraints = NO;
    
    UIStackView *stackView = [[UIStackView alloc]initWithArrangedSubviews:@[personalImage,self.userNameTextField,self.passwordTextField, saveBtn,logoutBtn]];
    stackView.axis = UILayoutConstraintAxisVertical;
    stackView.spacing = 10;
    stackView.alignment = UIStackViewAlignmentCenter;
    [self.view addSubview:stackView];
    stackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    // Layout
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.minimumLineSpacing = 10;      // khoảng cách giữa các hàng
    layout.minimumInteritemSpacing = 10; // khoảng cách giữa các cột
    layout.sectionInset = UIEdgeInsetsMake(10, 10, 10, 10);
    
    // UICollectionView
    self.videoCollection = [[UICollectionView alloc] initWithFrame:self.view.bounds collectionViewLayout:layout];
    self.videoCollection.backgroundColor = [UIColor whiteColor];
    self.videoCollection.delegate = self;
    self.videoCollection.dataSource = self;
    self.videoCollection.translatesAutoresizingMaskIntoConstraints = NO;
    
    // Đăng ký cell
    [self.videoCollection registerClass:[VideoCell class] forCellWithReuseIdentifier:@"videoCell"];
    
    [self.view addSubview:self.videoCollection];
    
    UILabel *titleLabel = [[UILabel alloc]init];
    titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
    
    titleLabel.text = @"Liked Video";
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    titleLabel.numberOfLines = 1; // chỉ 1 dòng
    titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    [self.view addSubview:titleLabel];
    
    [NSLayoutConstraint activateConstraints:@[
        [languageStack.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor ],
        [languageStack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [stackView.topAnchor constraintEqualToAnchor:self.view.topAnchor constant:60],
        [stackView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [stackView.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.view.leadingAnchor constant:20],
        [stackView.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-20],
        [saveBtn.trailingAnchor constraintEqualToAnchor:stackView.trailingAnchor constant:-20],
        [titleLabel.topAnchor constraintEqualToAnchor:stackView.bottomAnchor constant:10],
        [titleLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:10],
        
        [self.videoCollection.topAnchor constraintEqualToAnchor:titleLabel.bottomAnchor constant:20],
        [self.videoCollection.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.videoCollection.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.videoCollection.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        
        
        [self.userNameTextField.widthAnchor constraintEqualToConstant:200],
        [self.passwordTextField.widthAnchor constraintEqualToConstant:200],
        [personalImage.widthAnchor constraintEqualToConstant:80],
        [personalImage.heightAnchor constraintEqualToConstant:80],
    ]];
    
}
-(void)logoutAction{
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setBool:NO forKey:@"loggedIn"];
    [defaults setObject:@"" forKey:@"userId"];
    
    UIWindowScene *windowScene = (UIWindowScene *)[UIApplication sharedApplication].connectedScenes.allObjects.firstObject;
    SceneDelegate *sceneDelegate = (SceneDelegate *)windowScene.delegate;
    
    
    UIViewController *loginVC = [[LoginViewController1 alloc] init];
    sceneDelegate.window.rootViewController = loginVC;
}
- (void)saveAction{
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"User"];
    NSError *error = nil;
    // Thêm điều kiện lọc với NSPredicate
    fetchRequest.predicate = [NSPredicate predicateWithFormat:@"username == %@", self.userNameTextField.text];
    
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    NSLog(@"%@  %@",self.currentUserName,self.userNameTextField.text);
    if (error || (results.count > 0 && ![self.currentUserName isEqualToString:self.userNameTextField.text])) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Change info Failed"
                                                                       message:@"User already exist!"
                                                                preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"Try again"
                                                           style:UIAlertActionStyleDefault
                                                         handler:^(UIAlertAction * _Nonnull action) {
            NSLog(@"sign up failed");
        }];
        
        [alert addAction:okAction];
        
        // Hiển thị alert (trong 1 UIViewController)
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    // Lấy đối tượng từ objectID
    NSManagedObject *user = [context existingObjectWithID:self.objID error:&error];
    if (user && !error) {
        // Thay đổi các trường
        [user setValue:self.userNameTextField.text forKey:@"username"];
        [user setValue:self.passwordTextField.text forKey:@"password"];
        
        // Lưu lại
        if ([context save:&error]) {
            NSLog(@"Update thành công!");
            UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Change info Success"
                                                                           message:@"User info changed!"
                                                                    preferredStyle:UIAlertControllerStyleAlert];
            UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"OK"
                                                               style:UIAlertActionStyleDefault
                                                             handler:^(UIAlertAction * _Nonnull action) {
                NSLog(@"changed info success");
            }];
            
            [alert addAction:okAction];
            
            // Hiển thị alert (trong 1 UIViewController)
            [self presentViewController:alert animated:YES completion:nil];
            return;
        } else {
            NSLog(@"Lỗi khi lưu: %@", error.localizedDescription);
        }
    } else {
        NSLog(@"Không tìm thấy object hoặc lỗi: %@", error.localizedDescription);
    }
    
}
/*
 #pragma mark - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 - (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
 // Get the new view controller using [segue destinationViewController].
 /url
 // Pass the selected object to the new view controller.
 }
 */
#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    //    return 1;  //ví dụ có 20 video
    return self.videos.count; // ví dụ có 20 video
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    VideoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"videoCell" forIndexPath:indexPath];
    Video *video = self.videos[indexPath.row];
    [cell setVideo:video];
    
    return cell;
}

#pragma mark - UICollectionViewDelegateFlowLayout

// Tính kích thước item
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    CGFloat padding = 10; // khoảng cách giữa các cell
    CGFloat totalSpacing = padding * 3; // trái + phải + khoảng cách giữa 2 cell
    
    CGFloat width = (collectionView.frame.size.width - totalSpacing) / 2;
    return CGSizeMake(width, width * 0.75); // tỷ lệ 4:3 (chiều cao tùy bạn)
}

#pragma mark - UICollectionViewDelegate

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    Video *video = self.videos[indexPath.row];
    WatchVideoViewController *watchView = [[WatchVideoViewController alloc] initWithVideo:video];
    watchView.delegate =self;
    [self.navigationController pushViewController:watchView animated:true];
}

-(void)fetchLikedVideo{
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    NSError *error = nil;
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"Video"];
    self.videos = [[context executeFetchRequest:fetchRequest error:&error]mutableCopy];
    if(error|| self.videos<=0){
        NSLog(@"loi hoac khong co du lieu ");
    }else{
        NSPredicate *predicate = [NSPredicate predicateWithFormat:@"isLiked == YES"];
        self.videos = [[self.videos filteredArrayUsingPredicate:predicate] mutableCopy];
        NSLog(@"da loc cac video duoc like");
    }
}

-(void)didToggleLike{
    NSLog(@"lay lai du lieu ");
    [self fetchLikedVideo];
    [self.videoCollection reloadData];
}
- (void)controllerDidChangeContent:(NSFetchedResultsController *)controller {
    [self fetchLikedVideo];
    [self.videoCollection reloadData];
}
@end

