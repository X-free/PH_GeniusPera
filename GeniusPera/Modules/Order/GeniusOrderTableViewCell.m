//
//  GeniusOrderTableViewCell.m
//  GeniusPera
//
//  Created by lian on 2025/4/25.
//

#import "GeniusOrderTableViewCell.h"
#import <GeniusPera-Swift.h>

@implementation GeniusOrderTableViewCell

- (void)buildCellView {
    
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
  
    [self.contentView addSubview:self.geniusCard];
    [self.geniusCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(0, 16, 16, 16));
    }];
        
    self.geniusIcon = [ViewHelper initImageCompontUI:@"" corner:4];
    [self.geniusCard addSubview:self.geniusIcon];
   
    [self.geniusIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.size.mas_equalTo(35);
        make.top.equalTo(self.geniusCard).inset(12);
    }];
    
    self.geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x000000) font:[UIFont systemFontOfSize:15] sview:self.geniusCard];
    self.geniusLabel.text = @"Genius Pera";
    [self.geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.geniusIcon.mas_right).offset(17);
        make.centerY.equalTo(self.geniusIcon);
    }];
    
    UIView *line = [ViewHelper createLineView];
    [self.geniusCard addSubview:line];
    [line mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(56);
        make.left.mas_equalTo(16);
        make.right.mas_equalTo(-16);
        make.height.mas_equalTo(1/UIScreen.mainScreen.scale);
    }];

    self.geniusAmount = [ViewHelper initTextColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:20] sview:self.geniusCard];
    [self.geniusAmount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.geniusIcon);
        make.height.mas_equalTo(XNWidth_Scale * 16);
        make.top.equalTo(self.geniusIcon.mas_bottom).offset(22);
    }];

    self.geniusTerm = [ViewHelper initTextColor:HEXCOLOR(0x62666A) font:[UIFont systemFontOfSize:14] sview:self.geniusCard];
    [self.geniusTerm mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-16);
        make.centerY.equalTo(self.geniusAmount);
    }];
    
    [self.geniusCard addSubview:self.geniustack];
    [self.geniustack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.equalTo(self.geniusAmount.mas_bottom).offset(13);
        make.left.equalTo(self.geniusIcon);
        make.right.equalTo(self.geniusTerm);
        make.bottom.equalTo(self.geniusCard.mas_bottom).offset(-56);
    }];
    
    self.geniuStutus = [ViewHelper initBtnColor:HEXCOLOR(0x333333) font:[UIFont systemFontOfSize:14] bgColor:HEXCOLOR(0xFFCF4A) sview:self.geniusCard];
    self.geniuStutus.userInteractionEnabled = NO;
    self.geniuStutus.layer.cornerRadius = 8;
    [self.geniuStutus mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-16);
        make.bottom.mas_equalTo(-20);
        make.size.mas_equalTo(CGSizeMake(79, 32));
    }];

    self.geniuAgree = [ViewHelper initBtnColor:HEXCOLOR(0x29A605) font:[UIFont systemFontOfSize:14] bgColor:UIColor.clearColor sview:self.geniusCard];
    [self.geniuAgree mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.geniusIcon);
        make.centerY.equalTo(self.geniuStutus);
    }];
    [self.geniuAgree addTarget:self action:@selector(geniuAgreeView) forControlEvents:UIControlEventTouchUpInside];
    
}

- (void)geniuAgreeView {
    GeniusWebController *web = [GeniusWebController new];
    web.targetURL = self.agrreUrl;
    [AppCommon pushViewController:web animated:YES];
}

- (UIView *)geniusCard {
    if (!_geniusCard) {
        _geniusCard = [UIView new];
        _geniusCard.backgroundColor = UIColor.whiteColor;
        _geniusCard.layer.cornerRadius = 10;
    }
    return _geniusCard;
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 8;
        _geniustack.alignment = UIStackViewAlignmentFill;
        _geniustack.axis = UILayoutConstraintAxisVertical;
        _geniustack.distribution = UIStackViewDistributionFill;
    }
    return _geniustack;
}

@end
