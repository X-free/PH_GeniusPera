//
//  HighZipImage.m
//  GeniusPera
//
//  Created by Flyer Free on 2025/7/8.
//

#import "HighZipImage.h"

@implementation HighZipImage


+ (NSData *)zipOriginImage:(UIImage *)image {
  
  NSInteger maxLength = 300 * 1024;
  
  CGFloat compression = 1;
  NSData *data = UIImageJPEGRepresentation(image, compression);
  if (data.length < maxLength) return data;
  CGFloat max = 1;
  CGFloat min = 0;
  for (int i = 0; i < 6; ++i) {
    compression = (max + min) / 2;
    data = UIImageJPEGRepresentation(image, compression);
    if (data.length < maxLength * 0.9) {
      min = compression;
    } else if (data.length > maxLength) {
      max = compression;
    } else {
      break;
    }
  }
  
  return [self zipImage:data];
  
}
//压缩图片至1M以下
+ (NSData *)zipImage:(NSData *)data {
  NSInteger maxLength = 300 * 1024;
  
  CGFloat compression = 1;


  UIImage *resultImage = [UIImage imageWithData:data];
  if (data.length < maxLength) return data;
  // Compress by size
  NSUInteger lastDataLength = 0;
  while (data.length > maxLength && data.length != lastDataLength) {
    lastDataLength = data.length;
    CGFloat ratio = (CGFloat)maxLength / data.length;
    CGSize size = CGSizeMake((NSUInteger)(resultImage.size.width * sqrtf(ratio)), (NSUInteger)(resultImage.size.height * sqrtf(ratio))); // Use NSUInteger to prevent white blank
    UIGraphicsBeginImageContext(size);
    [resultImage drawInRect:CGRectMake(0, 0, size.width, size.height)];
    resultImage = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();
    data = UIImageJPEGRepresentation(resultImage, compression);
  }
  
  return data;
}


@end
