//
//  GeniusMenuBarView.h
//  GeniusPera
//
//  Created by lian on 2025/4/23.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^GeniusMenuBlock)(NSString *);

@interface GeniusMenuBarView : UIView

+ (instancetype)menuBarView;

@property (weak, nonatomic) IBOutlet UIButton *geniusAll;

@property (nonatomic, strong) UIButton *geniusbtn;

@property (nonatomic, copy) GeniusMenuBlock menuBlcok;

@end

NS_ASSUME_NONNULL_END
