//
//  GeniusDetailTableViewCell.m
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//

#import "GeniusDetailTableViewCell.h"

@implementation GeniusDetailTableViewCell

- (void)buildCellView {
    
    self.backgroundColor = UIColor.clearColor;
    self.contentView.backgroundColor = UIColor.clearColor;
        
    self.geniusCard = [UIView new];
    self.geniusCard.backgroundColor = UIColor.whiteColor;
    self.geniusCard.layer.cornerRadius = 20;
    [self.contentView addSubview:self.geniusCard];
    [self.geniusCard mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.contentView).insets(UIEdgeInsetsMake(5, 16, 5, 16));
    }];
    
    self.geniusIcon = [ViewHelper initImageCompontUI:@"" corner:35/2.];
    self.geniusIcon.backgroundColor = HEXCOLOR(0xFF9415);
    [self.geniusCard addSubview:self.geniusIcon];
   
    [self.geniusIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(16);
        make.size.mas_equalTo(35);
        make.centerY.equalTo(self.geniusCard);
    }];
    
    self.statusLabel = [ViewHelper initTextColor:HEXCOLOR(0xFFFFFF) font:[UIFont boldSystemFontOfSize:16] sview:self.geniusIcon];
    [self.statusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.center.equalTo(self.geniusIcon);
    }];
    
    self.geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x000000) font:[UIFont systemFontOfSize:14] sview:self.geniusCard];
    self.geniusLabel.text = @"Genius Pera";
    [self.geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.geniusIcon.mas_right).offset(17);
        make.centerY.equalTo(self.geniusIcon);
    }];
    
    UIImageView *row = [ViewHelper initImageCompontUI:@"detailrow" corner:0];
    [self.geniusCard addSubview:row];
    [row mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-14);
        make.centerY.equalTo(self.geniusIcon);
    }];

}

- (void)setCellData:(id)item atIndexPath:(NSIndexPath *)indexPath {
    self.data = item;
    
    [self.geniusIcon sd_setImageWithURL:[NSURL URLWithString:self.data.edward]];
    
    if (self.data.jen) {
        self.geniusIcon.backgroundColor = HEXCOLOR(0xC1FD57);
        self.statusLabel.text = @"✔️";
    } else {
        self.geniusIcon.backgroundColor = HEXCOLOR(0xFF9415);
        self.statusLabel.text = [NSString stringWithFormat:@"%ld", indexPath.row + 1];
    }
    
    self.geniusLabel.text = self.data.comparative;
    
}


@end


