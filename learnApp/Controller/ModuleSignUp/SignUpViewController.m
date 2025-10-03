//
//  SignUpViewController.m
//  learnApp
//
//  Created by Ringme on 2/10/25.
//

#import "SignUpViewController.h"
#import "../ModuleLogin/LoginViewController.h"
#import <IQDropDownTextField/IQDropDownTextField.h>
#import "../../Component/CountryDropdown.h"

@interface SignUpViewController ()

@property (strong, nonatomic) UIDatePicker *datePicker;
@property (strong, nonatomic) CountryDropdown *countryDropdown;

@property (weak, nonatomic)IBOutlet UIStackView *mainStack;
@property (weak, nonatomic)IBOutlet UIStackView *iconStack;
@property (weak, nonatomic)IBOutlet UIStackView *signUpStack;


@property (weak, nonatomic)IBOutlet UILabel *lbSignIn;
@property (weak, nonatomic)IBOutlet UILabel *lbEnterMail;
@property (weak, nonatomic)IBOutlet UILabel *lbFullName;
@property (weak, nonatomic)IBOutlet UILabel *lbMail;
@property (weak, nonatomic)IBOutlet UILabel *lbBod;
@property (weak, nonatomic)IBOutlet UILabel *lbPhone;
@property (weak, nonatomic)IBOutlet UILabel *lbPassword;
@property (weak, nonatomic)IBOutlet UILabel *lbHaveAAccount;

@property (weak, nonatomic)IBOutlet UITextField *tfFullname;
@property (weak, nonatomic)IBOutlet UITextField *tfMail;
@property (weak, nonatomic)IBOutlet UITextField *tfBod;
@property (weak, nonatomic)IBOutlet UITextField *tfPhone;
@property (weak, nonatomic)IBOutlet UITextField *tfPassword;

@property (weak, nonatomic)IBOutlet UIButton *btnBack;
@property (weak, nonatomic)IBOutlet UIButton *btnSignUp;
@property (weak, nonatomic)IBOutlet UIButton *btnLogin;

@end

@implementation SignUpViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    [self setupUI];
    // Do any additional setup after loading the view from its nib.
}
-(void) setupUI{
    self.navigationItem.hidesBackButton = YES;
    self.lbSignIn.text= @"Sign up";
    self.lbSignIn.font = [UIFont boldSystemFontOfSize:24];
    self.lbSignIn.numberOfLines = 2;
    self.lbEnterMail.text= @"Create an account to continue!";
    self.lbFullName.text= @"Full Name";
    self.lbMail.text= @"Email";
    self.lbBod.text= @"Birth of date";
    self.lbPhone.text= @"Phone Number";
    self.lbPassword.text= @"Password";
    self.lbHaveAAccount.text= @"Already have an account ?";
    [self.btnLogin setTitle:@"Register" forState:UIControlStateNormal];
    [self.btnSignUp setTitle:@"Login" forState:UIControlStateNormal];
    NSLog(@"da chay den set signup");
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
    toggleButton.imageView.contentMode = UIViewContentModeScaleAspectFit;
    UIView *paddingView1 = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 46, 40)];

    toggleButton.center = paddingView1.center;
    [paddingView1 addSubview:toggleButton];
    // Gắn nút vào bên phải textfield
    self.tfPassword.rightView = paddingView1;
    self.tfPassword.rightViewMode = UITextFieldViewModeAlways;
    
    // Action toggle
    [toggleButton addTarget:self action:@selector(togglePasswordVisibility:) forControlEvents:UIControlEventTouchUpInside];
    [self.btnSignUp addTarget:self action:@selector(goToSignUp) forControlEvents:UIControlEventTouchUpInside];
    [self.btnBack addTarget:self action:@selector(goBack) forControlEvents:UIControlEventTouchUpInside];
    // date of birth
    // Khởi tạo DatePicker
    UIImageView *calendar =[[UIImageView alloc]init];
    calendar.image =  [UIImage imageNamed:@"ic_calendar"];
    self.datePicker = [[UIDatePicker alloc] init];
    self.datePicker.datePickerMode = UIDatePickerModeDate;
    UIView *paddingView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 36, 30)];
    calendar.frame = CGRectMake(0, 0, 20, 20);
    calendar.center = paddingView.center;
    [paddingView addSubview:calendar];

    self.tfBod.rightView = paddingView;
    self.tfBod.rightViewMode = UITextFieldViewModeAlways;
    if (@available(iOS 13.4, *)) {
        self.datePicker.preferredDatePickerStyle = UIDatePickerStyleWheels; // hiển thị dạng cuộn
    }
    
    // Gán DatePicker làm inputView của TextField
    self.tfBod.inputView = self.datePicker;
    
    // Thêm toolbar có nút Done
    UIToolbar *toolbar = [[UIToolbar alloc] initWithFrame:CGRectMake(0, 0, self.view.frame.size.width, 44)];
    UIBarButtonItem *flexible = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemFlexibleSpace target:nil action:nil];
    UIBarButtonItem *done = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone target:self action:@selector(donePressed)];
    toolbar.items = @[flexible, done];
    
    self.tfBod.inputAccessoryView = toolbar;
    
    

    
}
- (void)togglePasswordVisibility:(UIButton *)sender {
    sender.selected = !sender.selected;
    self.tfPassword.secureTextEntry = !sender.selected;
}
-(void) goToSignUp{
    
    [self.navigationController popViewControllerAnimated:TRUE];
    NSLog(@"gotologin");
}
-(void) goBack{
    [self.navigationController popViewControllerAnimated:TRUE];
}
- (void)donePressed {
    NSDateFormatter *formatter = [[NSDateFormatter alloc] init];
    formatter.dateFormat = @"dd/MM/yyyy"; // format ngày
    self.tfBod.text = [formatter stringFromDate:self.datePicker.date];
    [self.tfBod resignFirstResponder]; // ẩn picker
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

