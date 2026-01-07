//
//  GeniusMenuBarView.m
//  GeniusPera
//
//  Created by lian on 2025/4/23.
//

#import "GeniusMenuBarView.h"

@implementation GeniusMenuBarView

+ (instancetype)menuBarView {
    GeniusMenuBarView *view = [[NSBundle mainBundle] loadNibNamed:@"GeniusMenuBarView" owner:self options:nil][0];
    view.frame = CGRectMake(0, StatusBarHeight + 44, SCREEN_WIDTH, 50);
    view.geniusbtn = view.geniusAll;
    return view;
}

- (IBAction)menuBarClick:(UIButton *)sender {
    
    self.geniusbtn.titleLabel.font = [UIFont systemFontOfSize:14];
    [self.geniusbtn setTitleColor:HEXCOLOR(0x1B1C1D) forState:UIControlStateNormal];
    
    sender.titleLabel.font = [UIFont boldSystemFontOfSize:14];
    [sender setTitleColor:HEXCOLOR(0x000000) forState:UIControlStateNormal];

    self.geniusbtn = sender;
    
    if (self.menuBlcok) {
        self.menuBlcok([NSString stringWithFormat:@"%ld", sender.tag]);
    }
    
}

@end
