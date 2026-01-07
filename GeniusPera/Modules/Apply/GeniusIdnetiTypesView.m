//
//  GeniusIdnetiTypesView.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusIdnetiTypesView.h"

@implementation GeniusIdnetiTypesView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        UIView *control = [UIView new];
        control.backgroundColor = HEXCOLOR(0xFF9415);
        control.layer.cornerRadius = 8;
        [self addSubview:control];
        [control mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.equalTo(self);
            make.height.mas_equalTo(54);
        }];
        
        UILabel *geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:15] sview:control];
        self.geniusLabel = geniusLabel;
        
        UIButton *geniusRow = [ViewHelper initBtnColor:UIColor.clearColor font:[UIFont systemFontOfSize:0] bgColor:UIColor.clearColor sview:control];
        [geniusRow setImage:[UIImage imageNamed:@"up"] forState:UIControlStateNormal];
        [geniusRow setImage:[UIImage imageNamed:@"down"] forState:UIControlStateSelected];
        [geniusRow addTarget:self action:@selector(geniusRow:) forControlEvents:UIControlEventTouchUpInside];
        
        [geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.centerY.equalTo(control);
        }];

        [geniusRow mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-6);
            make.centerY.equalTo(control);
            make.size.mas_equalTo(40);
        }];
        
        UIView *view = [UIView new];
        view.backgroundColor = UIColor.whiteColor;
        view.layer.cornerRadius = 10;
        [self addSubview:view];
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(control.mas_bottom);
            make.left.right.bottom.equalTo(self);
        }];

        [view addSubview:self.geniustack];
        [self.geniustack mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(view).insets(UIEdgeInsetsMake(0, 23, 0, 23));
        }];
        
    }
    return self;
}

- (void)geniusRow:(UIButton *)sender {
    sender.selected = !sender.selected;
    
    for (UIView *view in self.geniustack.arrangedSubviews) {
        view.hidden = sender.selected;
    }
    
    
}

- (void)setDatas:(NSArray<NSString *> *)datas {
    _datas = datas;
    
    for (UIView *view in self.geniustack.arrangedSubviews) {
        [view removeFromSuperview];
        [self.geniustack removeArrangedSubview:view];
    }
    
    UIView *tview = [ViewHelper createLineView];
    tview.backgroundColor = UIColor.clearColor;
    [self.geniustack addArrangedSubview:tview];
    [tview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(12);
    }];
    
    
    [datas enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        
        UIButton *geniusBtn = [ViewHelper initBtnColor:HEXCOLOR(0x282B6D) font:[UIFont systemFontOfSize:14] bgColor:UIColor.clearColor];
        [geniusBtn setTitle:obj forState:UIControlStateNormal];
        geniusBtn.titleLabel.textAlignment = NSTextAlignmentLeft;
        [geniusBtn setTitleColor:HEXCOLOR(0x282B6D) forState:UIControlStateNormal];
        
        [geniusBtn setTitleColor:HEXCOLOR(0x29A605) forState:UIControlStateSelected];
        
        [geniusBtn setBackgroundImage:[self imageWithColor:HEXCOLOR(0xF9FDEC)] forState:UIControlStateSelected];
        
        [self.geniustack addArrangedSubview:geniusBtn];
        
        geniusBtn.layer.cornerRadius = 12;
        geniusBtn.clipsToBounds = YES;
        
        [geniusBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(35);
        }];
        
        [geniusBtn addTarget:self action:@selector(geniusBtnClick:) forControlEvents:UIControlEventTouchUpInside];
        
        if (0 == idx) {
            self.geniusBtn = geniusBtn;
        }
        
    }];
    
    UIView *bview = [ViewHelper createLineView];
    bview.backgroundColor = UIColor.clearColor;
    [self.geniustack addArrangedSubview:bview];
    [bview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(12);
    }];
    
}

- (void)geniusBtnClick:(UIButton *)sender {
    self.geniusBtn.selected = NO;
    sender.selected = YES;
    self.geniusBtn = sender;
    
    if (self.block) {
        self.block(self.geniusBtn.titleLabel.text);
    }
    
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 12;
        _geniustack.alignment = UIStackViewAlignmentFill;
        _geniustack.axis = UILayoutConstraintAxisVertical;
        _geniustack.distribution = UIStackViewDistributionFill;
    }
    return _geniustack;
}

- (UIImage *)imageWithColor:(UIColor *)color {
    CGRect rect = CGRectMake(0.0f, 0.0f, 1.0f, 1.0f);
    UIGraphicsBeginImageContext(rect.size);
    CGContextRef context = UIGraphicsGetCurrentContext();
    
    CGContextSetFillColorWithColor(context, [color CGColor]);
    CGContextFillRect(context, rect);
    
    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    
    return image;
}

@end
