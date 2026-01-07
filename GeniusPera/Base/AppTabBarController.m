//
//  AppTabBarController.m
//  LaundrySheet
//
//  Created by 宇玄丶 on 2017/2/23.
//  Copyright © 2016年 北京116工作室. All rights reserved.
//

#import "AppTabBarController.h"
#import <GeniusPera-Swift.h>
#import "GeniusLoginViewController.h"

@interface AppTabBarController ()<UITabBarControllerDelegate>


@end

@implementation AppTabBarController

- (instancetype)init {
    
    if (self = [super init]) {
        // 首页
        HighPageController *homeVC = [[HighPageController alloc] init];
        homeVC.tabBarItem.image = [UIImage imageNamed:@"ic_home_normal"];
        homeVC.tabBarItem.selectedImage = [UIImage imageNamed:@"ic_home_selected"];
        
        // 购物车
        HighOrderController *shopVC = [[HighOrderController alloc] init];
        shopVC.tabBarItem.image = [UIImage imageNamed:@"navigation-menu-wallet"];
        shopVC.tabBarItem.selectedImage = [UIImage imageNamed:@"ic_cart_selected"];
        
        // 我的
        HighMiController *mineVC = [[HighMiController alloc] init];
        mineVC.tabBarItem.image = [UIImage imageNamed:@"ic_mine_normal"];
        mineVC.tabBarItem.selectedImage = [UIImage imageNamed:@"ic_mine_selected"];
        
        self.viewControllers = @[homeVC ,shopVC, mineVC];
        
        self.delegate = self;
        
        UITabBarItemAppearance *itemAppearance = [[UITabBarItemAppearance alloc] init];
        UITabBarAppearance *appearance = [[UITabBarAppearance alloc] init];
        appearance.backgroundColor = [UIColor clearColor];
        appearance.shadowImage = UIImage.new;
        appearance.shadowColor = nil;
        appearance.backgroundEffect = nil;
        appearance.stackedLayoutAppearance = itemAppearance;
        self.tabBar.standardAppearance = appearance;
        if (@available(iOS 15.0, *)) {
            self.tabBar.scrollEdgeAppearance = appearance;
        }
        
    }
    return self;
}

- (void)viewDidLayoutSubviews {
    
    [super viewDidLayoutSubviews];
    
    UITabBar *tabBar = self.tabBar;
    UIView *tabBarSuperview = tabBar.superview;
     
    CGRect newFrame = CGRectMake(tabBar.frame.origin.x, SCREEN_HEIGHT - TabBarHeight - 20, SCREEN_WIDTH, TabBarHeight + 20);
    
    tabBar.frame = newFrame;
    
    tabBar.backgroundColor = UIColor.whiteColor;
    
    [tabBarSuperview layoutIfNeeded];

}

- (BOOL)tabBarController:(UITabBarController *)tabBarController shouldSelectViewController:(UIViewController *)viewController {
    
    NSString *offering = [[NSUserDefaults standardUserDefaults] valueForKey:@"offering"];
    
    if (offering.length > 0) {
        return YES;
    }
    
    [AppCommon pushViewController:GeniusLoginViewController.new animated:YES];
    
    return NO;
}

@end
