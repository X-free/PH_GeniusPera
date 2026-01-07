//
//  HighToastMsg.h
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HighToastMsg : NSObject


+ (void)toast:(NSString *)msg;

+ (void)showHUD;

+ (void)dismissHUD;

@end

NS_ASSUME_NONNULL_END
