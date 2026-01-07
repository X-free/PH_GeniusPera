//
//  GeniusIdenViewController.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusIdenViewController.h"
#import "GeniusAppyTopMsgView.h"
#import "GeniusIdnetiView.h"
#import <GeniusPera-Swift.h>
#import "GeniusIdnetiTypesController.h"
#import "GeniusIdenViewController+ImagePicker.h"


@interface GeniusIdenViewController ()

@property (nonatomic, strong) UIStackView *geniustack;

@property (nonatomic, strong) GeniusAppyTopMsgView *topMsgView;

@property (nonatomic, strong) GeniusIdnetiView *front;

@property (nonatomic, strong) GeniusIdnetiView *face;


@end

@implementation GeniusIdenViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self layoutNavigationBar];
    
    self.titleLabel.text = self.applyModel.comparative;

    self.viewModel = [HighIdenViewModel new];
    
    UIScrollView *scroll = [UIScrollView new];
    scroll.showsVerticalScrollIndicator = NO;
    scroll.clipsToBounds = YES;
    scroll.layer.cornerRadius = 10;
    scroll.backgroundColor = UIColor.whiteColor;
    [self.view addSubview:scroll];
    [scroll mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view).insets(UIEdgeInsetsMake(StatusBarHeight + 50, 16, BottomSafeHeight + 88, 16));
    }];
    
    [scroll addSubview:self.geniustack];
    [self.geniustack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(scroll).insets(UIEdgeInsetsMake(24, 16, 27, 16));
        make.width.mas_equalTo(SCREEN_WIDTH - 64);
    }];
    
    self.geniusBtn = [ViewHelper initBtnColor:HEXCOLOR(0x000000) font:[UIFont boldSystemFontOfSize:16] bgColor:HEXCOLOR(0xFFCF4A) sview:self.view];
    [self.geniusBtn setTitle:@"Next" forState:UIControlStateNormal];
    [self.geniusBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.mas_equalTo(-BottomSafeHeight - 12);
        make.left.right.equalTo(self.contentView).inset(15);
        make.height.mas_equalTo(44);
    }];
    [self.geniusBtn addTarget:self action:@selector(applyBeforeClick) forControlEvents:UIControlEventTouchUpInside];
    
    self.topMsgView = [GeniusAppyTopMsgView new];
    self.topMsgView.geniusLabel.text = @"To use this product better, please complete your identity authentication";
    [self.geniustack addArrangedSubview:self.topMsgView];
    
    
    self.front = [[NSBundle mainBundle] loadNibNamed:@"GeniusIdnetiView" owner:nil options:nil].firstObject;
    [self.geniustack addArrangedSubview:self.front];
    
    self.face = [[NSBundle mainBundle] loadNibNamed:@"GeniusIdnetiView" owner:nil options:nil].firstObject;
    self.face.geniusIcon.image = [UIImage imageNamed:@"facephoto"];
    [self.geniustack addArrangedSubview:self.face];
    
    WS(weakSelf);
    [self.front handleClick:^(UIView *view) {
        [weakSelf applyBefore];
    }];
    
    [self.face handleClick:^(UIView *view) {
        [weakSelf applyBefore];
    }];
    
    [self addApplybgView];
}

- (void)loadData {
    WS(weakSelf);
    [self.viewModel highDetailDataWithJackie:self.jackie complete:^(BOOL success) {
            
        if (!success) {
            return;
        }
        
        [weakSelf.front.geniusIcon sd_setImageWithURL:[NSURL URLWithString:weakSelf.viewModel.hModel.edmontonjournal.canadasecond] placeholderImage:[UIImage imageNamed:@"frontphoto"]];
        weakSelf.front.geniusLabel.text = weakSelf.viewModel.hModel.id_front_msg;
        
        [weakSelf.face.geniusIcon sd_setImageWithURL:[NSURL URLWithString:weakSelf.viewModel.hModel.encourage.canadasecond] placeholderImage:[UIImage imageNamed:@"facephoto"]];
        weakSelf.face.geniusLabel.text = weakSelf.viewModel.hModel.face_msg;

    }];
    
}
- (void)applyBeforeClick {
    
    if (self.viewModel.hModel.edmontonjournal.jen && self.viewModel.hModel.encourage.jen) {
        [self.navigationController popViewControllerAnimated:YES];
        return;
    }
    [self applyBefore];
}


- (void)applyBefore {
    WS(weakSelf);
    NSInteger type = self.viewModel.hModel.edmontonjournal.jen ? 10 : 11;
    
    if (self.viewModel.hModel.edmontonjournal.jen && self.viewModel.hModel.encourage.jen) {
        return;
    }
    
    [GeniusTrackingTool share].vs = [NSDate date].timeIntervalSince1970;
    GeniusApplyGuideView *view = [GeniusApplyGuideView new];
    view.type = type;
    [view setFinishCallback:^(NSDictionary<NSString *,id> * _Nonnull dic) {
        if (type == 10) {
            [weakSelf openCameLibrayBefore];
            return;
        }
        
        GeniusIdnetiTypesController *types = [GeniusIdnetiTypesController new];
        types.response = weakSelf.viewModel.hModel;
        types.identiBlock = ^(NSString * _Nonnull type) {
            weakSelf.pronged = type;
            [GeniusTrackingTool share].vs = [NSDate date].timeIntervalSince1970;
            [weakSelf openCameLibrayBefore];
        };
        [AppCommon pushViewController:types animated:YES];
    }];
    [self presentViewController:view animated:YES completion:nil];
}

- (void)openCameLibrayBefore {
    
    NSInteger type = self.viewModel.hModel.edmontonjournal.jen ? 10 : 11;

    if (type == 10) {
        [self showPhotoActionSheetSourceType:UIImagePickerControllerSourceTypeCamera didSelectedImages:^(UIImage * _Nonnull image, NSArray<NSDictionary *> * _Nonnull dd, NSString * _Nonnull ss) {
            
        }];
        return;
    }
    
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"Select" message:@"" preferredStyle:UIAlertControllerStyleActionSheet];
    
    UIAlertAction *action1 = [UIAlertAction actionWithTitle:NSLocalizedString(@"Camera", nil) style:(UIAlertActionStyleDefault) handler:^(UIAlertAction *action) {
        [self showPhotoActionSheetSourceType:UIImagePickerControllerSourceTypeCamera didSelectedImages:^(UIImage * _Nonnull image, NSArray<NSDictionary *> * _Nonnull dd, NSString * _Nonnull ss) {
            
        }];
    }];
    
    UIAlertAction *action2 = [UIAlertAction actionWithTitle:NSLocalizedString(@"Library", nil) style:(UIAlertActionStyleDefault) handler:^(UIAlertAction *action) {
        [self showPhotoActionSheetSourceType:UIImagePickerControllerSourceTypePhotoLibrary didSelectedImages:^(UIImage * _Nonnull image, NSArray<NSDictionary *> * _Nonnull dd, NSString * _Nonnull ss) {
            
        }];
    }];
    
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:NSLocalizedString(@"Cancel", nil) style:(UIAlertActionStyleCancel) handler:^(UIAlertAction *action) {
    }];
    [alertController addAction:action1];
    [alertController addAction:action2];
    [alertController addAction:cancelAction];
    [self presentViewController:alertController animated:YES completion:nil];
    
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 32;
        _geniustack.alignment = UIStackViewAlignmentFill;
        _geniustack.axis = UILayoutConstraintAxisVertical;
        _geniustack.distribution = UIStackViewDistributionFill;
    }
    return _geniustack;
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
