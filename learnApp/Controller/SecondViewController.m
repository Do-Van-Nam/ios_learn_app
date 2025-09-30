//
//  SecondViewController.m
//  learnApp
//
//  Created by Ringme on 19/9/25.
//

#import "SecondViewController.h"



@implementation SecondViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self.backButton setTitle:@"back to last screen" forState:UIControlStateNormal];
    self.lifeCycleLabel.text = @"viewDidLoad";
    [self.backButton addTarget:self action: @selector(popToFirstVC) forControlEvents:UIControlEventTouchUpInside];
    NSLog(@"secondcv  viewDidLoad is called");
    self.navigationItem.hidesBackButton =YES;
    // Do any additional setup after loading the view.
}

-(void )viewWillAppear:(BOOL)animated{
    [super viewWillAppear:  animated ];
    self.lifeCycleLabel.text = @"viewWillAppear";
    NSLog(@"secondcv  viewWillAppear is called");
}
-(void) viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    self.lifeCycleLabel.text = @"viewDidAppear";
    NSLog(@"secondcv  viewDidAppear is called");
}

-(IBAction)onTapped:(id)sender{
    
}
-(void) popToFirstVC{
    [self.navigationController popViewControllerAnimated:TRUE];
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
