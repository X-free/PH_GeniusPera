//
//  GeniusCommonInput.h
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void(^GeniusCommonInputBlock)(UITextField *);


typedef void(^GeniusCommonEndBlock)(NSString *);


@interface GeniusCommonInput : UIView<UITextFieldDelegate>

@property (weak, nonatomic) IBOutlet UITextField *geniusField;

@property (weak, nonatomic) IBOutlet UIImageView *geniusRow;
@property (weak, nonatomic) IBOutlet UIButton *geniusControl;

@property (nonatomic, copy) GeniusCommonInputBlock block;

@property (nonatomic, copy) GeniusCommonEndBlock endBlock;

@end

NS_ASSUME_NONNULL_END
