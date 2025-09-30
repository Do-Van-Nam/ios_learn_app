//
//  ProfileViewController.m
//  learnApp
//
//  Created by Ringme on 22/9/25.
//
#import "ProfileViewController.h"
#import "ModalViewController.h"
#import "../AppDelegate.h"
@interface ProfileViewController()<ModalViewControllerDelegate>
@property (nonatomic,strong) NSArray * items;
@property (nonatomic,strong) NSArray * notes;
@property (nonatomic, strong) UICollectionView *collectionView;
@property (nonatomic, strong) UITableView *tableView;
@end

@implementation ProfileViewController
-(void)viewDidLoad{
    [super viewDidLoad];
    [self fetchNote];
    self.view.backgroundColor = [UIColor whiteColor];
    self.items = @[@"nam",@"khoi",@"phong",@"nam",@"khoi",@"phong",@"nam",@"khoi",@"phong",];
    
    UICollectionViewFlowLayout	*layout = [[UICollectionViewFlowLayout alloc]init];
    layout.itemSize = CGSizeMake(80, 80 );
    layout.minimumLineSpacing = 20;
    layout.minimumInteritemSpacing  = 10;
    layout.sectionInset = UIEdgeInsetsMake(20, 20, 20, 20);
    
    self.collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
    self.collectionView.delegate=self;
    self.collectionView.dataSource=self;
    self.collectionView.backgroundColor = [UIColor whiteColor];
    self.collectionView.translatesAutoresizingMaskIntoConstraints=NO;
    [self.collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:@"cellId"];
    
    [self.view addSubview:self.collectionView];
    
    
    
    UIButton *btn = [UIButton  buttonWithType:UIButtonTypeSystem];
    [btn setTitle:@"+ Add Note" forState:UIControlStateNormal];
    [btn addTarget:self action:@selector(openModal) forControlEvents:UIControlEventTouchUpInside];
    btn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:btn];
    
    self.tableView = [[UITableView alloc] initWithFrame:self.view.bounds style:UITableViewStylePlain];
    self.tableView.delegate =self;
    self.tableView.dataSource = self;
    self.tableView.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.tableView];
    
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSString *pickItem = [defaults objectForKey:@"pickItem"];
    
    UILabel *pickLabel = [[UILabel alloc]init];
    pickLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    pickLabel.textAlignment = NSTextAlignmentRight;
    pickLabel.text = pickItem;
    pickLabel.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:pickLabel];
    
   
    [NSLayoutConstraint activateConstraints:@[

        [btn.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [btn.topAnchor constraintEqualToAnchor:self.view.topAnchor constant:50],
        
        [self.tableView.topAnchor constraintEqualToAnchor:btn.bottomAnchor constant:20],
        [self.tableView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
            [self.tableView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.tableView.heightAnchor constraintEqualToConstant:1000],

        
        
        [self.collectionView.topAnchor constraintEqualToAnchor:self.tableView.bottomAnchor constant:20],
                [self.collectionView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
                [self.collectionView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
//                [self.collectionView.bottomAnchor constraintEqualToAnchor:self.view.bottomAnchor],
        [self.collectionView.heightAnchor constraintEqualToConstant:250],
        [pickLabel.topAnchor constraintEqualToAnchor:self.collectionView.bottomAnchor constant:20],
        
        
        
        
    ]
    ];
    
    
}
-(NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.notes.count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *cellId = @"cellId";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:cellId];
    if (!cell) {
        cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleDefault reuseIdentifier:cellId];
    }
    NSManagedObject *note = self.notes[indexPath.row];
    cell.textLabel.text = [note valueForKey:@"content"];
   
    return cell;
}
#pragma mark - UITableViewDelegate

// Xử lý khi chọn hàng
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSLog(@"Bạn chọn: %@", self.items[indexPath.row]);
    NSManagedObject *note = self.notes[indexPath.row];
    ModalViewController *md = [[ModalViewController alloc]init];
    md.type = ModalTypeEdit;
    md.note = note;
    md.delegate = self;
    md.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [self presentViewController: md animated:YES completion:nil];
    
}


#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.items.count;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"cellId" forIndexPath:indexPath];
    
    // Xóa subview cũ (tránh chồng text)
    for (UIView *sub in cell.contentView.subviews) {
        [sub removeFromSuperview];
    }
    
    // Tạo label để hiển thị emoji
    UILabel *label = [[UILabel alloc] initWithFrame:cell.contentView.bounds];
    label.text = self.items[indexPath.item];
    label.textAlignment = NSTextAlignmentCenter;
    label.font = [UIFont systemFontOfSize:40];
    
    [cell.contentView addSubview:label];
    
    cell.backgroundColor = [UIColor colorWithWhite:0.95 alpha:1];
    cell.layer.cornerRadius = 10;
    
    return cell;
}

#pragma mark - UICollectionViewDelegate

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    NSLog(@"Bạn chọn: %@", self.items[indexPath.item]);
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setObject:self.items[indexPath.item] forKey:@"pickItem"];
}

-(void)openModal{
    ModalViewController *md = [[ModalViewController alloc]init];
    md.type = ModalTypeAdd;

    md.delegate = self;
    md.modalPresentationStyle = UIModalPresentationOverFullScreen;
    [self presentViewController: md animated:YES completion:nil];
}


- (void)fetchNote {
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;

    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"NoteItem"];
    NSError *error = nil;
    self.notes = [context executeFetchRequest:fetchRequest error:&error];

    if (error) {
        NSLog(@"Lỗi khi lấy dữ liệu: %@", error.localizedDescription);
    } else {
        NSLog(@"Da lay du lieu ");
        NSLog(@"%@",self.notes);
    }
}

-(void)didAddNote{
    [self fetchNote];
    [self.tableView reloadData];
}

@end
