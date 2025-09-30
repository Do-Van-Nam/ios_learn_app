//
//  SceneDelegate.h
//  learnApp
//
//  Created by Ringme on 19/9/25.
//

#import <UIKit/UIKit.h>

@interface SceneDelegate : UIResponder <UIWindowSceneDelegate>

@property (strong, nonatomic) UIWindow * window;
- (UITabBarController *)createTabBarController;

@end

