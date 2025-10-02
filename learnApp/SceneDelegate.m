//
//  SceneDelegate.m
//  learnApp
//
//  Created by Ringme on 19/9/25.
//

#import "SceneDelegate.h"
#import "Controller/SecondViewController.h"
//#import "Controller/LoginViewController.h"
#import "Controller/HomeViewController.h"
#import "Controller/PersonalViewController.h"
#import "Controller/ModuleLogin/LoginViewController.h"

@interface SceneDelegate ()

@end

@implementation SceneDelegate


- (void)scene:(UIScene *)scene willConnectToSession:(UISceneSession *)session options:(UISceneConnectionOptions *)connectionOptions {
    UIWindowScene *windowScene = (UIWindowScene *)scene;
        self.window = [[UIWindow alloc] initWithWindowScene:windowScene];
    
    // Check login state
        BOOL loggedIn = [[NSUserDefaults standardUserDefaults] boolForKey:@"loggedIn"];
        if (loggedIn) {
            self.window.rootViewController = [self createTabBarController];
        } else {
            
//            UIViewController *loginVC = [[LoginViewController alloc] init];
            //UIViewController *loginVC = [[LoginViewController alloc] init];
            LoginViewController *loginVC = [[LoginViewController alloc] initWithNibName:@"LoginViewController" bundle:nil];
                UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:loginVC];

             
            
            self.window.rootViewController = navController;
           
            // self.window.rootViewController = loginVC;
        }
        
        [self.window makeKeyAndVisible];
    // Use this method to optionally configure and attach the UIWindow `window` to the provided UIWindowScene `scene`.
    // If using a storyboard, the `window` property will automatically be initialized and attached to the scene.
    // This delegate does not imply the connecting scene or session are new (see `application:configurationForConnectingSceneSession` instead).
}


- (void)sceneDidDisconnect:(UIScene *)scene {
    // Called as the scene is being released by the system.
    // This occurs shortly after the scene enters the background, or when its session is discarded.
    // Release any resources associated with this scene that can be re-created the next time the scene connects.
    // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
}


- (void)sceneDidBecomeActive:(UIScene *)scene {
    // Called when the scene has moved from an inactive state to an active state.
    // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
}


- (void)sceneWillResignActive:(UIScene *)scene {
    // Called when the scene will move from an active state to an inactive state.
    // This may occur due to temporary interruptions (ex. an incoming phone call).
}


- (void)sceneWillEnterForeground:(UIScene *)scene {
    // Called as the scene transitions from the background to the foreground.
    // Use this method to undo the changes made on entering the background.
}


- (void)sceneDidEnterBackground:(UIScene *)scene {
    // Called as the scene transitions from the foreground to the background.
    // Use this method to save data, release shared resources, and store enough scene-specific state information
    // to restore the scene back to its current state.
}

- (UITabBarController *)createTabBarController {
    UITabBarController *tabBarController = [[UITabBarController alloc] init];
    
    HomeViewController *homeVC = [[HomeViewController alloc] init];
    UINavigationController *nav1 = [[UINavigationController alloc] initWithRootViewController:homeVC];
    nav1.tabBarItem.title = @"Home";
    nav1.tabBarItem.image = [UIImage systemImageNamed:@"house"];
    
    PersonalViewController *profileVC = [[PersonalViewController alloc] init];
    UINavigationController *nav2 = [[UINavigationController alloc] initWithRootViewController:profileVC];
    nav2.tabBarItem.title = @"Profile";
    nav2.tabBarItem.image = [UIImage systemImageNamed:@"person"];
    
    tabBarController.viewControllers = @[nav1, nav2];
    return tabBarController;
}
@end
