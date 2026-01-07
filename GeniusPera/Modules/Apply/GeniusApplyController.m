//
//  GeniusApplyController.m
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

#import "GeniusApplyController.h"
#import "GeniusCommonInput.h"
#import <GeniusPera-Swift.h>


@interface GeniusApplyController ()
@property (nonatomic, strong) UIStackView *geniustack;

@property (nonatomic, strong) HighApperaViewModel *viewModel;

@end

@implementation GeniusApplyController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.viewModel = [HighApperaViewModel new];
    
    UIScrollView *scroll = [UIScrollView new];
    scroll.showsVerticalScrollIndicator = NO;
    scroll.clipsToBounds = YES;
    scroll.layer.cornerRadius = 10;
    scroll.backgroundColor = UIColor.whiteColor;
    [self.view addSubview:scroll];
    [scroll mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(StatusBarHeight + 50, 16, BottomSafeHeight + 88, 16));
    }];
    
    [scroll addSubview:self.geniustack];
    [self.geniustack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(scroll).insets(UIEdgeInsetsMake(24, 16, 27, 16));
        make.width.mas_equalTo(SCREEN_WIDTH - 64);
    }];
    
    
    self.geniusBtn = [ViewHelper initBtnColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:16] bgColor:HEXCOLOR(0xFFCF4A) sview:self.view];
    [self.geniusBtn setTitle:@"Next" forState:UIControlStateNormal];
    [self.geniusBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-BottomSafeHeight - 12);
        make.left.right.equalTo(self.contentView).inset(15);
        make.height.mas_equalTo(44);
    }];
    [self.geniusBtn addTarget:self action:@selector(applyBeforeClick) forControlEvents:UIControlEventTouchUpInside];

    [self layoutNavigationBar];
    self.titleLabel.text = self.applyModel.comparative;

}

- (void)loadData {
    WS(weakSelf);
    NSString *url = @"";
 
    if ([self.applyModel.vice isEqualToString:@"againb"]) {
        url = @"banner/wikimedia";
    } else if ([self.applyModel.vice isEqualToString:@"againc"]) {
        url = @"banner/germany";
    } else if ([self.applyModel.vice isEqualToString:@"againe"]) {
        url = @"banner/site";
    }
    
    
    [self.viewModel highPeraDataWithPath:url params:@{@"jackie": self.jackie} complete:^(BOOL ss) {
        [weakSelf geniusSubView];
    }];
    
    
}

- (void)geniusSubView {
    
    for (HighApperaList *model in self.viewModel.hModel.globalnews) {
        
        UILabel *geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x62666A) font:[UIFont systemFontOfSize:14]];
        geniusLabel.text = model.comparative;
        [self.geniustack addArrangedSubview:geniusLabel];
        [self.geniustack setCustomSpacing:8 afterView:geniusLabel];
        
        GeniusCommonInput *view = [[NSBundle mainBundle] loadNibNamed:@"GeniusCommonInput" owner:nil options:nil].firstObject;
        [self.geniustack addArrangedSubview:view];
        view.geniusField.placeholder = model.leaving;
        view.geniusField.text = model.butterfield;
//        RACChannelTo(view.geniusField, text) = RACChannelTo(model, butterfield);
        view.endBlock = ^(NSString * _Nonnull text) {
            model.butterfield = text;
        };
        
        if (1 == model.refusing) {
            view.geniusField.keyboardType = UIKeyboardTypeNumberPad;
        }
        
        if (![model.option isEqualToString:@"flowmenotb"]) {
            view.geniusRow.hidden = NO;
            view.geniusControl.hidden = NO;

            __weak typeof(view)weakView = view;
            view.block = ^(UITextField * _Nonnull filed) {
                
                [self.view endEditing:YES];
                
                if ([model.option isEqualToString:@"flowmenotc"]) {
                    GeniusAddrsPickerView *picker = [GeniusAddrsPickerView new];
                    picker.finishCallback = ^(NSDictionary<NSString *,id> * _Nonnull data) {
                        model.butterfield = [data valueForKey:@"title"];
                        weakView.geniusField.text = [data valueForKey:@"title"];
                    };
                    [self presentViewController:picker animated:YES completion:nil];
                    return;
                }
                
                GeniusEnumPickerView *picker = [GeniusEnumPickerView new];
                picker.list = model.intellectuals;
                picker.edited = model.edited;
                picker.finishCallback = ^(NSDictionary<NSString *,id> * _Nonnull data) {
                    model.butterfield = [data valueForKey:@"calgaryherald"];
                    model.edited = [data valueForKey:@"edited"];
                    weakView.geniusField.text = [data valueForKey:@"calgaryherald"];
                };
                [self presentViewController:picker animated:YES completion:nil];
            };
        }
    }
    
}

- (void)applyBeforeClick {
    
    [self.view endEditing:YES];
    
    NSString *banNo = @"";
    
    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    [dicts setValue:self.jackie forKey:@"jackie"];
    for (HighApperaList *model in self.viewModel.hModel.globalnews) {
        if ([model.option isEqualToString:@"flowmenota"]) {
            [dicts setValue:model.edited forKey:model.mediawiki];
        } else {
            [dicts setValue:model.butterfield forKey:model.mediawiki];
        }
        if ([model.mediawiki isEqualToString:@"cardNo"]) {
            banNo = model.butterfield;
        }
    }
        
    NSString *url = @"";
 
    if ([self.applyModel.vice isEqualToString:@"againb"]) {
        url = @"banner/trademark";
    } else if ([self.applyModel.vice isEqualToString:@"againc"]) {
        url = @"banner/austria";
    } else if ([self.applyModel.vice isEqualToString:@"againe"]) {
        url = @"banner/terms";
    }
    
    WS(weakSelf);

    [self.viewModel highPeraDataWithPath:url params:dicts complete:^(BOOL success) {
        
        if (!success) {
            return;
        }
        
        [weakSelf geniusSubView];
        
        
        if ([weakSelf.applyModel.vice isEqualToString:@"againb"]) {
            [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"5" arthur:@""];

        } else if ([weakSelf.applyModel.vice isEqualToString:@"againc"]) {
            [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"6" arthur:@""];

        } else if ([weakSelf.applyModel.vice isEqualToString:@"againe"]) {
            [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"8" arthur:@""];

        }
        
        [weakSelf.navigationController popViewControllerAnimated:YES];
        
    }];
    
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 16;
        _geniustack.alignment = UIStackViewAlignmentFill;
        _geniustack.axis = UILayoutConstraintAxisVertical;
        _geniustack.distribution = UIStackViewDistributionFill;
    }
    return _geniustack;
}

/*
#pragma mark - Navigation

// In a storyboard-based application, you will often want to do a little preparation before navigation
- (void)prepareForSegue:(UIStoryboardSegue *)segue sender:(id)sender {
    // Get the new view controller using [segue destinationViewController].
    // Pass the selected object to the new view controller.
}
*/

@end
