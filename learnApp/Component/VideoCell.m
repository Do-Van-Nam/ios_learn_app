//
//  VideoCell.m
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import "VideoCell.h"
#import "../Model/Video+CoreDataProperties.h"
#import <SDWebImage/SDWebImage.h>
@interface VideoCell ()
@property (nonatomic,strong) IBOutlet UILabel*testLb ;

@end
@implementation VideoCell

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {
        self.layer.cornerRadius = 12;
        self.layer.shadowColor = [UIColor blackColor].CGColor;   // Màu bóng
        self.layer.shadowOpacity = 0.5;                          // Độ trong suốt (0.0 -> 1.0)
        self.layer.shadowOffset = CGSizeMake(0, 4);              // Độ lệch (x,y)
        self.layer.shadowRadius = 6;
        self.layer.masksToBounds = NO;
        self.backgroundColor = [UIColor whiteColor];
    //    self.backgroundColor = [UIColor colorWithRed:arc4random_uniform(255)/255.0
    //                                           green:arc4random_uniform(255)/255.0
    //                                            blue:arc4random_uniform(255)/255.0
    //                                           alpha:1];
         self.thumbnailView = [[UIImageView alloc] init];
        self.thumbnailView.translatesAutoresizingMaskIntoConstraints = NO;
        self.thumbnailView.contentMode = UIViewContentModeScaleAspectFill;
        self.thumbnailView.clipsToBounds = YES;
        self.thumbnailView.image = [UIImage imageNamed:self.video.thumbnailUrl]; // nếu `thumb` là tên ảnh
        [self.thumbnailView sd_setImageWithURL:[NSURL URLWithString:self.video.thumbnailUrl]
                              placeholderImage:[UIImage imageNamed:@"placeholder"]];
        [self.contentView addSubview:self.thumbnailView];
        
        self.titleLabel = [[UILabel alloc]init];
        self.titleLabel.font = [UIFont systemFontOfSize:12 weight:UIFontWeightBold];
     
        self.titleLabel.text = self.video.title;
        self.titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
        self.titleLabel.numberOfLines = 1; // chỉ 1 dòng
        self.titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
        [self.contentView addSubview:self.titleLabel];
        
        [NSLayoutConstraint activateConstraints:@[
            [self.thumbnailView.topAnchor constraintEqualToAnchor:self.contentView.topAnchor ],
            [self.thumbnailView.centerXAnchor constraintEqualToAnchor:self.contentView.centerXAnchor],
            [self.thumbnailView.centerYAnchor constraintEqualToAnchor:self.contentView.centerYAnchor],
            [self.thumbnailView.widthAnchor constraintEqualToAnchor:self.contentView.widthAnchor],
            [self.thumbnailView.heightAnchor constraintEqualToAnchor:self.contentView.heightAnchor multiplier:0.75],
            [self.titleLabel.topAnchor constraintEqualToAnchor:self.thumbnailView.bottomAnchor constant:10],
            [self.titleLabel.leadingAnchor constraintEqualToAnchor:self.contentView.leadingAnchor constant:10],
            [self.titleLabel.trailingAnchor constraintEqualToAnchor:self.contentView.trailingAnchor constant:-10],
                
        ]];
        
        
    }
    return self;
}
- (void)layoutSubviews {
    [super layoutSubviews];
    
    // Lúc này thumbnailView đã có frame thực sự
    UIBezierPath *maskPath = [UIBezierPath bezierPathWithRoundedRect:self.thumbnailView.bounds
                                                   byRoundingCorners:(UIRectCornerTopLeft | UIRectCornerTopRight)
                                                         cornerRadii:CGSizeMake(12.0, 12.0)];
    CAShapeLayer *maskLayer = [[CAShapeLayer alloc] init];
    maskLayer.frame = self.thumbnailView.bounds;
    maskLayer.path = maskPath.CGPath;
    self.thumbnailView.layer.mask = maskLayer;
}
- (void)setVideo:(Video *)video {
    _video = video;

    self.titleLabel.text = video.title;
    if (video.thumbnailUrl != nil) {
        [self.thumbnailView sd_setImageWithURL:[NSURL URLWithString:self.video.thumbnailUrl]
                              placeholderImage:[UIImage imageNamed:@"placeholder"]];
    } else {
        self.thumbnailView.image = [UIImage imageNamed:@"placeholder"]; // fallback
    }
}
@end
