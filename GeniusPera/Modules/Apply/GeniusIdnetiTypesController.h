//
//  GeniusIdnetiTypesController.h
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "BaseViewController.h"
#import <GeniusPera-Swift.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^GeniusIdnetiBlock)(NSString *);

@interface GeniusIdnetiTypesController : BaseViewController

@property (nonatomic, strong) HighIdenModel *response;

@property (nonatomic, copy) GeniusIdnetiBlock identiBlock;

@end

NS_ASSUME_NONNULL_END
