//
//  GeniusKeyDeviceData.h
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface GeniusKeyDeviceData : NSObject

+ (NSMutableDictionary <NSString *, NSString *> *)statementmobileData;

+ (NSString*)getPreferredLanguage;

+ (NSString *)isProxy;

+ (NSString *)isVPNOn;

@end

NS_ASSUME_NONNULL_END
