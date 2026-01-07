//
//  GeniusLoginView.h
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@protocol GeniusLoginProtocl <NSObject>

- (void)geniusloginsuccess;


@end

@interface GeniusLoginView : UIView

@property (weak, nonatomic) IBOutlet UITextField *geniusNumber;

@property (weak, nonatomic) IBOutlet UITextField *geniusCode;

@property (weak, nonatomic) IBOutlet UIButton *geniusGetCode;

@property (weak, nonatomic) IBOutlet UIButton *geniusOption;

@property (nonatomic, weak) id<GeniusLoginProtocl> delegate;

@property (nonatomic, strong) NSTimer *timer;

@property (nonatomic, assign) int time;


@end

NS_ASSUME_NONNULL_END
