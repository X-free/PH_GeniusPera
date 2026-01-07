//
//  GeniusDetailBillHeader.h
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import <UIKit/UIKit.h>
#import <GeniusPera-Swift.h>

NS_ASSUME_NONNULL_BEGIN


@interface GeniusTermView : UIView

@property (nonatomic, strong) UILabel *geniusLabel;

@property (nonatomic, strong) UILabel *geniusValue;

- (void)geniusTitle:(NSString *)title value:(NSString *)value;

@end

@interface GeniusDetailBillHeader : UIView

@property (nonatomic, strong) UIImageView *geniusaheader;

@property (nonatomic, strong) UILabel *geniusLabel;

@property (nonatomic, strong) UILabel *geniusAmount;

@property (nonatomic, strong) HighJudiModel *geniusData;


@property (nonatomic, strong) GeniusTermView *termView;

@property (nonatomic, strong) GeniusTermView *rateView;

@end

NS_ASSUME_NONNULL_END
