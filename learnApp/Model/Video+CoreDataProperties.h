//
//  Video+CoreDataProperties.h
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import "Video+CoreDataClass.h"

NS_ASSUME_NONNULL_BEGIN

@interface Video (CoreDataProperties)

+ (NSFetchRequest<Video *> *)fetchRequest;

@property (nullable, nonatomic, copy) NSString *title;
@property (nullable, nonatomic, copy) NSString *thumbnailUrl;
@property (nullable, nonatomic, copy) NSString *videoUrl;
@property (nonatomic) BOOL isLiked;

@end

NS_ASSUME_NONNULL_END
