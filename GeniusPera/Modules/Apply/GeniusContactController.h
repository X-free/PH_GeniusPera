//
//  GeniusContactController.h
//  GeniusPera
//
//  Created by lian on 2025/4/29.
//

#import "BaseViewController.h"
#import <Contacts/Contacts.h>
#import <ContactsUI/ContactsUI.h>
#import <GeniusPera-Swift.h>

NS_ASSUME_NONNULL_BEGIN

@interface GeniusContactController : BaseViewController<CNContactPickerDelegate>

@property (nonatomic, copy) NSString *jackie;

@property (nonatomic, strong) HighApperaViewModel *viewModel;

@property (nonatomic, strong) HighMakesModel *applyModel;

@end

NS_ASSUME_NONNULL_END
