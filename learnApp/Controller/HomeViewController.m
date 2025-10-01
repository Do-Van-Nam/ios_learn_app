//
//  HomeViewController.m
//  learnApp
//
//  Created by Ringme on 26/9/25.
//

#import "HomeViewController.h"
#import "../AppDelegate.h"
#import "../Model/Video+CoreDataProperties.h"
#import <SDWebImage/SDWebImage.h>
#import "../Component/VideoCell.h"
#import "WatchVideoViewController.h"

@interface HomeViewController ()
@property (nonatomic,strong) NSMutableArray * videos;
@property (nonatomic,strong) UICollectionView * videoCollection;
@property (nonatomic,strong) IBOutlet UILabel*testLb ;
@end

@implementation HomeViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.navigationItem.hidesBackButton =YES;
    self.view.backgroundColor = [UIColor whiteColor];
    NSLog(@"viewdidload");

    
    
    
    AppDelegate *appDelegate = (AppDelegate *)[[UIApplication sharedApplication] delegate];
    NSManagedObjectContext *context = appDelegate.persistentContainer.viewContext;
    NSError *error = nil;
    NSFetchRequest *fetchRequest = [NSFetchRequest fetchRequestWithEntityName:@"Video"];
    self.videos = [[context executeFetchRequest:fetchRequest error:&error]mutableCopy];
    if(error|| self.videos<=0){
        NSLog(@"loi hoac khong co du lieu ");
    }else{
        for(Video *video in self.videos){
            NSLog(@"video: %@",video.title);
        }
    }
    // Layout
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
        layout.minimumLineSpacing = 10;      // khoảng cách giữa các hàng
        layout.minimumInteritemSpacing = 10; // khoảng cách giữa các cột
    layout.sectionInset = UIEdgeInsetsMake(10, 10, 10, 10);
        
        // UICollectionView
        self.videoCollection = [[UICollectionView alloc] initWithFrame:self.view.bounds collectionViewLayout:layout];
        self.videoCollection.backgroundColor = [UIColor whiteColor];
        self.videoCollection.delegate = self;
        self.videoCollection.dataSource = self;
        
        // Đăng ký cell
    [self.videoCollection registerClass:[VideoCell class] forCellWithReuseIdentifier:@"videoCell"];
        
        [self.view addSubview:self.videoCollection];
//    for(NSDictionary *video in videos){
//        NSManagedObject *user = [NSEntityDescription insertNewObjectForEntityForName:@"Video"
//                                                              inManagedObjectContext:context];
//        [user setValue:video[@"title"] forKey:@"title"];
//        [user setValue:video[@"thumbnailUrl"] forKey:@"thumbnailUrl"];
//        [user setValue:video[@"videoUrl"] forKey:@"videoUrl"];
//        [user setValue: @NO forKey:@"isLiked"];
//        
//        
//        if (![context save:&error]) {
//            NSLog(@"them thanh cong");
//        }
//        else {
//            NSLog(@"them that bai");
//            
//        }
//    }

    
    
    
    
}
#pragma mark - UICollectionViewDataSource

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
//    return 1;  //ví dụ có 20 video
    return self.videos.count; // ví dụ có 20 video
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    VideoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"videoCell" forIndexPath:indexPath];
        Video *video = self.videos[indexPath.row];
    [cell setVideo:video];
    
        return cell;
}

#pragma mark - UICollectionViewDelegateFlowLayout

// Tính kích thước item
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    
    CGFloat padding = 10; // khoảng cách giữa các cell
    CGFloat totalSpacing = padding * 3; // trái + phải + khoảng cách giữa 2 cell
    
    CGFloat width = (collectionView.frame.size.width - totalSpacing) / 2;
    return CGSizeMake(width, width * 0.75); // tỷ lệ 4:3 (chiều cao tùy bạn)
}

#pragma mark - UICollectionViewDelegate

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    Video *video = self.videos[indexPath.row];
    WatchVideoViewController *watchView = [[WatchVideoViewController alloc] initWithVideo:video];
    [self.navigationController pushViewController:watchView animated:true];
}
@end

