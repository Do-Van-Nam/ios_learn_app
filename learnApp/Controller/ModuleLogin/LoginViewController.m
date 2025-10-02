//
//  LoginViewController.m
//  learnApp
//
//  Created by Ringme on 30/9/25.
//

#import "LoginViewController.h"
#import "../ModuleSignUp/SignUpViewController.h"

@interface LoginViewController ()
@property (weak, nonatomic)IBOutlet UIStackView *mainStack;
@property (weak, nonatomic)IBOutlet UIStackView *iconStack;
@property (weak, nonatomic)IBOutlet UIStackView *signUpStack;
@property (weak, nonatomic)IBOutlet UIImageView *icon;
@property (weak, nonatomic)IBOutlet UIImageView *brand;
@property (weak, nonatomic)IBOutlet UILabel *lbSignIn;
@property (weak, nonatomic)IBOutlet UILabel *lbEnterMail;
@property (weak, nonatomic)IBOutlet UILabel *lbMail;
@property (weak, nonatomic)IBOutlet UILabel *lbPassword;
@property (weak, nonatomic)IBOutlet UILabel *lbForgetPassword;
@property (weak, nonatomic)IBOutlet UILabel *lbHaveAAccount;
@property (weak, nonatomic)IBOutlet UIButton *btnSignUp;
@property (weak, nonatomic)IBOutlet UITextField *tfEmail;
@property (weak, nonatomic)IBOutlet UITextField *tfPassword;
@property (weak, nonatomic)IBOutlet UIButton *btnLogin;
@property (weak, nonatomic)IBOutlet UIButton *btnGogle;
@property (weak, nonatomic)IBOutlet UIButton *btnFacebook;


@end

@implementation LoginViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    // Do any additional setup after loading the view from its nib.
}
-(void) setupUI{
    self.icon.image = [UIImage imageNamed:@"ic_brand"];
    self.brand.image = [UIImage imageNamed:@"brand"];
    self.lbSignIn.text= @"Sign in to your Account";
    self.lbSignIn.font = [UIFont boldSystemFontOfSize:24];
    self.lbSignIn.numberOfLines = 2;
    self.lbEnterMail.text= @"Enter your email and password to log in";
    self.lbMail.text= @"Email";
    self.lbPassword.text= @"Password";
    self.lbForgetPassword.text= @"Forgot password ?";
    self.lbForgetPassword.textColor=[UIColor systemBlueColor];
    self.lbHaveAAccount.text= @"Don't have a account?";
        [self.btnLogin setTitle:@"Login" forState:UIControlStateNormal];
    
        [self.btnSignUp setTitle:@"Sign up" forState:UIControlStateNormal];
    [self.btnLogin setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];

    // Màu nền
    self.btnLogin.backgroundColor = [UIColor systemBlueColor];

    // Border
    self.btnLogin.layer.borderColor = [UIColor whiteColor].CGColor;
    self.btnLogin.layer.borderWidth = 2.0;

    // Bo góc
    self.btnLogin.layer.cornerRadius = 10.0;
    self.btnLogin.clipsToBounds = YES;
    self.tfPassword.secureTextEntry = YES;
    // Tạo nút "eye"
    UIButton *toggleButton = [UIButton buttonWithType:UIButtonTypeCustom];
    UIImage *icon = [UIImage imageNamed:@"ic_eye"];
    CGSize newSize = CGSizeMake(20, 20);
    UIGraphicsBeginImageContextWithOptions(newSize, NO, 0.0);
    [icon drawInRect:CGRectMake(0, 0, newSize.width, newSize.height)];
    UIImage *resizedIcon = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    [toggleButton setImage:resizedIcon forState:UIControlStateNormal];
    [toggleButton setImage:resizedIcon forState:UIControlStateSelected];
    toggleButton.frame = CGRectMake(5, 0, 30, 30);
    UIView *paddingView1 = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 36, 30)];
    toggleButton.center = paddingView1.center;
    [paddingView1 addSubview:toggleButton];
    // Gắn nút vào bên phải textfield
    self.tfPassword.rightView = paddingView1;
    self.tfPassword.rightViewMode = UITextFieldViewModeAlways;

    // Action toggle
    [toggleButton addTarget:self action:@selector(togglePasswordVisibility:) forControlEvents:UIControlEventTouchUpInside];
    [self.btnSignUp addTarget:self action:@selector(goToSignUp) forControlEvents:UIControlEventTouchUpInside];
    
    [self.btnGogle setTitle:@"Continue with Google" forState:UIControlStateNormal];
    [self.btnFacebook setTitle:@"Continue with Facebook" forState:UIControlStateNormal];

}
- (void)togglePasswordVisibility:(UIButton *)sender {
    sender.selected = !sender.selected;
    self.tfPassword.secureTextEntry = !sender.selected;
}
-(void) goToSignUp{
//    SignUpViewController *signUpVc = [[SignUpViewController alloc]init];
    SignUpViewController *signUpVc = [[SignUpViewController alloc] initWithNibName:@"SignUpViewController" bundle:nil];
    [self.navigationController pushViewController:signUpVc animated:true];
//    [self presentViewController:signUpVc animated:YES completion:nil];
    NSLog(@"gotosignup");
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

