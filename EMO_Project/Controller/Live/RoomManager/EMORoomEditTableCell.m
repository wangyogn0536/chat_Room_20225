//
//  EMORoomEditTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMORoomEditTableCell.h"

#import "IQKeyboardManager.h"

@interface EMORoomEditTableCell ()<UITextViewDelegate>

@property (weak, nonatomic) IBOutlet UIButton *chooseBtn;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;

@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UITextView *textView;


@end

@implementation EMORoomEditTableCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    self.backgroundColor = KClearColor;
    self.contentView.backgroundColor = KClearColor;
    
    _textView.placeholder = @"请输入房间名称";
    _textView.placeholderColor = RGBS(0xffffff, 0.5);
    _textView.delegate = self;
    
    [_chooseBtn cornerRadius:EMOCornerRadiusBottom radius:6];

    
}

// 选择图片
- (IBAction)buttonAction:(UIButton *)sender {
    
    TZImagePickerController *vc = [[TZImagePickerController alloc]init];
    vc.maxImagesCount = 1;
    vc.alwaysEnableDoneBtn = NO;
    vc.allowPickingVideo = NO;
    vc.allowPickingGif = YES;
    vc.showSelectBtn = NO;
    vc.allowCrop = YES;
    vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
    vc.scaleAspectFillCrop = YES;
    vc.modalPresentationStyle = UIModalPresentationFullScreen;
    vc.allowTakePicture = YES;
    vc.allowCameraLocation = NO;
    [EMOCommenMethods.currentVC presentViewController:vc animated:YES completion:^{
        [[IQKeyboardManager sharedManager] setEnable:YES];
    }];
    
    WeakSelf
    [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

        UIImage *image = photos[0];
        [weakSelf uploadImage:image];
        
    }];

}

- (void)uploadImage:(UIImage *)image{
    
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"image"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            self.cover_url = response.data[@"file"];
            
            [self.imgView emo_AFImage:self.cover_url placehoderImage:EMO_Defult_Place];
        }
        
    }];
    
}


- (BOOL)textViewShouldBeginEditing:(UITextView *)textView
{
    [[IQKeyboardManager sharedManager] setEnable:YES];
    return YES;
}
- (void)textViewDidChange:(UITextView *)textView{

    int num = 20;
    
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage];
    if ([lang isEqualToString:@"zh-Hans"]) {
        UITextRange *selectedRange = [textView markedTextRange];
        UITextPosition *position = [textView positionFromPosition:selectedRange.start offset:0];
        if (!position) {
            if(textView.text.length > num) {
                textView.text = [textView.text substringToIndex:num];
                HUD(FORMAT(@"文字不得超过%d个字",num));
            }
        }else{
            return;
        }
    }else{
        if (textView.text.length > num) {
            textView.text= [textView.text substringToIndex:num];
            HUD(FORMAT(@"文字不得超过%d个字",num));
        }
    }
    
    _numLab.text = FORMAT(@"%zd/20",textView.text.length);
    
    _roomName = textView.text;
}

- (void)setRoomDetailModel:(EMORoomModel *)roomDetailModel{
    
    _roomDetailModel = roomDetailModel;
    
    [_imgView emo_AFImage:roomDetailModel.cover_url placehoderImage:EMO_Defult_Place];
    _textView.text = roomDetailModel.room_name;
    
    _cover_url = roomDetailModel.cover_url;
    _roomName  = roomDetailModel.room_name;
    
    _numLab.text = FORMAT(@"%zd/20",_textView.text.length);

}


@end
