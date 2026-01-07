//
//  GeniusIdenViewController+ImagePicker.m
//  GeniusPera
//
//  Created by lian on 2025/4/28.
//

#import "GeniusIdenViewController+ImagePicker.h"
#import <GeniusPera-Swift.h>
#import "HighZipImage.h"

@implementation GeniusIdenViewController (ImagePicker)

- (void)showPhotoActionSheetSourceType:(UIImagePickerControllerSourceType)sourceType
                            didSelectedImages:(DQImageInfoBlock)imageInfo {
    
    self.infoBlock = imageInfo;
    
    if (sourceType == UIImagePickerControllerSourceTypeCamera) {//相机
        
        [AVCaptureDevice requestAccessForMediaType:AVMediaTypeVideo completionHandler:^(BOOL granted) {
            if (granted) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.alcohol = @"1";
                    [self openCarme:UIImagePickerControllerSourceTypeCamera];
                });
                return;
            };
            dispatch_async(dispatch_get_main_queue(), ^{
                [self openCarmeSetting];
            });
        }];
        
    } else {
        [PHPhotoLibrary requestAuthorization:^(PHAuthorizationStatus status) {
            dispatch_async(dispatch_get_main_queue(), ^{
                if (status == PHAuthorizationStatusDenied) {
                    [self openCarmeSetting];
                } else {
                    self.alcohol = @"2";
                    [self openCarme:UIImagePickerControllerSourceTypePhotoLibrary];
                }
            });
        }];
    }
}



- (void)openCarme:(UIImagePickerControllerSourceType)source {
    UIImagePickerController * imagePicker = [[UIImagePickerController alloc] init];
    imagePicker.editing = NO;
    imagePicker.delegate = self;
    imagePicker.allowsEditing = NO;
    
    AVAuthorizationStatus authStatus = [AVCaptureDevice authorizationStatusForMediaType:AVMediaTypeVideo];
    if (authStatus == AVAuthorizationStatusDenied && source == UIImagePickerControllerSourceTypeCamera) {
        [self openCarmeSetting];
        return;
    }
    imagePicker.sourceType = source;
    
    NSInteger type = self.viewModel.hModel.edmontonjournal.jen ? 10 : 11;

    if (type == 10) {
        imagePicker.cameraDevice = UIImagePickerControllerCameraDeviceFront;
    }
    imagePicker.modalPresentationStyle = UIModalPresentationFullScreen;
    //    imagePicker.mediaTypes = @[(NSString *)kUTTypeImage];
    if (source == UIImagePickerControllerSourceTypeCamera) {
        imagePicker.cameraCaptureMode = UIImagePickerControllerCameraCaptureModePhoto;
    }
    //跳转到UIImagePickerController控制器弹出相机
    [self presentViewController:imagePicker animated:YES completion:nil];
}

- (void)imagePickerController:(UIImagePickerController *)picker didFinishPickingMediaWithInfo:(NSDictionary<UIImagePickerControllerInfoKey,id> *)info {
    UIImage *image = [info objectForKey:UIImagePickerControllerOriginalImage];
    WS(weakSelf);
    [picker dismissViewControllerAnimated:YES completion:^{
        [weakSelf uploadIdentify:image];
    }];
    
}

- (void)uploadIdentify:(UIImage *)image {
    NSMutableDictionary *dicts = [NSMutableDictionary dictionary];
    [dicts setValue:self.alcohol forKey:@"alcohol"];
    
    if (self.viewModel.hModel.edmontonjournal.jen) {
        [dicts setValue:@"10" forKey:@"edited"];

    } else {
        [dicts setValue:@"11" forKey:@"edited"];
        [dicts setValue:self.pronged forKey:@"pronged"];
    }
    
    WS(weakSelf);
    
    [self.viewModel highUploadPeraDataWithImageData:[HighZipImage zipOriginImage:image] prams:dicts complete:^(BOOL success) {
            
        if (!success) {
            
            return;
        }
        
        NSInteger type = self.viewModel.hModel.edmontonjournal.jen ? 10 : 11;

        if (type == 10) {
            [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"4" arthur:@""];
            [weakSelf loadData];
            return;
        }
        GeniusIdentiFixView *view = [GeniusIdentiFixView new];
        view.uploadModel = weakSelf.viewModel.iModel;
        view.jackie = self.jackie;
        view.pronged = self.pronged;
        [view setFinishCallback:^(NSDictionary<NSString *,id> * _Nonnull dic) {
            [[GeniusTrackingTool share] geniusTrakcEventWithChch:@"3" arthur:@""];
            [weakSelf loadData];
        }];
        [weakSelf presentViewController:view animated:YES completion:nil];
        
    }];
    
}

- (void)imagePickerControllerDidCancel:(UIImagePickerController *)picker {
    [picker dismissViewControllerAnimated:YES completion:^{
        
    }];
}

- (void)openCarmeSetting{
    UIAlertController *alertController = [UIAlertController alertControllerWithTitle:NSLocalizedString(@"Access restricted", nil) message:NSLocalizedString(@"Click 'Settings' to allow access", nil) preferredStyle:(UIAlertControllerStyleAlert)];
    UIAlertAction *okAction = [UIAlertAction actionWithTitle:NSLocalizedString(@"Settings", nil) style:(UIAlertActionStyleDefault) handler:^(UIAlertAction *action) {
        [[UIApplication sharedApplication] openURL:[NSURL URLWithString:UIApplicationOpenSettingsURLString] options:@{} completionHandler:nil];
    }];
    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:NSLocalizedString(@"Cancel", nil) style:(UIAlertActionStyleCancel) handler:^(UIAlertAction *action) {
    }];
    [alertController addAction:okAction];
    [alertController addAction:cancelAction];
    [self presentViewController:alertController animated:YES completion:nil];
}


@end
