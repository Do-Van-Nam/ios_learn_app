//
//  LoginButton.m
//  learnApp
//
//  Created by Ringme on 2/10/25.
//

#import "LoginButton.h"

@implementation LoginButton

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/
- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self commonInitWithIcon:nil title:self.currentTitle];
    }
    return self;
}
- (instancetype)initWithIcon:(UIImage *)icon title:(NSString *)title {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        [self commonInitWithIcon:icon title:title];
    }
    return self;
}

- (void)commonInitWithIcon:(UIImage *)icon title:(NSString *)title {
    // Bo góc + border màu xám
    self.layer.cornerRadius = 8;
    self.layer.borderWidth = 1;
    self.layer.borderColor = [UIColor lightGrayColor].CGColor;
    self.clipsToBounds = YES;
    
    // Set icon và text
    [self setImage:icon forState:UIControlStateNormal];
    [self setTitle:title forState:UIControlStateNormal];
    [self setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    self.titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    

}
@end
