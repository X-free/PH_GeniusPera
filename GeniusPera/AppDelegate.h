//
//  AppDelegate.h
//  GeniusPera
//
//  Created by lian on 2025/4/21.
//

#import <UIKit/UIKit.h>
#import "AppTabBarController.h"
#import "AppNavigationController.h"

@interface AppDelegate : UIResponder <UIApplicationDelegate>


@property (strong, nonatomic) UIWindow *window;
@property (strong, nonatomic) AppNavigationController *nav;
@property (strong, nonatomic) AppTabBarController *tabBarController;

- (void)loadLoginVC;
- (void)loadMainVC;

@end

