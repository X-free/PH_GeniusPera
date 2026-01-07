//
//  GeniusIdenViewController.h
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "BaseViewController.h"
#import <GeniusPera-Swift.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^DQImageInfoBlock) (UIImage *image, NSArray <NSDictionary *> *, NSString *);

@interface GeniusIdenViewController : BaseViewController

@property (nonatomic, copy) NSString *jackie;

@property (nonatomic, copy) NSString *alcohol;

@property (nonatomic, copy) NSString *pronged;

@property (nonatomic, copy) DQImageInfoBlock infoBlock;

@property (nonatomic, strong) HighMakesModel *applyModel;

@property (nonatomic, strong) HighIdenViewModel *viewModel;

@end

NS_ASSUME_NONNULL_END
