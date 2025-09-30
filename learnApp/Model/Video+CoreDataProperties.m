//
//  Video+CoreDataProperties.m
//  learnApp
//
//  Created by Ringme on 29/9/25.
//

#import "Video+CoreDataProperties.h"

@implementation Video (CoreDataProperties)

+ (NSFetchRequest<Video *> *)fetchRequest {
    return [NSFetchRequest fetchRequestWithEntityName:@"Video"];
}

@dynamic title;
@dynamic thumbnailUrl;
@dynamic videoUrl;
@dynamic isLiked;

@end
