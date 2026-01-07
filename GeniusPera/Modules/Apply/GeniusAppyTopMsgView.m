//
//  GeniusAppyTopMsgView.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusAppyTopMsgView.h"

@implementation GeniusAppyTopMsgView

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        
        self.backgroundColor = HEXCOLOR(0xFFE2CF);
        self.layer.cornerRadius = 10;
        
        self.geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0xFF0000) font:[UIFont systemFontOfSize:12] sview:self];
        self.geniusLabel.numberOfLines = 0;
        [self.geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.equalTo(self).insets(UIEdgeInsetsMake(15, 9, 15, 9));
        }];
        
        
    }
    return self;
}

@end
