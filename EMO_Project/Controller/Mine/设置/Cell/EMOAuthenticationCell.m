//
//  EMOAuthenticationCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOAuthenticationCell.h"

@interface EMOAuthenticationCell ()<TZImagePickerControllerDelegate>

@property (weak, nonatomic) IBOutlet UITextField *nameTF;
@property (weak, nonatomic) IBOutlet UITextField *cardTF;
@property (weak, nonatomic) IBOutlet UIButton *positiveBtn;
@property (weak, nonatomic) IBOutlet UIButton *reverseBtn;

/** 正面  */
@property (nonatomic, copy) NSString   * positiveStr;
/** 反面  */
@property (nonatomic, copy) NSString   * reverseStr;

/** 是否是正面  */
@property (nonatomic, assign) BOOL    isJust;

@end

@implementation EMOAuthenticationCell

- (void)awakeFromNib {
    [super awakeFromNib];

    self.nameTF.attributedPlaceholder = [NSString attributed:@"请输入你的真实姓名" color:FCOLOR(@"#929292") font:PFSCMedium(14)];
    self.cardTF.attributedPlaceholder = [NSString attributed:@"请输入你的真实身份证号" color:FCOLOR(@"#929292") font:PFSCMedium(14)];

    self.positiveBtn.imageView.contentMode=UIViewContentModeScaleAspectFill;
    self.reverseBtn.imageView.contentMode=UIViewContentModeScaleAspectFit;
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag == 1) {
        
        [EMOAPPTool toWebController:@"用户协议" url:EMO_Agreement navi:YES];
        
    }else if (sender.tag == 2){
        
        [EMOAPPTool toWebController:@"隐私协议" url:EMO_Privacy navi:YES];
        
    }else if (sender.tag == 3){
        [self submitUserAuthentication];
        
    }else if (sender.tag == 4){
        _isJust = YES;
        [self choosePhotosAction];
        
    }else{
        _isJust = NO;
        [self choosePhotosAction];
        
    }
    
}

- (void)choosePhotosAction{
    
    TZImagePickerController *vc = [[TZImagePickerController alloc]initWithMaxImagesCount:1 columnNumber:4 delegate:self pushPhotoPickerVc:YES];
    vc.maxImagesCount = 1;
    vc.alwaysEnableDoneBtn = NO;
    vc.allowPickingVideo = NO;
    vc.allowPickingGif = YES;
    vc.showSelectBtn = NO;
    vc.allowCrop = YES;
    vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W*.7)/2, KSCREEN_W, KSCREEN_W*.7);
    vc.scaleAspectFillCrop = YES;
    vc.modalPresentationStyle = UIModalPresentationFullScreen;
    vc.allowTakePicture = YES;
    vc.allowCameraLocation = NO;
    [[EMOCommenMethods currentVC] presentViewController:vc animated:YES completion:nil];
    
    WeakSelf
    [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

        UIImage *image = photos[0];
               
        [weakSelf uploadImage:image];
        
        
    }];
}

- (void)uploadImage:(UIImage *)image{
    
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"id_card"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            if (weakSelf.isJust) {

                weakSelf.positiveStr = response.data[@"file"];
                [weakSelf.positiveBtn EMO_AFButton:weakSelf.positiveStr placehoderImage:@" "];
                
            }else{
                
                weakSelf.reverseStr = response.data[@"file"];
                [weakSelf.reverseBtn EMO_AFButton:self.reverseStr placehoderImage:@" "];
                
            }
        }
    }];
    
}

- (void)submitUserAuthentication{
    
    if (_nameTF.text.length == 0) {
        HUD(@"请输入你的真实姓名");
        return;
    }else if (_cardTF.text.length == 0){
        HUD(@"请输入你的真实身份证号");
        return;
    }else if (!_positiveStr){
        HUD(@"请上传你的身份证正面图像");
        return;
    }else if (!_reverseStr){
        HUD(@"请上传你的身份证反面图像");
        return;
    }
    
    NSDictionary *dict = @{
        @"real_name":_nameTF.text,
        @"id_card":_cardTF.text,
        @"idcard_just":_positiveStr,
        @"idcard_back":_reverseStr
    };
    
    [EMONetWork emo_post:api_user_real_auth param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            HUD(@"操作成功");

            [[EMOCommenMethods currentVC].navigationController popViewControllerAnimated:YES];
        }
    }];
    
    
}

@end
