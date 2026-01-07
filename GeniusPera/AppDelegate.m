//
//  AppDelegate.m
//  GeniusPera
//
//  Created by lian on 2025/4/21.
//

#import "AppDelegate.h"
#import <GeniusPera-Swift.h>

@interface AppDelegate ()

@property (nonatomic, strong) GeniusLaunchPage *launchPage;

@property (nonatomic, strong) GeniusGuideView *geniusGuide;

@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    
    self.window = [[UIWindow alloc] initWithFrame:[[UIScreen mainScreen] bounds]];
    self.window.backgroundColor = [UIColor whiteColor];
    [self.window makeKeyAndVisible];
    
    [self loadMainVC];
    
    [GenStarConfig.share geniusConfig];
    
    return YES;
}

- (void)loadLoginVC {
    
    
}

- (void)loadMainVC {
    
    self.tabBarController = [[AppTabBarController alloc] init];
    self.nav = [[AppNavigationController alloc] initWithRootViewController:self.tabBarController];
    self.nav.navigationBar.hidden = YES;
    
    self.window.rootViewController = self.launchPage;
    
    __weak typeof(self)weakSelf = self;
    
    self.launchPage.lancuhBlock = ^{
        
        weakSelf.window.rootViewController = weakSelf.nav;
        [weakSelf.window makeKeyAndVisible];
        
        BOOL GeniusPeraGuide = [[NSUserDefaults standardUserDefaults] boolForKey:@"GeniusPeraGuide"];
        
        if (GeniusPeraGuide == false) {
            [weakSelf.window addSubview:weakSelf.geniusGuide];
        }
        
    };

}

- (GeniusLaunchPage *)launchPage {
    if (!_launchPage) {
        _launchPage = [GeniusLaunchPage new];
    }
    return _launchPage;
}

- (GeniusGuideView *)geniusGuide {
    if (!_geniusGuide) {
        _geniusGuide = [[GeniusGuideView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, SCREEN_HEIGHT)];
        _geniusGuide.backgroundColor = UIColor.whiteColor;
    }
    return _geniusGuide;
}

@end
