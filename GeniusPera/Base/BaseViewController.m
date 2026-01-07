//
//  BaseViewController.m
//  LaundrySheet
//
//  Created by 宇玄丶 on 2017/2/23.
//  Copyright © 2016年 北京116工作室. All rights reserved.
//

#import "BaseViewController.h"
#import <GeniusPera-Swift.h>

@interface BaseViewController ()

@end

@implementation BaseViewController

#pragma mark - life style
- (void)viewDidLoad
{
    [super viewDidLoad];
    self.automaticallyAdjustsScrollViewInsets = NO;
    self.view.backgroundColor = HEXCOLOR(0xFFEDEB);
    
    if (GeniusAddrTool.share.list.count == 0) {
        [GeniusAddrTool.share getHighList];
    }
    
    [self loadSubViews];
    [self.view bringSubviewToFront:self.navBar];
    [self layoutConstraints];
    
    [GeniusTrackingTool share].vs = [NSDate date].timeIntervalSince1970;
    
}

- (void)viewWillAppear:(BOOL)animated {
    [super viewWillAppear:animated];
    [self loadData];
}

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (void)loadSubViews
{
    WS(weakSelf);
    [self.view addSubview:self.contentView];
    [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(weakSelf.view).insets(UIEdgeInsetsMake(0, 0, 0, 0));
    }];
    self.contentView.backgroundColor = HEXCOLOR(0xFFEDEB);
}

- (void)layoutNavigationBar
{
    WS(weakSelf);
    [self.view addSubview:self.navBar];
    [self.navBar addSubview:self.leftBtn];
    [self.navBar addSubview:self.rightBtn];
    self.leftBtn.hidden = (self.navigationController.childViewControllers.count<=1);
    
    self.leftBtn.hidden = NO;
    
    self.rightBtn.hidden = YES;
    [self.navBar addSubview:self.titleLabel];
    
    [self.navBar mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(weakSelf.view);
        make.top.equalTo(weakSelf.view);
        make.right.equalTo(weakSelf.view);
        make.height.mas_equalTo(StatusBarHeight + 44);
    }];
    
    [self.leftBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(weakSelf.navBar).offset(0);
        make.top.equalTo(weakSelf.navBar).offset(StatusBarHeight + 5);
        make.width.mas_equalTo(60);
        make.height.mas_equalTo(40);
    }];
    
    [self.rightBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.equalTo(weakSelf.navBar);
        make.top.equalTo(weakSelf.navBar).offset(20);
        make.width.mas_equalTo(40);
        make.height.mas_equalTo(40);
    }];
    
    [self.titleLabel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(weakSelf.leftBtn.mas_right).offset(5);
        make.right.mas_equalTo(weakSelf.rightBtn.mas_left).offset(-5);
        make.centerY.equalTo(self.leftBtn);
        make.height.mas_equalTo(40);
    }];
    [self.view setNeedsLayout];
}

- (void)addApplybgView {
    self.applybg = [ViewHelper initImageCompontUI:@"applybg" corner:0];
    [self.contentView insertSubview:self.applybg atIndex:0];
    [self.applybg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

- (void)layoutConstraints
{
    
}

- (void)loadData
{
    
}

#pragma mark - actions
- (void)leftBtnAction
{
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)rightBtnAction
{
    
}

#pragma mark - getters and setters
- (UIView *)navBar
{
    if (!_navBar) {
        _navBar= [[UIView alloc] init];
        _navBar.backgroundColor = [UIColor clearColor];
    }
    return _navBar;
}

- (UIButton *)leftBtn
{
    if (!_leftBtn) {
        _leftBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_leftBtn setImage:[UIImage imageNamed:@"Iconly-Light-Outline-Arrow"] forState:UIControlStateNormal];
        [_leftBtn addTarget:self action:@selector(leftBtnAction) forControlEvents:UIControlEventTouchUpInside];
        _leftBtn.titleLabel.font = FONT(15);
        [_leftBtn setContentMode:UIViewContentModeCenter];
        _leftBtn.imageView.layer.masksToBounds = YES;
    }
    return _leftBtn;
}

- (UIButton *)rightBtn
{
    if (!_rightBtn) {
        _rightBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_rightBtn setImage:[UIImage imageNamed:@"fm_share_20x20_"] forState:UIControlStateNormal];
        [_rightBtn addTarget:self action:@selector(rightBtnAction) forControlEvents:UIControlEventTouchUpInside];
        _rightBtn.titleLabel.font = FONT(15);
        _rightBtn.titleLabel.textAlignment = NSTextAlignmentRight;
        [_rightBtn setContentMode:UIViewContentModeCenter];
    }
    return _rightBtn;
}

- (UIView *)titleLabel
{
    if (!_titleLabel) {
        _titleLabel= [[UILabel alloc] init];
        _titleLabel.font = [UIFont boldSystemFontOfSize:18];
        _titleLabel.textColor = HEXCOLOR(0x1B1C1D);
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}

- (UIView *)contentView
{
    if (!_contentView) {
        _contentView = [[UIView alloc] init];
        _contentView.backgroundColor = [UIColor clearColor];
    }
    return _contentView;
}


@end
