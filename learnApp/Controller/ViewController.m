//
//  ViewController.m
//  learnApp
//
//  Created by Ringme on 19/9/25.
//

#import "ViewController.h"
#import  "SecondViewController.h"
#import "AFNetworking/AFNetworking.h"
#import <AVFoundation/AVFoundation.h>
#import <WebKit/WebKit.h>

@interface ViewController ()
@property (nonatomic, strong) AVAudioPlayer *audioPlayer;
@property (nonatomic, strong) AVPlayer *player;
@property (nonatomic, strong) AVPlayerLayer *playerLayer;
@property (nonatomic, strong) WKWebView *webView;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    NSString *path = [[NSBundle mainBundle] pathForResource:@"audio" ofType:@"mp3"];
    NSURL *url = [NSURL fileURLWithPath:path];
    
    NSError *error;
    self.audioPlayer = [[AVAudioPlayer alloc] initWithContentsOfURL:url error:&error];
    
    if (error) {
        NSLog(@"Lỗi phát audio: %@", error.localizedDescription);
    } else {
        [self.audioPlayer prepareToPlay];
        //[self.audioPlayer play];
    }
    
    NSURL *videoURL = [NSURL URLWithString:@"http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4"];
    
    // Khởi tạo AVPlayer
    self.player = [AVPlayer playerWithURL:videoURL];
    
    // Tạo AVPlayerLayer để hiển thị video
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    // self.playerLayer.frame = self.view.subviews.firstObject.bounds;
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
    
    // Thêm playerLayer vào view
    //[self.view.layer addSublayer:self.playerLayer];
    self.videoContainer = [[UIView alloc] init];
    self.videoContainer.translatesAutoresizingMaskIntoConstraints = NO;
    [self.view addSubview:self.videoContainer];
    
    [NSLayoutConstraint activateConstraints:@[
        [self.videoContainer.topAnchor constraintEqualToAnchor:self.view.topAnchor],
        [self.videoContainer.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor],
        [self.videoContainer.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor],
        [self.videoContainer.heightAnchor constraintEqualToConstant:300]
    ]];
    
    self.playerLayer = [AVPlayerLayer playerLayerWithPlayer:self.player];
    self.playerLayer.videoGravity = AVLayerVideoGravityResizeAspect;
    [self.videoContainer.layer addSublayer:self.playerLayer];
    // Bắt đầu phát video
    [self.player play];
    
    
    // Do any additional setup after loading the view.
    self.titleLabel.text = @"hello ios";
    self.imageView.image= [UIImage imageNamed:@"testImg"];
    [self.actionButton setTitle:@"click" forState:UIControlStateNormal];
    [self.actionButton addTarget:self action:@selector(goToSecondVC) forControlEvents:UIControlEventTouchUpInside];
    
    // Tạo cấu hình cho WKWebView
        WKWebViewConfiguration *config = [[WKWebViewConfiguration alloc] init];

        // Khởi tạo WKWebView với frame của ViewController
        self.webView = [[WKWebView alloc] initWithFrame:self.view.bounds configuration:config];
        self.webView.navigationDelegate = self;
        
        // Thêm WKWebView vào view
        [self.view addSubview:self.webView];

        // Tải một trang web
        NSURL *url1 = [NSURL URLWithString:@"https://www.apple.com"];
        NSURLRequest *request = [NSURLRequest requestWithURL:url1];
        //[self.webView loadRequest:request];
    		
}
- (void)viewDidLayoutSubviews {
    [super viewDidLayoutSubviews];
    self.playerLayer.frame = self.videoContainer.bounds;
}
-(IBAction)buttonTapped:(id)sender{
    self.titleLabel.text=@"already clicked";
    self.imageView.image = [UIImage imageNamed:@"newImg"];
    [self callApiByAfnetworking];
}
-(void) goToSecondVC{
    UIStoryboard *storyboard = [UIStoryboard storyboardWithName:@"Main" bundle:nil];
    SecondViewController *secondVC = [storyboard instantiateViewControllerWithIdentifier:@"SecondVC"];
    [self.navigationController pushViewController:secondVC animated:true];
}
-(void) fetchPosts{
    NSURL *url = [NSURL URLWithString:@"https://jsonplaceholder.typicode.com/posts"];
    NSURLSession *session = [NSURLSession sharedSession];
    
    NSURLSessionDataTask *task = [session dataTaskWithURL:url
                                        completionHandler:^(NSData *data, NSURLResponse *response, NSError *error) {
        if (error) {
            NSLog(@"Lỗi: %@", error.localizedDescription);
            return;
        }
        
        NSError *jsonError;
        NSArray *posts = [NSJSONSerialization JSONObjectWithData:data options:0 error:&jsonError];
        
        if (jsonError) {
            NSLog(@"Lỗi parse JSON: %@", jsonError.localizedDescription);
            return;
        }
        
        for (NSDictionary *post in posts) {
            NSLog(@"Title: %@", post[@"title"]);
        }
    }];
    
    [task resume];
}
-(void) callApiByAfnetworking{
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    [manager GET:@"https://jsonplaceholder.typicode.com/posts"
      parameters:nil
         headers:nil
        progress:nil
     
         success:^(NSURLSessionDataTask *task, id responseObject) {
        NSLog(@"Dữ liệu: %@", responseObject);
    } failure:^(NSURLSessionDataTask *task, NSError *error) {
        NSLog(@"Lỗi: %@", error);
    }];
}

- (IBAction)playAudio:(id)sender {
    [self.audioPlayer play];
}

- (IBAction)pauseAudio:(id)sender {
    [self.audioPlayer pause];
}

- (IBAction)stopAudio:(id)sender {
    [self.audioPlayer stop];
    self.audioPlayer.currentTime = 0;
}

@end
