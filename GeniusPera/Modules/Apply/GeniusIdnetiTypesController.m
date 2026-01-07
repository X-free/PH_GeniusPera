//
//  GeniusIdnetiTypesController.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusIdnetiTypesController.h"
#import "GeniusIdnetiTypesView.h"
#import <GeniusPera-Swift.h>

@interface GeniusIdnetiTypesController ()

@property (nonatomic, strong) UIStackView *geniustack;

@property (nonatomic, strong) GeniusIdnetiTypesView *recommType;

@property (nonatomic, strong) GeniusIdnetiTypesView *defalutType;


@end

@implementation GeniusIdnetiTypesController

- (void)viewDidLoad {
    [super viewDidLoad];

    [self layoutNavigationBar];
    
    self.titleLabel.text = @"ldentity Authentication";
    
    UIScrollView *scroll = [UIScrollView new];
    scroll.showsVerticalScrollIndicator = NO;
    scroll.clipsToBounds = YES;
    scroll.layer.cornerRadius = 10;
    [self.view addSubview:scroll];
    [scroll mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(StatusBarHeight + 50, 16, BottomSafeHeight + 12, 16));
    }];
    
    [scroll addSubview:self.geniustack];
    [self.geniustack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(scroll);
        make.width.mas_equalTo(SCREEN_WIDTH - 32);
    }];
    
    self.recommType = [GeniusIdnetiTypesView new];
    self.recommType.geniusLabel.text = @"Recommended lD Type";
    self.recommType.datas = self.response.buying;
    [self.geniustack addArrangedSubview:self.recommType];
    
    self.defalutType = [GeniusIdnetiTypesView new];
    self.defalutType.geniusLabel.text = @"Other lD Type";
    self.defalutType.datas = self.response.row;
    [self.geniustack addArrangedSubview:self.defalutType];
 
    WS(weakSelf);
    self.recommType.block = ^(NSString * _Nonnull type) {
        [weakSelf option:type];
    };
    
    self.defalutType.block = ^(NSString * _Nonnull type) {
        [weakSelf option:type];
    };
    
}

- (void)option:(NSString *)type {
    [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"2" arthur:@""];
    [self.navigationController popViewControllerAnimated:NO];
    if (self.identiBlock) {
        self.identiBlock(type);
    }
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 32;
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
