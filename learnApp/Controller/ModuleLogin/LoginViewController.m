//
//  LoginViewController.m
//  learnApp
//
//  Created by Ringme on 30/9/25.
//

#import "LoginViewController.h"

@interface LoginViewController ()
@property (strong, nonatomic)IBOutlet UIStackView *mainStack;
@property (strong, nonatomic)IBOutlet UIStackView *iconStack;
@property (strong, nonatomic)IBOutlet UIStackView *signUpStack;
@property (strong, nonatomic)IBOutlet UIImageView *icon;
@property (strong, nonatomic)IBOutlet UIImageView *brand;
@property (strong, nonatomic)IBOutlet UILabel *lbSignIn;
@property (strong, nonatomic)IBOutlet UILabel *lbEnterMail;
@property (strong, nonatomic)IBOutlet UILabel *lbMail;
@property (strong, nonatomic)IBOutlet UILabel *lbPassword;
@property (strong, nonatomic)IBOutlet UILabel *lbForgetPassword;
@property (strong, nonatomic)IBOutlet UILabel *lbHaveAAccount;
@property (strong, nonatomic)IBOutlet UILabel *lbSignUp;
@property (strong, nonatomic)IBOutlet UITextField *tfEmail;
@property (strong, nonatomic)IBOutlet UITextField *tfPassword;
@property (strong, nonatomic)IBOutlet UIButton *btnLogin;
@property (strong, nonatomic)IBOutlet UIButton *btnGogle;
@property (strong, nonatomic)IBOutlet UIButton *btnFacebook;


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
    self.lbEnterMail.text= @"Enter your email and password to log in";
    self.lbMail.text= @"Email";
    self.lbPassword.text= @"Password";
    self.lbForgetPassword.text= @"Forgot password?";
    self.lbHaveAAccount.text= @"Don't have a account?";
    self.lbSignUp.text= @"Sign up";
        [
            self.btnLogin setTitle:@"Login" forState:UIControlStateNormal
        ];
    [self.btnLogin setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];

    // Màu nền
    self.btnLogin.backgroundColor = [UIColor systemBlueColor];

    // Border
    self.btnLogin.layer.borderColor = [UIColor whiteColor].CGColor;
    self.btnLogin.layer.borderWidth = 2.0;

    // Bo góc
    self.btnLogin.layer.cornerRadius = 10.0;
    self.btnLogin.clipsToBounds = YES;
    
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

