//
//  GeniusDetailBillHeader.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusDetailBillHeader.h"


@implementation GeniusTermView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.layer.cornerRadius = 10;
        self.backgroundColor = [UIColor whiteColor];
        
        self.geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x80868B) font:[UIFont systemFontOfSize:12] sview:self];
        [self.geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(6);
            make.left.mas_equalTo(20);
        }];

        self.geniusValue = [ViewHelper initTextColor:HEXCOLOR(0x1B1C1D) font:[UIFont systemFontOfSize:12] sview:self];
        [self.geniusValue mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.geniusLabel.mas_bottom).offset(5);
            make.left.equalTo(self.geniusLabel);
        }];

    }
    return self;
}

- (void)geniusTitle:(NSString *)title value:(NSString *)value {
    
    self.geniusLabel.text = title;
    
    self.geniusValue.text = value;
}

@end

@implementation GeniusDetailBillHeader

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
                
        UIImageView *geniusaheader = [ViewHelper initImageCompontUI:@"detailBill" corner:0];
        geniusaheader.contentMode = UIViewContentModeScaleToFill;
        geniusaheader.userInteractionEnabled = YES;

        [self addSubview:geniusaheader];
        self.geniusaheader = geniusaheader;
        [geniusaheader mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.left.right.equalTo(self).inset(5);
            make.height.equalTo(geniusaheader.mas_width).multipliedBy(219.0/363.0);
        }];
        
        UILabel *geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:24] sview:self.geniusaheader];
        geniusLabel.text = @"Certification process";
        [self addSubview:geniusLabel];
        [geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.top.equalTo(geniusaheader.mas_bottom).offset(0);
        }];
        
        [self geniusContentView];
        
    }
    return self;
}

- (void)setGeniusData:(HighJudiModel *)geniusData {
    _geniusData = geniusData;
    
    self.geniusLabel.text = geniusData.annexationsproposed;
    
    self.geniusAmount.text = geniusData.shortx;
    
    [self.termView geniusTitle:geniusData.answer.saving.comparative value:geniusData.answer.saving.surprisingly];

    [self.rateView geniusTitle:geniusData.answer.saving.comparative value:geniusData.answer.saving.surprisingly];
    
}

- (void)geniusContentView {
    
    self.geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0xFF742A) font:[UIFont systemFontOfSize:18] sview:self.geniusaheader];
    self.geniusLabel.text = @"";
    [self.geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(25);
        make.top.mas_equalTo(XNWidth_Scale * 40);
    }];
    
    self.geniusAmount = [ViewHelper initTextColor:HEXCOLOR(0x1B1C1D) font:[UIFont boldSystemFontOfSize:36] sview:self.geniusaheader];
    [self.geniusAmount mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.geniusLabel);
        make.top.equalTo(self.geniusLabel.mas_bottom).offset(16);
        make.height.mas_equalTo(XNWidth_Scale * 40);
    }];
    
    [self.geniusaheader addSubview:self.termView];
    [self.geniusaheader addSubview:self.rateView];
    
    [self.termView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.right.equalTo(self.geniusaheader.mas_centerX).offset(-8);
        make.top.equalTo(self.geniusAmount.mas_bottom).offset(20);
        make.height.mas_equalTo(XNWidth_Scale * 49);
    }];
    
    [self.rateView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.centerY.equalTo(self.termView);
        make.right.mas_equalTo(-20);
    }];
    
}

- (GeniusTermView *)termView {
    if (!_termView) {
        _termView = [GeniusTermView new];
        _termView.backgroundColor = HEXCOLOR(0xF9FAFE);
        _termView.geniusValue.textColor = HEXCOLOR(0xED8642);
        _termView.geniusValue.font = [UIFont boldSystemFontOfSize:12];
    }
    return _termView;
}

- (GeniusTermView *)rateView {
    if (!_rateView) {
        _rateView = [GeniusTermView new];
        _rateView.backgroundColor = HEXCOLOR(0xF9FAFE);
        _rateView.geniusValue.textColor = HEXCOLOR(0xED8642);
        _rateView.geniusValue.font = [UIFont boldSystemFontOfSize:12];
    }
    return _rateView;
}


@end
