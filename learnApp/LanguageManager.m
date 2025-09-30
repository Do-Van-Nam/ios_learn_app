//
//  LanguageManager.m
//  learnApp
//
//  Created by Ringme on 26/9/25.
//

#import "LanguageManager.h"
@interface LanguageManager ()
@property (nonatomic, strong) NSBundle *bundle;
@property (nonatomic, copy) NSString *currentLanguage;
@end
@implementation LanguageManager
+ (instancetype)shared {
    static LanguageManager *manager;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        manager = [[self alloc] init];
        [manager loadLanguage];
    });
    return manager;
}

- (void)loadLanguage {
    NSString *savedLang = [[NSUserDefaults standardUserDefaults] stringForKey:@"AppLanguage"];
    if (!savedLang) {
        savedLang = @"en"; // mặc định tiếng Anh
    }
    [self setLanguage:savedLang];
}

- (void)setLanguage:(NSString *)language {
    self.currentLanguage = language;
    [[NSUserDefaults standardUserDefaults] setObject:language forKey:@"AppLanguage"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    
    NSString *path = [[NSBundle mainBundle] pathForResource:language ofType:@"lproj"];
    self.bundle = [NSBundle bundleWithPath:path];
    
    // Gửi thông báo cho UI update
    [[NSNotificationCenter defaultCenter] postNotificationName:@"LanguageChanged" object:nil];
}

- (NSString *)localizedStringForKey:(NSString *)key {
    return [self.bundle localizedStringForKey:key value:@"" table:nil];
}
@end
