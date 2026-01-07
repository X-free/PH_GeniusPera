//
//  GeniusDetailTableViewCell.h
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//

#import "BaseTableViewCell.h"
#import <GeniusPera-Swift.h>

NS_ASSUME_NONNULL_BEGIN

@interface GeniusDetailTableViewCell : BaseTableViewCell

@property (nonatomic, strong) HighMakesModel *data;

@property (nonatomic, strong) UIView *geniusCard;

@property (nonatomic, strong) UIImageView *geniusIcon;

@property (nonatomic, strong) UILabel *statusLabel;

@property (nonatomic, strong) UILabel *geniusLabel;

@end

NS_ASSUME_NONNULL_END
