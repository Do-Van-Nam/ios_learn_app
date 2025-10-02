//
//  Label1.m
//  learnApp
//
//  Created by Ringme on 2/10/25.
//

#import "Label1.h"

@implementation Label1
- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self commonInit];
    }
    return self;
}

// Nếu bạn dùng Storyboard thì initWithCoder sẽ được gọi
- (instancetype)initWithCoder:(NSCoder *)coder {
    self = [super initWithCoder:coder];
    if (self) {
        [self commonInit];
    }
    return self;
}

- (void)commonInit {
    self.font = [UIFont systemFontOfSize:14];   // chữ nhỏ
    self.textColor = [UIColor grayColor];       // màu xám
    self.numberOfLines = 0;                     // cho phép xuống dòng
    self.textAlignment = NSTextAlignmentLeft;   // căn trái mặc định
}
/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
