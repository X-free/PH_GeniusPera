//
//  GeniusLoginView.m
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//
#import "GeniusLoginView.h"
#import <GeniusPera-Swift.h>

@interface GeniusLoginView()

@property (nonatomic, strong) HighPerInViewModel *viewModel;

@end

@implementation GeniusLoginView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    self.geniusNumber.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 15, 44)];
    self.geniusNumber.leftViewMode = UITextFieldViewModeAlways;
    
    self.geniusCode.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 15, 44)];
    self.geniusCode.leftViewMode = UITextFieldViewModeAlways;
    
    self.viewModel = [HighPerInViewModel new];
    
}

- (IBAction)geniusGetCodeClick:(id)sender {
    WS(weakSelf);
 
    
    [self.viewModel highCodeGetWithPhone:self.geniusNumber.text complete:^(BOOL success) {
       
        if (success) {
            weakSelf.time = 60;
            weakSelf.timer = [NSTimer scheduledTimerWithTimeInterval:1 target:self selector:@selector(operatePerSecond) userInfo:nil repeats:YES];
            [weakSelf.geniusCode becomeFirstResponder];
        }
    }];
    
    
}

- (IBAction)geniusLoginClick:(id)sender {
    WS(weakSelf);
    
    [self.viewModel highCodeInPhone:self.geniusNumber.text code:self.geniusCode.text complete:^(HighPerInModel * _Nonnull model) {
        
            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(geniusloginsuccess)]) {
                [weakSelf.delegate performSelector:@selector(geniusloginsuccess)];
            }
        
    }];
    
}

- (IBAction)geniusVOZRequest:(id)sender {
    WS(weakSelf);
    
    [self.viewModel highCodeVozWithPhone:self.geniusNumber.text complete:^(BOOL success) {
       
        if (success) {
            
            [weakSelf.geniusCode becomeFirstResponder];
        }
    }];
    
    
}

- (IBAction)geniusOptionClick:(id)sender {
    self.geniusOption.selected = !self.geniusOption.selected;
}

- (IBAction)geniusPrivacyClick:(id)sender {
    
    NSString *inc = [[NSUserDefaults standardUserDefaults] valueForKey:@"inc"];
    
    GeniusWebController *web = [GeniusWebController new];
    web.targetURL = inc;
    [AppCommon pushViewController:web animated:YES];

}


//实现定时器中的方法
- (void)operatePerSecond {
    if (self.time == 0) {
        [self.timer invalidate];
        self.time = 60;
        [self.geniusGetCode setTitle:@"Get code" forState:UIControlStateNormal];
        self.geniusGetCode.enabled = YES;
    }else {
        self.geniusGetCode.enabled = NO;
        self.time --;
        [self.geniusGetCode setTitle:[NSString stringWithFormat:@"%ds" ,self.time] forState:UIControlStateNormal];
    }
}

- (void)dealloc {
    [self.timer invalidate];
}

@end
