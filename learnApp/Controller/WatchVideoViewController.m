//
//  WatchVideoViewController.m
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import "WatchVideoViewController.h"
#import "AFNetworking/AFNetworking.h"
#import <AVFoundation/AVFoundation.h>
#import "../AppDelegate.h"
@interface WatchVideoViewController ()
@property (nonatomic, strong) AVAudioPlayer *audioPlayer;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVPlayerLayer *playerLayer;
@property (nonatomic, strong) UIView *videoContainer;
@property (nonatomic, strong) UIButton *likeButton;
@end

@implementation WatchVideoViewController
-(instancetype) initWithVideo:(Video *)video{
    self = [super initWithNibName:nil bundle:nil];
        if (self) {
            self.video = video;
        }
        return self;
}
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    NSURL *videoURL = [NSURL URLWithString:self.video.videoUrl];
    
    // Khởi tạo AVPlayer
    self.player = [AVPlayer playerWithURL:videoURL];
    
    // Tạo AVPlayerLayer để hiển thị video
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    // self.playerLayer.frame = self.view.subviews.firstObject.bounds;
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
    
    // Thêm playerLayer vào view
    [self.view.layer addSublayer:self.playerLayer];
    self.videoContainer = [[UIView alloc] init];
    self.videoContainer.translatesAutoresizingMaskIntoConstraints = NO;
    [self.videoContainer.layer addSublayer:self.playerLayer];
    [self.view addSubview:self.videoContainer];
    
    UILabel *titleLabel = [[UILabel alloc]init];
    titleLabel.font = [UIFont systemFontOfSize:16 weight:UIFontWeightBold];
 
   titleLabel.text = self.video.title;
  titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
   titleLabel.numberOfLines = 1; // chỉ 1 dòng
titleLabel.lineBreakMode = NSLineBreakByTruncatingTail;
    
    self.likeButton = [UIButton buttonWithType:UIButtonTypeCustom];
    self.likeButton.translatesAutoresizingMaskIntoConstraints = NO;
    
    // Icon mặc định (unlike)
    BOOL isLiked = self.video.isLiked;
    
    [self.likeButton setImage:[UIImage systemImageNamed:isLiked?@"hand.thumbsup.fill":@"hand.thumbsup"] forState:UIControlStateNormal];

    

    [self.likeButton addTarget:self action:@selector(toggleLike:) forControlEvents:UIControlEventTouchUpInside];
    
    UIStackView *stackView = [[UIStackView alloc] initWithArrangedSubviews:@[titleLabel,self.likeButton]];
    stackView.axis = UILayoutConstraintAxisHorizontal;
    stackView.alignment = UIStackViewAlignmentFill;
    stackView.distribution = UIStackViewDistributionFill; // Cho phép giãn
    stackView.spacing = 10;
    stackView.translatesAutoresizingMaskIntoConstraints = NO;
    
    // Quan trọng: giảm Hugging Priority để label giãn ra
    [titleLabel setContentHuggingPriority:UILayoutPriorityDefaultLow
                                   forAxis:UILayoutConstraintAxisHorizontal];

    // Tăng Compression Resistance để label không bị ép quá nhỏ
    [titleLabel setContentCompressionResistancePriority:UILayoutPriorityDefaultHigh
                                                 forAxis:UILayoutConstraintAxisHorizontal];
    
    [self.view addSubview:stackView];
    
    [NSLayoutConstraint activateConstraints:@[
        [self.videoContainer.topAnchor constraintEqualToAnchor:self.view.topAnchor constant:50],
        [self.videoContainer.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.videoContainer.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.videoContainer.heightAnchor constraintEqualToConstant:300],
        [stackView.topAnchor constraintEqualToAnchor:self.videoContainer.bottomAnchor constant:5],
        [stackView.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:15],
        [stackView.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-15],
    ]];
    
    [self.likeButton.widthAnchor constraintEqualToConstant:30].active = YES;
    [self.likeButton.heightAnchor constraintEqualToConstant:30].active = YES;
    
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
    [self.videoContainer.layer addSublayer:self.playerLayer];
    // Bắt đầu phát video
    [self.player play];
}


- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.playerLayer.frame = self.videoContainer.bounds;
}

- (void)toggleLike:(UIButton *)sender {
    sender.selected = !sender.selected;
    
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    NSError *error = nil;
    // Thêm điều kiện lọc với NSPredicate
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"Video"];
    fetchRequest.predicate = [NSPredicate predicateWithFormat:@"title == %@ ", self.video.title];
    
    NSArray *results = [context executeFetchRequest:fetchRequest error:&error];
    
    if (error || results.count <= 0){
        NSLog(@"loi ");
        return;
    }
    NSManagedObject *video = results[0];
    NSNumber *likedNumber = [video valueForKey:@"isLiked"];
    BOOL isCurrentLiked = likedNumber.boolValue;
    NSLog(@"likedNumber: %@, isCurrentLiked: %@",likedNumber,isCurrentLiked ? @"YES" : @"NO");
    [video setValue:@(!isCurrentLiked) forKey:@"isLiked"];
    // Save Core Data
        if (![context save:&error]) {
            NSLog(@"Lỗi khi lưu: %@", error);
        }
    
    if (!isCurrentLiked) {
        NSLog(@"Liked 👍");
        // Icon khi chọn (like)
        [self.likeButton setImage:[UIImage systemImageNamed:@"hand.thumbsup.fill"] forState:UIControlStateSelected];
    } else {
        NSLog(@"Unliked 👎");
        [self.likeButton setImage:[UIImage systemImageNamed:@"hand.thumbsup"] forState:UIControlStateNormal];
    }
    if ([self.delegate respondsToSelector:@selector(didToggleLike)]) {
        NSLog(@"did toggle like");
        [self.delegate didToggleLike];
    }
    else {
        NSLog(@"khong goi duoc delegate");
    }
}
@end
