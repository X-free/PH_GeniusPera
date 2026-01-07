//
//  UIMacro.h
//  LaundrySheet
//
//  Created by 宇玄丶 on 2017/2/23.
//  Copyright © 2016年 北京116工作室. All rights reserved.
//

#ifndef UIMacro_h
#define UIMacro_h

//-----------------------------------  设备的宽高  ------------------------------------
#define SCREEN_WIDTH     [UIScreen mainScreen].bounds.size.width
#define SCREEN_HEIGHT    [UIScreen mainScreen].bounds.size.height
#define XNWidth_Scale        [UIScreen mainScreen].bounds.size.width/375.0f

#define StatusBarHeight [UIApplication sharedApplication].windows.firstObject.windowScene.statusBarManager.statusBarFrame.size.height

/// 判断是否是刘海屏手机
#define FullScreen (StatusBarHeight != 20)
/// 屏幕底部安全区域，判断是否是刘海屏手机，不是就为 0，是就为 34
#define BottomSafeHeight (FullScreen ? 34 : 0)
/// TabBar 的高度
#define TabBarHeight (49 + BottomSafeHeight)


#define XNColor(r, g, b, a)  [UIColor colorWithRed:(r)/255.0 green:(g)/255.0 blue:(b)/255.0 alpha:(a)]


#define NavigationBarHeight 64.0
//-----------------------------------  颜色  ------------------------------------
#define HEXCOLOR(rgbValue)  [ComColorManager colorWithHex:rgbValue alpha:1.f]
#define HEXCOLORA(rgbValue,a) [ComColorManager colorWithHex:rgbValue alpha:a]
#define color(r,g,b,al) [UIColor colorWithRed:r/255.0 green:g/255.0 blue:b/255.0 alpha:al]

#define RGBA(r,g,b,a) [UIColor colorWithRed:(float)r/255.0f green:(float)g/255.0f blue:(float)b/255.0f alpha:a]


//***********************手机型号************************//
#define IS_IPHONE (UI_USER_INTERFACE_IDIOM() == UIUserInterfaceIdiomPhone)
#define SCREEN_MAX_LENGTH (MAX(SCREEN_WIDTH, SCREEN_HEIGHT))
#define IS_IPHONE_4_OR_LESS (IS_IPHONE && SCREEN_MAX_LENGTH < 568.0)

//-----------------------------------  font  ------------------------------------
#define FONT_LARGE      ([[UIDevice currentDevice].systemVersion floatValue] >= 9.0)?[UIFont fontWithName:@"STHeitiSC-Light" size:18]:\
                        [UIFont systemFontOfSize:18]
#define FONT_NORMAL     ([[UIDevice currentDevice].systemVersion floatValue] >= 9.0)?[UIFont fontWithName:@"STHeitiSC-Light" size:14]:\
                        [UIFont systemFontOfSize:14]
#define FONT_MID        ([[UIDevice currentDevice].systemVersion floatValue] >= 9.0)?[UIFont fontWithName:@"STHeitiSC-Light" size:12]:\
                        [UIFont systemFontOfSize:12]
#define FONT_SMALL      ([[UIDevice currentDevice].systemVersion floatValue] >= 9.0)?[UIFont fontWithName:@"STHeitiSC-Light" size:10]:\
                        [UIFont systemFontOfSize:12]
#define FONT(a)         ([[UIDevice currentDevice].systemVersion floatValue] >= 9.0)?[UIFont fontWithName:@"STHeitiSC-Light" size:a]:\
                        [UIFont systemFontOfSize:a]


#endif /* UIMacro_h */
