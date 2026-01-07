//
//  GeniusIdenViewController+ImagePicker.h
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusIdenViewController.h"
#import <Photos/PHPhotoLibrary.h>
#import <AVFoundation/AVFoundation.h>

NS_ASSUME_NONNULL_BEGIN



@interface GeniusIdenViewController (ImagePicker)<UIImagePickerControllerDelegate, UINavigationControllerDelegate>



- (void)showPhotoActionSheetSourceType:(UIImagePickerControllerSourceType)sourceType
                            didSelectedImages:(DQImageInfoBlock)imageInfo;

@end

NS_ASSUME_NONNULL_END
