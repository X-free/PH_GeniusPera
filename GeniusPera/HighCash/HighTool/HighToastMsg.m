//
//  HighToastMsg.m
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

#import "HighToastMsg.h"
#import <MBProgressHUD/MBProgressHUD.h>

@implementation HighToastMsg

+ (void)toast:(NSString *)msg {
    
    dispatch_async(dispatch_get_main_queue(), ^{
        
        MBProgressHUD *hud = [MBProgressHUD showHUDAddedTo:topMostViewController().view animated:YES];
        hud.mode = MBProgressHUDModeText;
        hud.label.numberOfLines = 0;
        hud.label.text = msg;
        [hud hideAnimated:YES afterDelay:2.0];
        
    });
    
}

+ (void)showHUD {
    
    [MBProgressHUD showHUDAddedTo:topMostViewController().view animated:YES];
}

+ (void)dismissHUD {
    [MBProgressHUD hideHUDForView:topMostViewController().view animated:YES];
}

@end
