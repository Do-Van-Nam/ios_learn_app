//
//  CalculatorButton.m
//  learnApp
//
//  Created by Ringme on 22/9/25.
//

#import "CalculatorButton.h"

@implementation CalculatorButton

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/
-(instancetype) initWithTitle:(NSString*)title {
    self =[super initWithFrame:CGRectZero];
    if(self){
        [self setTitle:title forState:UIControlStateNormal];
        self.titleLabel.font = [UIFont boldSystemFontOfSize:24];
        self.backgroundColor = [UIColor lightGrayColor];
        self.layer.cornerRadius=10;
        [self setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
        self.translatesAutoresizingMaskIntoConstraints = NO;
        
    }
    return self;
}
@end
