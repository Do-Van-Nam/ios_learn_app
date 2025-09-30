//
//  Video.h
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import <UIKit/UIKit.h>
#import "../Model/Video+CoreDataProperties.h"

NS_ASSUME_NONNULL_BEGIN

@interface VideoContainer : UIView
-(instancetype) initWithVideo:(Video*)video;
@end

NS_ASSUME_NONNULL_END
