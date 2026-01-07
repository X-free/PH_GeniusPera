//
//  GeniusLoginViewController.m
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//

#import "GeniusLoginViewController.h"
#import "GeniusLoginView.h"
#import <GeniusPera-Swift.h>

@interface GeniusLoginViewController ()<GeniusLoginProtocl>

@end

@implementation GeniusLoginViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.

    GeniusLoginView *loginView = [[NSBundle mainBundle] loadNibNamed:@"GeniusLoginView" owner:self options:nil][0];
    loginView.delegate = self;
    [self.contentView addSubview:loginView];
    [loginView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
    
    [self layoutNavigationBar];

}

- (void)geniusloginsuccess {
    [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"1" arthur:@""];
    [AppCommon popViewControllerAnimated:YES];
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
