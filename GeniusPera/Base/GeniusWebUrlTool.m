//
//  GeniusWebUrlTool.m
//  GeniusPera
//
//  Created by lian on 2025/5/13.
//

#import "GeniusWebUrlTool.h"
#import <GeniusPera-Swift.h>

@implementation GeniusWebUrlTool

+ (NSString *)geniusWebUrl:( NSString *)url {
    
    
    return [HighRequestPath highPahtPrams:url];
}

@end
