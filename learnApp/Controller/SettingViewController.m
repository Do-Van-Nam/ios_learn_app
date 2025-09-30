//
//  SettingViewController.m
//  learnApp
//
//  Created by Ringme on 22/9/25.
//

#import "SettingViewController.h"
#import "../Component/CalculatorButton.h"

@interface SettingViewController ()
@property (atomic,strong) UIStackView *mainStack;
@property (nonatomic,strong  )NSMutableString *expression;
@end

@implementation SettingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.expression = [[NSMutableString alloc] init];
    self.calcLabel.font = [UIFont systemFontOfSize:28 weight:UIFontWeightBold];
    self.calcLabel.textAlignment = NSTextAlignmentRight;
    self.calcLabel.text = @"0";
    
    NSArray *rows = @[
        @[@"7", @"8", @"9", @"÷"],
        @[@"4", @"5", @"6", @"×"],
        @[@"1", @"2", @"3", @"-"],
        @[@"0", @"C", @"=", @"+"]
    ];
    self.mainStack = [[UIStackView alloc]init];
    self.mainStack.distribution = UIStackViewDistributionFillEqually;
    self.mainStack.axis=UILayoutConstraintAxisVertical;
    self.mainStack.translatesAutoresizingMaskIntoConstraints
    = NO;
    self.mainStack.spacing = 10;
    [self.view addSubview:self.mainStack];
    for(NSArray *array in rows){
        UIStackView *rowStack = [[UIStackView alloc]init];
        rowStack.axis = UILayoutConstraintAxisHorizontal;
        rowStack.distribution = UIStackViewDistributionFillEqually;
        rowStack.translatesAutoresizingMaskIntoConstraints
        = NO;
        rowStack.spacing = 5;
        
        for(NSString *title in array){
            CalculatorButton *btn = [[CalculatorButton alloc] initWithTitle: title];
            [btn addTarget:self action:@selector(buttonTapped:) forControlEvents:UIControlEventTouchUpInside];
            [rowStack addArrangedSubview:btn];
        }
        [self.mainStack addArrangedSubview:rowStack];
    }
    [NSLayoutConstraint activateConstraints:@[
        
        [self.mainStack.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:20],
        [self.mainStack.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-20],
        [self.mainStack.centerYAnchor constraintEqualToAnchor:self.view.centerYAnchor],
        
    ]
    ];
    
}
-(void)buttonTapped:(UIButton *)sender{
    NSString *value = sender.currentTitle;
    if([value isEqualToString:@"C"]){
        [self.expression setString:@""];
        self.calcLabel.text = @"0";
    }
    else if([value isEqualToString:@"="]){
        
        NSString *expr = [self.expression stringByReplacingOccurrencesOfString:@"×" withString:@"*"];
        expr = [expr stringByReplacingOccurrencesOfString:@"÷" withString:@"/"];
        @try {
            NSExpression *calcExpr =  [NSExpression expressionWithFormat:expr];
            NSNumber *result = [calcExpr expressionValueWithObject:nil context:nil];
            self.calcLabel.text = [NSString stringWithFormat:@"%@", result];
            [
                self.expression setString:[self.calcLabel.text mutableCopy
                                          ]
            ];
        } @catch (NSException *exception) {
            self.calcLabel.text = @"Error";
            [self.expression setString:@""];
        }
        
        
        
        
    }
    else{
        [self.expression appendString:value];
        self.calcLabel.text  = self.expression;
    }
    
}
-(void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear: animated];
    
    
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
