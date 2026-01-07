//
//  GeniusDetailViewController.m
//  GeniusPera
//
//  Created by lian on 2025/4/24.
//

#import "GeniusDetailViewController.h"
#import "GeniusDetailTableViewCell.h"
#import "GeniusDetailBillHeader.h"
#import "GeniusIdenViewController.h"
#import "GeniusApplyController.h"
#import "GeniusContactController.h"
#import <GeniusPera-Swift.h>

@interface GeniusDetailViewController ()

@property(nonatomic,strong)BaseTableView *shopTableView;

@property (nonatomic, strong) GeniusDetailBillHeader *billHeader;

@property (nonatomic, strong) UIStackView *geniusStack;

@property (nonatomic, strong) UIButton *obutton;

@property (nonatomic, strong) UIButton *agreeBtn;

@property (nonatomic, strong) HighDetailViewModel *viewModel;

@end

@implementation GeniusDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    [self.contentView addSubview:self.shopTableView];
    self.shopTableView.tableHeaderView = self.billHeader;
    
    [self layoutNavigationBar];
        
    self.viewModel = [HighDetailViewModel new];
    
}

- (void)loadData {
    WS(weakSelf);
    [self.viewModel highDetailDataWithJackie:self.jackie complete:^(BOOL success) {
            
        [weakSelf.shopTableView.mj_header endRefreshing];
        
        if (success) {
            
            weakSelf.shopTableView.dataArray = [NSMutableArray arrayWithArray: weakSelf.viewModel.hModel.makes];
            weakSelf.billHeader.geniusData = weakSelf.viewModel.hModel.judi;
            [weakSelf.shopTableView reloadData];
            weakSelf.titleLabel.text =  weakSelf.viewModel.hModel.judi.annexationsproposed;
            [weakSelf.geniusBtn setTitle: weakSelf.viewModel.hModel.judi.canadapolitical forState:UIControlStateNormal];
            
            
        }
        
        if ( weakSelf.viewModel.hModel.things.comparative.length > 0) {
            [weakSelf.agreeBtn setTitle: weakSelf.viewModel.hModel.things.comparative forState:UIControlStateNormal];
            weakSelf.geniusStack.hidden = NO;
        } else {
            weakSelf.geniusStack.hidden = YES;
        }
    }];
}

- (void)loadSubViews {
    [super loadSubViews];
    self.titleLabel.text = @"Detail";
    [self.contentView addSubview:self.shopTableView];
    [self.shopTableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(StatusBarHeight + 44, 0, BottomSafeHeight + 95, 0));
    }];
    [self.shopTableView setIsRefresh:YES];
    WS(weakSelf);
    self.shopTableView.headerWithRefreshingBlock = ^{
        [weakSelf loadData];
    };

}

- (void)geniusAgree {
    
    self.geniusStack = [UIStackView new];
    self.geniusStack.hidden = YES;
    self.geniusStack.axis = UILayoutConstraintAxisHorizontal;
    [self.view addSubview:self.geniusStack];
    [self.geniusStack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.geniusBtn.mas_top).offset(-12);
        make.centerX.equalTo(self.view);
    }];
    
    UIButton *obutton = [UIButton new];
    obutton.titleLabel.font = [UIFont systemFontOfSize:14];
    [obutton setImage:[UIImage imageNamed:@"geniuscheck0"] forState:UIControlStateNormal];
    [obutton setImage:[UIImage imageNamed:@"geniuscheck1"] forState:UIControlStateNormal];
    [obutton setTitle:@" I Have read and agree to the " forState:UIControlStateNormal];
    obutton.selected = YES;
    [obutton setTitleColor:HEXCOLOR(0x323436) forState:UIControlStateNormal];
    [obutton addTarget:self action:@selector(agreeOptBtnGtap) forControlEvents:UIControlEventTouchUpInside];
    [self.geniusStack addArrangedSubview:obutton];
    self.obutton = obutton;
    
    UIButton *agreeBtn = [UIButton new];
    agreeBtn.titleLabel.font = [UIFont systemFontOfSize:14];
    [agreeBtn setTitleColor:HEXCOLOR(0x29A605) forState:UIControlStateNormal];
    [self.geniusStack addArrangedSubview:agreeBtn];
    [agreeBtn addTarget:self action:@selector(agreeBtnGtap) forControlEvents:UIControlEventTouchUpInside];
    self.agreeBtn = agreeBtn;
    
}

- (void)layoutConstraints {
   
    self.geniusBtn = [ViewHelper initBtnColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:16] bgColor:HEXCOLOR(0xFFCF4A) sview:self.view];    
    [self.geniusBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-BottomSafeHeight - 5);
        make.left.right.equalTo(self.contentView).inset(15);
        make.height.mas_equalTo(44);
    }];
    [self.geniusBtn addTarget:self action:@selector(applyBeforeClick) forControlEvents:UIControlEventTouchUpInside];

    [self geniusAgree];

}

- (BaseTableView *)shopTableView {
    if (!_shopTableView) {
        _shopTableView = [[BaseTableView alloc] init];
        _shopTableView.tableViewCellClass = [GeniusDetailTableViewCell class];
        _shopTableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _shopTableView.clearSeperatorInset = YES;
        _shopTableView.fixHeight = 65;
        _shopTableView.showsVerticalScrollIndicator = NO;
        _shopTableView.backgroundColor = [UIColor clearColor];
//        _shopTableView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
        WS(weakSelf);
        // 可以理解为cell的复用池
        _shopTableView.cellConfigureBlock = ^(UITableViewCell *cell, id item, NSIndexPath *indexPath) {
//            ((GeniusDetailTableViewCell *)cell).delegate = weakSelf;
             
        };
        // 点击cell跳转  （didSelectRowAtIndexPath）
        _shopTableView.cellSelectBlock = ^ (UITableView *tableView, NSIndexPath *indexPath) {
            [weakSelf nextApply:weakSelf.shopTableView.dataArray[indexPath.row] last:NO];
        };
        
    }
    return _shopTableView;
}

- (void)applyBeforeClick {
  
    if (self.viewModel.hModel.drew.vice.length > 0) {
        [self nextApply:self.shopTableView.dataArray.lastObject last:YES];
        return;
    }
    

    if (self.geniusStack.isHidden == NO && self.obutton.selected == NO) {
//        [MBProgressHUD showMsgHUD:@"Accept the Privacy Policy to continue" duration:1.5];
        return;
    }
    

    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    [dicts setValue:self.viewModel.hModel.judi.backlash forKey:@"way"];
    [dicts setValue:self.viewModel.hModel.judi.shortx forKey:@"short"];
    [dicts setValue:self.viewModel.hModel.judi.offer forKey:@"offer"];
    [dicts setValue:self.viewModel.hModel.judi.must forKey:@"must"];
    
    [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"9" arthur:self.viewModel.hModel.judi.backlash];

    
    WS(weakSelf);
    [self.viewModel highDetailPeraDataWithPrams:dicts complete:^(NSString * url) {
        
        if (url.length > 0) {
            [AppCommon popViewControllerAnimated:NO];
            
            GeniusWebController *web = [GeniusWebController new];
            web.targetURL = url;
            [AppCommon pushViewController:web animated:YES];
            
        }
        
    }] ;
    
}

- (void)agreeOptBtnGtap {
    self.obutton.selected = !self.obutton.selected;
}

- (void)agreeBtnGtap {
    GeniusWebController *web = [GeniusWebController new];
    web.targetURL = self.viewModel.hModel.things.brown;
    [AppCommon pushViewController:web animated:YES];
}

- (GeniusDetailBillHeader *)billHeader {
    if (!_billHeader) {
        _billHeader = [[GeniusDetailBillHeader alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH, 222 * SCREEN_WIDTH/375. + 50)];
    }
    return _billHeader;
}

- (void)nextApply:(HighMakesModel *)make last:(BOOL)last {
    
    
    [self.viewModel.hModel.makes enumerateObjectsUsingBlock:^(HighMakesModel * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
       
        BOOL current = [make.vice isEqualToString:obj.vice] && make.jen;
        
        BOOL next = [obj.vice isEqualToString:self.viewModel.hModel.drew.vice];
        
        if (current || next) {
            
            if ([obj.vice isEqualToString:@"againa"]) {
                GeniusIdenViewController *vc = [[GeniusIdenViewController alloc] init];
                vc.jackie = self.jackie;
                vc.applyModel = obj;
                [AppCommon pushViewController:vc animated:YES];
                
            } else if ([obj.vice isEqualToString:@"againb"]) {
                GeniusApplyController *vc = [GeniusApplyController new];
                vc.jackie = self.jackie;
                vc.applyModel = obj;
                [AppCommon pushViewController:vc animated:YES];
            } else if ([obj.vice isEqualToString:@"againc"]) {
                GeniusApplyController *vc = [GeniusApplyController new];
                vc.jackie = self.jackie;
                vc.applyModel = obj;
                [AppCommon pushViewController:vc animated:YES];
            } else if ([obj.vice isEqualToString:@"againd"]) {
                GeniusContactController *vc = [GeniusContactController new];
                vc.jackie = self.jackie;
                vc.applyModel = obj;
                [AppCommon pushViewController:vc animated:YES];
                
            } else if ([obj.vice isEqualToString:@"againe"]) {
                
                GeniusWebController *web = [GeniusWebController new];
                web.targetURL = obj.canadasecond;
                [AppCommon pushViewController:web animated:YES];

            }

            *stop = YES;
            return;
        }
        
    }];
    
    
}

@end
