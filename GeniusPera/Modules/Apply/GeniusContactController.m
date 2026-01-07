//
//  GeniusContactController.m
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

#import "GeniusContactController.h"
#import "GeniusCommonInput.h"
#import <GeniusPera-Swift.h>


@interface GeniusContactController ()
@property (nonatomic, strong) UIStackView *geniustack;
@property (nonatomic, strong) HighApperaList *currentModel;
@end

@implementation GeniusContactController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.viewModel = [HighApperaViewModel new];
    
    UIScrollView *scroll = [UIScrollView new];
    scroll.showsVerticalScrollIndicator = NO;
    scroll.clipsToBounds = YES;
    scroll.layer.cornerRadius = 10;
    scroll.backgroundColor = UIColor.clearColor;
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

    [self layoutNavigationBar];
    self.titleLabel.text = self.applyModel.comparative;

}

- (void)loadData {
    WS(weakSelf);
    
    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    [dicts setValue:self.jackie forKey:@"jackie"];
    
    if (self.viewModel.hModel.speaks.count > 0) {
        return;
    }
    
    [self.viewModel highPeraDataWithPath:@"banner/registered" params:dicts complete:^(BOOL s) {
        [weakSelf geniusSubView];

    }];
    
//
//
//    [self.geniusReqest autoGeniusPath:@"banner/registered" params:@{@"jackie": self.jackie} success:^{
//        [weakSelf geniusSubView];
//    } failure:^{
//        
//    }] ;
    
}

- (void)geniusSubView {
    
    for (HighApperaList *model in self.viewModel.hModel.speaks) {
        
        UIView *signal = [UIView new];
        signal.layer.cornerRadius = 10;
        signal.backgroundColor = UIColor.whiteColor;
        [self.geniustack addArrangedSubview:signal];
        
        UILabel *geniusLabel = [ViewHelper initTextColor:HEXCOLOR(0x62666A) font:[UIFont systemFontOfSize:14]];
        geniusLabel.text = model.comparative;
        [signal addSubview:geniusLabel];
        [geniusLabel mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(20);
            make.left.mas_equalTo(16);
        }];
        
        UILabel *geniusLabel1 = [ViewHelper initTextColor:HEXCOLOR(0x62666A) font:[UIFont systemFontOfSize:14]];
        geniusLabel1.text = model.cowboy;
        [signal addSubview:geniusLabel1];
        [geniusLabel1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(geniusLabel.mas_bottom).offset(16);
            make.left.mas_equalTo(16);
        }];
        
        GeniusCommonInput *view = [[NSBundle mainBundle] loadNibNamed:@"GeniusCommonInput" owner:nil options:nil].firstObject;
        [signal addSubview:view];
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(geniusLabel1.mas_bottom).offset(8);
            make.left.equalTo(geniusLabel);
            make.right.mas_equalTo(-16);
        }];
        view.geniusField.placeholder = model.enough;
        view.geniusField.text = model.butterfield;
       
//        RACChannelTo(view.geniusField, text) = RACChannelTo(model, butterfield);

        if (![model.option isEqualToString:@"flowmenotb"]) {
            view.geniusRow.hidden = NO;
            view.geniusControl.hidden = NO;
            __weak typeof(view)weakView = view;
            view.block = ^(UITextField * _Nonnull filed) {
                GeniusEnumPickerView *picker = [GeniusEnumPickerView new];
                picker.list = model.intellectuals;
                picker.edited = model.edited;
                picker.finishCallback = ^(NSDictionary<NSString *,id> * _Nonnull data) {
                    model.butterfield = [data valueForKey:@"calgaryherald"];
                    model.thousands = [data valueForKey:@"edited"];
                    weakView.geniusField.text = [data valueForKey:@"calgaryherald"];
                };
                [self presentViewController:picker animated:YES completion:nil];
            };
        }
        
        UILabel *geniusLabel2 = [ViewHelper initTextColor:HEXCOLOR(0x62666A) font:[UIFont systemFontOfSize:14]];
        geniusLabel2.text = model.steam;
        [signal addSubview:geniusLabel2];
        [geniusLabel2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(view.mas_bottom).offset(16);
            make.left.mas_equalTo(16);
        }];
        GeniusCommonInput *contact = [[NSBundle mainBundle] loadNibNamed:@"GeniusCommonInput" owner:nil options:nil].firstObject;
        contact.geniusRow.image = [UIImage imageNamed:@"emergy"];
        [signal addSubview:contact];
        [contact mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(geniusLabel2.mas_bottom).offset(8);
            make.left.equalTo(geniusLabel);
            make.bottom.mas_equalTo(-20);
            make.right.equalTo(view);
        }];
        contact.geniusField.placeholder = model.separatist;
        contact.geniusField.text = model.relation;
//        RACChannelTo(contact.geniusField, text) = RACChannelTo(model, relation);

        if (![model.option isEqualToString:@"flowmenotb"]) {
            contact.geniusRow.hidden = NO;
            contact.geniusControl.hidden = NO;
            __weak typeof(view)weakView = contact;
            contact.block = ^(UITextField * _Nonnull filed) {
                self.currentModel = model;
                [GeniusContactAuthTool.share geniusContactAuthWithComplet:^(BOOL grant) {
                                    
                    if (grant) {
                        CNContactPickerViewController *contact = [[CNContactPickerViewController alloc]init];
                        contact.delegate = self;
                        [self presentViewController:contact animated:YES completion:nil];
                    }
                    
                }];
                
            };
        }
    }
    
}

- (void)applyBeforeClick {
    
    [self.view endEditing:YES];
    
    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    [dicts setValue:self.jackie forKey:@"jackie"];
    
    NSMutableArray *arr = [NSMutableArray array];
    for (HighApperaList *model in self.viewModel.hModel.speaks) {
        NSMutableDictionary *item = [NSMutableDictionary dictionary];
        [item setValue:model.calgaryherald forKey:@"calgaryherald"];
        [item setValue:model.thousands forKey:@"thousands"];
        [item setValue:model.draws forKey:@"draws"];
        [arr addObject:item];
    }
    
    NSError *error;

    NSData *jsonData = [NSJSONSerialization dataWithJSONObject:arr options:0 error:&error];
          
          if (!jsonData) {

          } else {
              // 将NSData转换为字符串
              NSString *jsonString = [[NSString alloc] initWithData:jsonData encoding:NSUTF8StringEncoding];

              [dicts setValue:jsonString forKey:@"statementmobile"];

          }
    
        
    WS(weakSelf);
    
    [self.viewModel highPeraDataWithPath:@"banner/privacy" params:dicts complete:^(BOOL  success) {
        
        if (!success) {
            return;
        }
        
        [weakSelf geniusSubView];
        [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"7" arthur:@""];
        [weakSelf.navigationController popViewControllerAnimated:YES];
        
    }];
    
    
}

- (void)contactPicker:(CNContactPickerViewController *)picker didSelectContact:(CNContact *)contact {

    NSString * givenName = contact.givenName;
    NSString * familyName = contact.familyName;
    NSString *nameString = [NSString stringWithFormat:@"%@ %@",givenName,familyName];

    self.currentModel.relation = [NSString stringWithFormat:@"%@|%@", nameString, [self phoneNumbers:contact]];
    
    self.currentModel.calgaryherald = nameString;
    self.currentModel.draws = [self phoneNumbers:contact];
    
    [picker dismissViewControllerAnimated:YES completion:nil];
}

- (UIStackView *)geniustack {
    if (!_geniustack) {
        _geniustack = [UIStackView new];
        _geniustack.spacing = 16;
        _geniustack.alignment = UIStackViewAlignmentFill;
        _geniustack.axis = UILayoutConstraintAxisVertical;
        _geniustack.distribution = UIStackViewDistributionFill;
    }
    return _geniustack;
}

- (NSString *)phoneNumbers:(CNContact *)contact {
    NSMutableArray *phoneArray = [NSMutableArray array];
    NSArray * tmpArr = contact.phoneNumbers;
    for (CNLabeledValue * labelValue in tmpArr) {
        CNPhoneNumber * number = labelValue.value;
        [phoneArray addObject:number.stringValue];
    }
    if (phoneArray.count != 0) {
        NSString *firstPhone = [phoneArray firstObject];
        if ([firstPhone rangeOfString:@"-"].location != NSNotFound) {
            firstPhone  = [firstPhone stringByReplacingOccurrencesOfString:@"-" withString:@""];
        }
        
        return firstPhone;
    }
    return @"";
}

@end
