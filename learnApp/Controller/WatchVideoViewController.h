//
//  WatchVideoViewController.h
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import <UIKit/UIKit.h>
#import "AFNetworking/AFNetworking.h"
#import <AVFoundation/AVFoundation.h>
#import "../Model/Video+CoreDataProperties.h"

NS_ASSUME_NONNULL_BEGIN
@protocol WatchViewControllerDelegate <NSObject>
- (void)didToggleLike;
@end

@interface WatchVideoViewController : UIViewController
@property (nonatomic,strong) Video *video;
@property (nonatomic, weak) id<WatchViewControllerDelegate> delegate;
-(instancetype) initWithVideo:(Video *)video;
@end

NS_ASSUME_NONNULL_END
