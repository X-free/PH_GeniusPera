//
//  GeniusKeyDeviceData+Data.m
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/9.
//

#import "GeniusKeyDeviceData+Data.h"

@implementation GeniusKeyDeviceData (Data)


#pragma mark - 手机内存、存储
+ (NSString *)freeDiskSpaceInBytes {//剩余存储
//    jinx = 4471816636;
    NSError *error = nil;
    
    NSURL *fileURL = [[NSURL alloc] initFileURLWithPath:NSTemporaryDirectory()];
    NSDictionary *results = [fileURL resourceValuesForKeys:@[NSURLVolumeAvailableCapacityForImportantUsageKey] error:&error];
    if(error){return @"0";}
    // 转成double类型 * 1000
    float deviceFreeMemory = [results[NSURLVolumeAvailableCapacityForImportantUsageKey] floatValue];
    //    if(error){return @"0";}
    return [NSString stringWithFormat:@"%.f", deviceFreeMemory];
}

+ (NSString *)totalDiskSpaceInBytes{//总存储
    NSError *error = nil;
    NSDictionary *attrs = [[NSFileManager defaultManager] attributesOfFileSystemForPath:NSHomeDirectory() error:&error];
    if (error) return @"-1";
    int64_t space =  [[attrs objectForKey:NSFileSystemSize] longLongValue];
    if (space < 0) space = -1;
    return [NSString stringWithFormat:@"%lld",space];
}

@end
