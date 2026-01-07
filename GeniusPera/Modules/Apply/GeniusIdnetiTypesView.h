//
//  GeniusIdnetiTypesView.h
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^GeniusTypeBlock)(NSString *);

@interface GeniusIdnetiTypesView : UIView

@property (nonatomic, strong) UIStackView *geniustack;

@property (nonatomic, strong) NSArray <NSString *> *datas;

@property (nonatomic, strong) UILabel *geniusLabel;

@property (nonatomic, strong) UIButton *geniusBtn;

@property (nonatomic, copy) GeniusTypeBlock block;

@end

NS_ASSUME_NONNULL_END
