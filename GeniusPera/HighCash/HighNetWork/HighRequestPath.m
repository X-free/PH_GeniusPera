//
//  HighRequestPath.m
//  GeniusPera
//
//  Created by Flyer Free on 2025/6/23.
//

#import "HighRequestPath.h"
#import "GeniusKeyChain.h"
#import <AdSupport/AdSupport.h>

@implementation HighRequestPath

+ (NSString *)highPahtPrams:(NSString *)url {
    
    NSString *offering = [[NSUserDefaults standardUserDefaults] valueForKey:@"offering"];

    if ([url containsString:@"?"]) {
        url = [url stringByAppendingFormat:@"&offering=%@", offering];
    } else {
        url = [url stringByAppendingFormat:@"?offering=%@", offering];
    }
    
    NSString *conductdevelopersstatisticscookie  = [[NSUserDefaults standardUserDefaults] valueForKey:@"conductdevelopersstatisticscookie"];
    
    url = [url stringByAppendingFormat:@"&conductdevelopersstatisticscookie=%@", conductdevelopersstatisticscookie];
    
    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    
    [dicts setValue:@"1.0.0" forKey:@"urged"];
    
    [dicts setValue:[[UIDevice currentDevice] model] forKey:@"dylan"];
    
    [dicts setValue:[[[ASIdentifierManager sharedManager] advertisingIdentifier] UUIDString] forKey:@"mocks"];

    [dicts setValue:[[UIDevice currentDevice] systemVersion] forKey:@"survive"];

    [dicts setValue:[GeniusKeyChain load:@"GeniusPeraChain"] forKey:@"robertson"];

    __block NSString *comUrl = @"";
    
    [dicts enumerateKeysAndObjectsUsingBlock:^(id  _Nonnull key, id  _Nonnull obj, BOOL * _Nonnull stop) {
            
        comUrl = [comUrl stringByAppendingFormat:@"&%@=%@", key, [dicts valueForKey:key]];
    }];
    
    url = [url stringByAppendingString:comUrl];
        
    return url;
}

@end
