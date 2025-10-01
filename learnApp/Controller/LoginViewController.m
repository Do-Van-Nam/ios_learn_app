//
//  LoginViewController.m
//  learnApp
//
//  Created by Ringme on 26/9/25.
//

#import "LoginViewController.h"
#import "../AppDelegate.h"
#import "../SceneDelegate.h"
#import "HomeViewController.h"

@interface LoginViewController1 ()
@property (nonatomic,strong) UITextField * userNameTextField;
@property (nonatomic,strong) UITextField * passwordTextField;
@property (nonatomic,strong) UIButton * loginBtn;
@property (nonatomic,strong) UIButton * signUpBtn;
@end

@implementation LoginViewController1

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=[UIColor whiteColor];
    
    UILabel *userNameLabel = [[UILabel alloc]init];
    [userNameLabel setText:NSLocalizedString(@"username", @"Greeting text")];
    
    
    UILabel *   passwordLabel = [[UILabel alloc]init];
    [passwordLabel setText:@"Password"];
    
    // Do any additional setup after loading the view.
    self.userNameTextField  = [[UITextField alloc]init];
    self.userNameTextField.translatesAutoresizingMaskIntoConstraints = NO;
    self.userNameTextField.borderStyle = UITextBorderStyleRoundedRect;
    self.userNameTextField.placeholder = @"Enter username";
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
    self.passwordTextField.backgroundColor = [UIColor whiteColor];
    self.passwordTextField.font = [UIFont systemFontOfSize:16];
    self.passwordTextField.clearButtonMode = UITextFieldViewModeWhileEditing; // hiện nút X khi nhập
    self.passwordTextField.returnKeyType = UIReturnKeyDone; // phím return
    self.passwordTextField.secureTextEntry = YES; // phím return
    
    
    self.loginBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.loginBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.loginBtn setTitle:NSLocalizedString(@"login", @"Greeting text") forState:UIControlStateNormal];
    [self.loginBtn addTarget:self action:@selector(loginAction) forControlEvents:UIControlEventTouchUpInside];
    
    
    self.signUpBtn = [UIButton buttonWithType:UIButtonTypeSystem];
    self.signUpBtn.translatesAutoresizingMaskIntoConstraints = NO;
    [self.signUpBtn setTitle:NSLocalizedString(@"signup", @"Greeting text") forState:UIControlStateNormal];
    [self.signUpBtn addTarget:self action:@selector(signUpAction) forControlEvents:UIControlEventTouchUpInside];
    
    UIStackView * btnStack = [[UIStackView alloc] initWithArrangedSubviews:@[self.loginBtn,self.signUpBtn]];
    btnStack.axis = UILayoutConstraintAxisHorizontal;
    btnStack.spacing = 10;
    btnStack.distribution = UIStackViewDistributionFillEqually;
    
    UIStackView * stackView = [[UIStackView alloc] initWithArrangedSubviews:@[userNameLabel,self.userNameTextField,passwordLabel,self.passwordTextField,btnStack]];
    stackView.axis = UILayoutConstraintAxisVertical;
    stackView.spacing = 10;
    
    [self.view addSubview:stackView];
    stackView.translatesAutoresizingMaskIntoConstraints = NO;
    [NSLayoutConstraint activateConstraints:@[
        [stackView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [stackView.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        [stackView.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.view.leadingAnchor constant:20],
        [stackView.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-20],
        [self.userNameTextField.widthAnchor constraintEqualToConstant:200],
        [self.passwordTextField.widthAnchor constraintEqualToConstant:200],
    ]];
    
}
- (void)loginAction{
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"User"];
    
    // Thêm điều kiện lọc với NSPredicate
    fetchRequest.predicate = [NSPredicate predicateWithFormat:@"username == %@ && password == %@", self.userNameTextField.text,self.passwordTextField.text];
    
    NSError *error = nil;
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    
    if (error || results.count == 0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Login Failed"
                                                                       message:@"Username or Password incorrect"
                                                                preferredStyle:UIAlertControllerStyleAlert];
        
        
        
        // Nút OK
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"Try again"
                                                           style:UIAlertActionStyleDefault
                                                         handler:^(UIAlertAction * _Nonnull action) {
            NSLog(@"login failed");
        }];
        
        [alert addAction:okAction];
        
        // Hiển thị alert (trong 1 UIViewController)
        [self presentViewController:alert animated:YES completion:nil];
        return;
    }
    // Đổi sang TabBar
    // AppDelegate *appDelegate = (AppDelegate *)UIApplication.sharedApplication.delegate;
    NSManagedObject *user = results[0];
    NSManagedObjectID *objectID = user.objectID;

    // Lấy URL từ objectID
    NSURL *uri = [objectID URIRepresentation];
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    [defaults setBool:YES forKey:@"loggedIn"];
    [defaults setObject:uri.absoluteString forKey:@"userId"];
    
    UIWindowScene *windowScene = (UIWindowScene *)[UIApplication sharedApplication].connectedScenes.allObjects.firstObject;
    SceneDelegate *sceneDelegate = (SceneDelegate *)windowScene.delegate;
    
    sceneDelegate.window.rootViewController = [sceneDelegate createTabBarController]; return;   
    
}
- (void)signUpAction{
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"User"];
    
    // Thêm điều kiện lọc với NSPredicate
    fetchRequest.predicate = [NSPredicate predicateWithFormat:@"username == %@", self.userNameTextField.text];
    
    NSError *error = nil;
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    
    if (error || results.count > 0) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sign up Failed"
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
    
    NSManagedObject *user = [NSEntityDescription insertNewObjectForEntityForName:@"User"
                                                          inManagedObjectContext:context];
    [user setValue:self.userNameTextField.text forKey:@"username"];
    [user setValue:self.passwordTextField.text forKey:@"password"];
    
    
    if (![context save:&error]) {
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sign up Failed"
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
        NSLog(@"Lỗi lưu: %@", error);
        return;
        
    }else{
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"Sign up Successful"
                                                                       message:@"Please login with your account!"
                                                                preferredStyle:UIAlertControllerStyleAlert];
        UIAlertAction *okAction = [UIAlertAction actionWithTitle:@"Okay"
                                                           style:UIAlertActionStyleDefault
                                                         handler:^(UIAlertAction * _Nonnull action) {
            NSLog(@"sign up success");
        }];
        
        [alert addAction:okAction];
        
        // Hiển thị alert (trong 1 UIViewController)
        [self presentViewController:alert animated:YES completion:nil];
        NSLog(@"luu note thanh cong");
        return;
        
    }
}
/*
 #pragma mark - Navigation
 
 // In a storyboard-based application, you will often want to do a little preparation before navigation
 - (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
 // Get the new view controller using [segue destinationViewController].
 // Pass the selected object to the new view controller.
 }
 */

@end
