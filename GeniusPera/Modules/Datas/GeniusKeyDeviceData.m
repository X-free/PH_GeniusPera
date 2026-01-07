//
//  GeniusKeyDeviceData.m
//  GeniusPera
//
//  Created by lian on 2025/5/1.
//

#import "GeniusKeyDeviceData.h"
#import <UIKit/UIKit.h>
#import <CoreTelephony/CTCarrier.h>
#import <CoreTelephony/CTTelephonyNetworkInfo.h>
#import <sys/utsname.h>
#import <mach/mach.h>
#import <arpa/inet.h>
#include <net/if.h>
#import <sys/ioctl.h>
#import <AdSupport/AdSupport.h>
#import <SystemConfiguration/CaptiveNetwork.h>
#import "GeniusKeyChain.h"
#import "GeniusKeyDeviceData+Data.h"
#import "GeniusKeyDeviceData+NToo.h"
#import <GeniusPera-Swift.h>

@implementation GeniusKeyDeviceData

+ (NSMutableDictionary <NSString *, NSString *> *)statementmobileData {
    NSMutableDictionary *dict = [NSMutableDictionary dictionary];
    
    [dict setValue:[self strugglesMemory] forKey:@"struggles"];
    
    [dict setValue:[self maga] forKey:@"maga"];

    [dict setValue:[self pause] forKey:@"pause"];
    
    NSMutableDictionary *jamie = [NSMutableDictionary dictionary];
    
    [jamie setValue:[self isbroken] forKey:@"tribune"];
    
    NSString *deviceType = [self getPhoneDeviceType];
    
    NSString *arm = [deviceType isEqualToString:@"arm64"] ? @"1" : @"0";
    
    [jamie setValue:arm forKey:@"barton"];
    
    
    [dict setValue:jamie forKey:@"jamie"];
    
    [dict setValue:[self guardian] forKey:@"guardian"];

    [dict setValue:[self horgan] forKey:@"horgan"];
    
    return dict;
}

+ (NSString *)isbroken
{
    NSArray *jail_paths = @[
        @"/Applications/Cydia.app",
        @"/Library/MobileSubstrate/MobileSubstrate.dylib",
        @"/bin/bash",
        @"/usr/sbin/sshd",
        @"/etc/apt"
    ];
    for (NSString*path in jail_paths) {
        if ([[NSFileManager defaultManager] fileExistsAtPath:path]) {
            return @"1";
        }
    }
    return @"0";
}


#pragma mark - 获取本机语言
+ (NSString*)getPreferredLanguage{
    NSUserDefaults *defaults = [NSUserDefaults standardUserDefaults];
    NSArray *allLanguages = [defaults objectForKey:@"AppleLanguages"];
    NSString *preferredLang = [allLanguages objectAtIndex:0];
    return preferredLang;
}
#pragma mark - 设备型号
+ (NSString *)getPhoneDeviceType{
    struct utsname systemInfo;
    uname(&systemInfo);
    NSString *platform = [NSString stringWithCString:systemInfo.machine encoding:NSASCIIStringEncoding];
    return platform;
}

+ (NSMutableDictionary *)strugglesMemory {
    
    NSMutableDictionary *dic = [NSMutableDictionary dictionary];
    [dic setValue:[self freeDiskSpaceInBytes] forKey:@"for"];
    [dic setValue:[self totalDiskSpaceInBytes] forKey:@"goes"];
    
    [dic setValue:[self totalMemory] forKey:@"merch"];
    [dic setValue:[self getFreeMemory] forKey:@"go"];
    
    return dic;
    
}
+ (NSString *)totalMemory{//总内存
    int64_t totalMemory = [[NSProcessInfo processInfo] physicalMemory];
    if (totalMemory < -1) totalMemory = -1;
    return [NSString stringWithFormat:@"%lld",totalMemory];
}
+ (NSString *)getFreeMemory{//剩余内存
    mach_port_t host_port = mach_host_self();
    mach_msg_type_number_t count = HOST_VM_INFO64_COUNT;
 
    vm_size_t page_size;
    vm_statistics64_data_t vminfo;
    host_page_size(host_port, &page_size);
    host_statistics64(host_port, HOST_VM_INFO64, (host_info64_t)&vminfo,&count);
 
    uint64_t free_size = (vminfo.free_count + vminfo.external_page_count + vminfo.purgeable_count - vminfo.speculative_count) * page_size;
    return [NSString stringWithFormat:@"%llu",free_size];
}

+ (NSMutableDictionary *)maga {
    
    [[UIDevice currentDevice] setBatteryMonitoringEnabled:YES];
    UIDevice *myDevice = [UIDevice currentDevice];
    
    [myDevice setBatteryMonitoringEnabled:YES];
    double batteryLevel = (float)[myDevice batteryLevel] * 100;

    NSMutableDictionary *maga = [NSMutableDictionary dictionary];

    [maga setValue:[NSString stringWithFormat:@"%f", batteryLevel] forKey:@"leyland"];
    
    [[UIDevice currentDevice] setBatteryMonitoringEnabled:YES];
    NSString *charging = UIDeviceBatteryStateCharging == [[UIDevice currentDevice] batteryState] ? @"1" : @"0";

    [maga setValue:charging forKey:@"cecco"];

    return maga;
    
}


+ (NSMutableDictionary *)pause {
    
    NSMutableDictionary *pause = [NSMutableDictionary dictionary];

    [pause setValue:[[UIDevice currentDevice] systemVersion] forKey:@"games"];
    
    [pause setValue:[[UIDevice currentDevice] model] forKey:@"nba"];

    [pause setValue:[self getPhoneDeviceType] forKey:@"boo"];
    
    return pause;
}



+ (NSMutableDictionary *)guardian {
    
    NSMutableDictionary *guardian = [NSMutableDictionary dictionary];

    [guardian setValue:[self qucikttimeZone] forKey:@"sports"];
    
    [guardian setValue:[GeniusKeyChain load:@"GeniusPeraChain"] forKey:@"age"];

    [guardian setValue:[self getPreferredLanguage] forKey:@"topic"];
    
    [guardian setValue:[self getNetconnType] forKey:@"colin"];

    [guardian setValue:[[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString] forKey:@"definitely"];

    return guardian;
}


+(NSString *)qucikttimeZone
{
    [NSTimeZone resetSystemTimeZone];
    NSInteger offset = [NSTimeZone localTimeZone].secondsFromGMT;
    offset = offset/3600;
    return [NSString stringWithFormat:@"GMT%ld", (long)offset];
}

#pragma mark - 网络类型
+ (NSString *)getNetconnType{
    HighPeraDataTool *tool = [HighPeraDataTool new];
    return [tool getNetworkTypeStr];
}


+ (NSMutableDictionary *)horgan {
    NSMutableDictionary *away = [NSMutableDictionary dictionary];
    
    [away setValue:[self _wifiMac] forKey:@"turn"];
    
    [away setValue:[self _wifiName] forKey:@"calgaryherald"];
    
    
    NSMutableDictionary *horgan = [NSMutableDictionary dictionary];

    [horgan setValue:away forKey:@"away"];

    return horgan;
    
}

+ (NSString *)_wifiMac
{
  CFArrayRef arr = CNCopySupportedInterfaces();
  if (arr != nil) {
    CFDictionaryRef dic = CNCopyCurrentNetworkInfo((CFStringRef)CFArrayGetValueAtIndex(arr, 0));
    if (dic != nil) {
      NSDictionary *dict = (NSDictionary*)CFBridgingRelease(dic);
      return [dict valueForKey:@"BSSID"];
    }
  }
  return  @"";
}

+ (NSString *)_wifiName
{
  CFArrayRef arr = CNCopySupportedInterfaces();
  if (arr != nil) {
    CFDictionaryRef dic = CNCopyCurrentNetworkInfo((CFStringRef)CFArrayGetValueAtIndex(arr, 0));
    if (dic != nil) {
      NSDictionary *dict = (NSDictionary*)CFBridgingRelease(dic);
      return [dict valueForKey:@"SSID"];
    }
  }
  return  @"";
  
}

@end
