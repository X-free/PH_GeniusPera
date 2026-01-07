//
//  GeniusCommonInput.m
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

#import "GeniusCommonInput.h"

@implementation GeniusCommonInput


- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.geniusField.delegate = self;
    
    
}


- (IBAction)geniusControlTap:(id)sender {
    
    if (self.block) {
        self.block(self.geniusField);
    }
    
}

- (void)textFieldDidEndEditing:(UITextField *)textField {
    if (self.endBlock) {
        self.endBlock(textField.text);
    }
}

/*
// Only override drawRect: if you perform custom drawing.
// An empty implementation adversely affects performance during animation.
- (void)drawRect:(CGRect)rect {
    // Drawing code
}
*/

@end
