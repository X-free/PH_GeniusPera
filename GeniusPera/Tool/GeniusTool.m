//
//  GeniusTool.m
//  GeniusPera
//
//  Created by lian on 2025/4/21.
//

#import "GeniusTool.h"

@implementation GeniusTool

+ (UIColor *)geniusColor:(NSString *)color {
    return [ComColorManager colorWithHexString:color];
}

+ (UIViewController *)topPage {
    UIViewController *page;
    page = [self currentPage:[self geniusWindow]];
    while (page.presentingViewController) {
        page = [self currentPage:page.presentingViewController];
    }
    return page;
}
+ (UIViewController *)currentPage:(id)controller {
    if ([controller isKindOfClass:[UITabBarController class]]) {
        return [self currentPage:[(UITabBarController *)controller selectedViewController]];
    }
    else if ([controller isKindOfClass:[UINavigationController class]]) {
        return [self currentPage:[(UINavigationController *)controller topViewController]];
    }
    return controller;
}

+ (UIWindow *)geniusWindow {
    return [[UIApplication sharedApplication].delegate window];
}

@end
