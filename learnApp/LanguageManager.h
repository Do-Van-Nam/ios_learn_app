//
//  LanguageManager.h
//  learnApp
//
//  Created by Ringme on 26/9/25.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface LanguageManager : NSObject
+ (instancetype)shared;
- (void)setLanguage:(NSString *)language;
- (NSString *)localizedStringForKey:(NSString *)key;
@end

NS_ASSUME_NONNULL_END
