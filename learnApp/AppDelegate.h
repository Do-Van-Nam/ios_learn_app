//
//  AppDelegate.h
//  learnApp
//
//  Created by Ringme on 19/9/25.
//

#import <UIKit/UIKit.h>
#import <CoreData/CoreData.h>


@interface AppDelegate : UIResponder <UIApplicationDelegate>

@property (readonly, strong) NSPersistentContainer *persistentContainer;
- (UITabBarController *)createTabBarController;
@end

