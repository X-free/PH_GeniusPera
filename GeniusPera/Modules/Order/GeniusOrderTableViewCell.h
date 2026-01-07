//
//  GeniusOrderTableViewCell.h
//  GeniusPera
//
//  Created by lian on 2025/4/25.
//

#import "BaseTableViewCell.h"


NS_ASSUME_NONNULL_BEGIN

@interface GeniusOrderTableViewCell : BaseTableViewCell

@property (nonatomic, strong) UIView *geniusCard;

@property (nonatomic, strong) UIImageView *geniusIcon;

@property (nonatomic, strong) UILabel *geniusLabel;

@property (nonatomic, strong) UILabel *geniusAmount;

@property (nonatomic, strong) UILabel *geniusTerm;

@property (nonatomic, strong) UIStackView *geniustack;

@property (nonatomic, strong) UIButton *geniuAgree;

@property (nonatomic, strong) UIButton *geniuStutus;

@property (nonatomic, copy) NSString *agrreUrl;

@end

NS_ASSUME_NONNULL_END
