//
//  Video.m
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import "VideoContainer.h"
#import <SDWebImage/SDWebImage.h>


@implementation VideoContainer{
    UILabel *_titleLabel;
        UIImageView *_thumbnailView;
}
- (instancetype)initWithVideo:(Video *)video {
    self = [super initWithFrame:CGRectZero];
    if (self) {
        self.translatesAutoresizingMaskIntoConstraints = NO;
        self.layer.cornerRadius = 12;
        self.layer.shadowColor = [UIColor blackColor].CGColor;   // Màu bóng
        self.layer.shadowOpacity = 0.5;                          // Độ trong suốt (0.0 -> 1.0)
        self.layer.shadowOffset = CGSizeMake(0, 4);              // Độ lệch (x,y)
        self.layer.shadowRadius = 6;
        self.layer.masksToBounds = NO;
        
        
        _thumbnailView = [[UIImageView alloc] init];
        _thumbnailView.translatesAutoresizingMaskIntoConstraints = NO;
        _thumbnailView.contentMode = UIViewContentModeScaleAspectFill;
        _thumbnailView.clipsToBounds = YES;
        _thumbnailView.image = [UIImage imageNamed:video.thumbnailUrl]; // nếu `thumb` là tên ảnh
        [_thumbnailView sd_setImageWithURL:[NSURL URLWithString:video.thumbnailUrl]
                              placeholderImage:[UIImage imageNamed:@"placeholder"]];
        
        _titleLabel = [[UILabel alloc] init];
        _titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        _titleLabel.text = video.title;
        _titleLabel.textColor = [UIColor blackColor];
        
        [self addSubview:_thumbnailView];
        [self addSubview:_titleLabel];
        
        [NSLayoutConstraint activateConstraints:@[
            [_thumbnailView.topAnchor constraintEqualToAnchor:self.topAnchor],
            [_thumbnailView.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
            [_thumbnailView.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
            [_thumbnailView.heightAnchor constraintEqualToConstant:150],
            
            [_titleLabel.topAnchor constraintEqualToAnchor:_thumbnailView.bottomAnchor constant:8],
            [_titleLabel.leadingAnchor constraintEqualToAnchor:self.leadingAnchor],
            [_titleLabel.trailingAnchor constraintEqualToAnchor:self.trailingAnchor],
            [_titleLabel.bottomAnchor constraintEqualToAnchor:self.bottomAnchor],
        ]];
    }
    return self;
}
/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
