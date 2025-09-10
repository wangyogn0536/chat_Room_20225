//
//  EMOSingleChatVC+EMOChat.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOSingleChatVC+EMOChat.h"
#import "EMOSingleChatVC+EMOTool.h"

#import "EMORecordButton.h"
#import "EMOChatToolView.h"
#import "EMOChatTransferView.h"

#import "EMOMediaManager.h"

#import "EMOChatTalkView.h"

@implementation EMOSingleChatVC (EMOChat)


- (IBAction)bottomAction:(UIButton *)sender {
    
    
    if (sender.tag == 100) {
        
        if (sender.selected) {
            [self.textView becomeFirstResponder];
            
            self.textView.inputView = nil;
            [self.textView reloadInputViews];
            
        }else{
            [self.textView resignFirstResponder];
        }
        
        self.textView.hidden = !sender.selected;
        self.recordBtn.hidden = sender.selected;
        
        sender.selected = !sender.selected;
        
        
    }else if (sender.tag == 200){
        
        if (sender.selected) {
            
            self.textView.inputView = nil;
            [self.textView reloadInputViews];
            [self.textView becomeFirstResponder];

        }else{
            
            EMOEmojiView *emojiView = [[EMOEmojiView alloc]initGif:YES];
            emojiView.frame = FRAME(0, 0, KSCREEN_W, 315 + kTabBottomHeight);
            emojiView.delegate = self;
            
            self.textView.inputView = emojiView;
            [self.textView reloadInputViews];
            [self.textView becomeFirstResponder];
        }
        sender.selected = !sender.selected;
        
    }else if (sender.tag == 300){
        
        [self.textView resignFirstResponder];

        EMOChatToolView *view = [[EMOChatToolView alloc]initWithFrame:self.isRoomCome?EMOCommenMethods.currentVC.view.bounds:RootVC.view.bounds];
        WS(weakSelf);
        view.buttonClickActionBlock = ^(NSString * _Nonnull title) {
            [weakSelf buttonClickAction:title];
        };
        if (self.isRoomCome) {
            [EMOCommenMethods.currentVC.view addSubview:view];
        }else
        {
            [RootVC.view addSubview:view];
        }
        [view startAnimation];
                
    }
}
#pragma mark 图片发送

- (void)buttonClickAction:(NSString *)title{
    
    WS(weakSelf);
    if ([title isEqualToString:@"照片"]) {
        
        TZImagePickerController *vc = [[TZImagePickerController alloc]init];
        vc.maxImagesCount = 1;
        vc.alwaysEnableDoneBtn = NO;
        vc.allowPickingVideo = NO;
        vc.allowPickingGif = YES;
        vc.showSelectBtn = NO;
        vc.allowCrop = NO;
        vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
        vc.scaleAspectFillCrop = YES;
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        vc.allowTakePicture = YES;
        vc.allowCameraLocation = NO;
        [self presentViewController:vc animated:YES completion:nil];
        
        [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

            if (photos.count > 0) {
                PHAsset * phAsset =assets.firstObject;
                PHContentEditingInputRequestOptions* option = PHContentEditingInputRequestOptions.new;
                    option.networkAccessAllowed = YES;

                [phAsset requestContentEditingInputWithOptions:option completionHandler:^(PHContentEditingInput * _Nullable contentEditingInput, NSDictionary * _Nonnull info) {
                    NSURL * url = contentEditingInput.fullSizeImageURL;
                    [weakSelf sendImageMessage:url.path];
                }];

            }
        }];
                
    }else if ([title isEqualToString:@"转账"]){
        
        if (USER.info.transfer_status!=1)
        {
            HUD(@"暂无转账权限，请联系管理员获取");
            return;
        }
        EMOChatTransferView *view = [EMOChatTransferView.alloc init];
        view.user_id = [[EMOAPPTool chatToUserID:self.user_id] integerValue];
        [view showInView:EMOCommenMethods.currentVC.view];
        view.transferClcikBlock = ^(NSInteger count, NSInteger user_id) {

            EMOTransferMessage * transMessage =[EMOTransferMessage messageWithContent:IntToString(count)];
            EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
            messageModel.toUserInfo=self.toUserInfo;
            EMOUserInfo * userM =[EMOUserInfo new];
            userM.nickname=USER.info.nickname;
            userM.avatar=USER.info.avatar;
            userM.user_id=USER.info.user_id;
            userM.sex=USER.info.sex;

            messageModel.fromUserInfo=userM;
            transMessage.extra=[messageModel mj_JSONString];
#pragma makr 转帐消息
            [EMOIMMSGProcess sendMessage:ConversationType_PRIVATE targetId:self.user_id content:transMessage pushContent:@"您收到一条转账消息" succ:^(long messageId) {
                [EMOHUDManager.shareInstance hide];

                RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
                weakSelf.lastMsg = tempMessage;
                [weakSelf uploadTagMessage];
                weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
                weakSelf.isSend=YES;

                [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];
            }];

        };
        
    }else if ([title isEqualToString:@"礼物"])
    {
        RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:self.user_id];

        EMOUserInfoModel *userModel = [EMOUserInfoModel new];
        userModel.avatar=userInfo.portraitUri;
        userModel.nickname=userInfo.name;
        userModel.user_id=[EMOAPPTool chatToUserID:self.user_id].integerValue;
        userModel.wheat=-1;
        [self.view addSubview:self.giftsView];
        self.giftsView.userModel = userModel;
        [self.giftsView startAnimation];

    }else if ([title isEqualToString:@"电话"])
    {
        if (self.orderModel)
        {
            if (self.orderModel.status==1)
            {
//                NSInteger time = [[NSDate ac_getCurrentTimeStringToMilliSecond] integerValue];
//                NSInteger value = self.orderModel.end_time.integerValue - time;
//                if (value > 0)
//                   {
//                       EMOChatTalkView *talkView = [[EMOChatTalkView alloc]initWithFrame:RootVC.view.bounds PlayAudio:YES orderModel:self.orderModel];
//                       [RootVC.view addSubview:talkView];
//                       [talkView startAnimation];
//                    }else
//                    {
//                        HUD(@"服务已超时，请重新下单后再来畅聊吧");
//                    }
                EMOChatTalkView *talkView = [[EMOChatTalkView alloc]initWithFrame:RootVC.view.bounds PlayAudio:YES orderModel:self.orderModel];
                [RootVC.view addSubview:talkView];
                [talkView startAnimation];

            }else if (self.orderModel.status==2)
            {
                HUD(@"服务已完成，请重新下单后再来畅聊吧");
            }else if (self.orderModel.status==3)
            {
                HUD(@"服务已取消，请重新下单后再来畅聊吧");
            }else
            {
                HUD(@"对方尚未接受此订单");
            }

        }else
        {
            HUD(@"您还未下单，请下单后再来畅聊吧");
        }
    
    }
}

-(void)sendImageMessage:(NSString *)sourceImg
{
    WS(weakSelf);

    //耗时操作异步执行，以免阻塞主线程
    dispatch_async(dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
        
            RCImageMessage *imgMessage=[RCImageMessage messageWithImageURI:sourceImg];

            EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
            messageModel.toUserInfo=weakSelf.toUserInfo;
            EMOUserInfo * userM =[EMOUserInfo new];
            userM.nickname=USER.info.nickname;
            userM.avatar=USER.info.avatar;
            userM.user_id=USER.info.user_id;
            userM.sex=USER.info.sex;

            messageModel.fromUserInfo=userM;
            imgMessage.extra=[messageModel mj_JSONString];
#pragma mark 图片发送
            [EMOIMMSGProcess sendMediaMessage:ConversationType_PRIVATE targetId:self.user_id content:imgMessage pushContent:@"您收到一条新消息" succ:^(long messageId) {
                RCMessage * tempMessage =[[RCCoreClient sharedCoreClient] getMessage:messageId];
                weakSelf.lastMsg = tempMessage;
                [weakSelf uploadTagMessage];
                weakSelf.lastMineMsgTimestamp=tempMessage.sentTime;
                weakSelf.isSend=YES;

                [weakSelf handlerChatMessage:tempMessage shouldRefresh:NO image:nil isNewMsg:YES];
            }];

            
//        }];
    });

}
- (void)uploadImage:(UIImage *)image success:(void (^)(NSString *imgUrl))successBlock{
    
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"image"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            NSString *imgString = response.data[@"file"];
            
            successBlock(imgString);
        }else{
            HUD(@"操作失败");
        }
    }];
}
- (CGSize)sizeWidth:(CGFloat)width height:(CGFloat)height{
    
    if (width < 1 && height < 1) {
        return SIZE(1, 1);
    }
    
    if (width > height) {
        if (width < (KSCREEN_W - 60)/2) {
            return SIZE(width, height);
        }
        
        CGFloat pWidth = (KSCREEN_W - 60)/2;
        CGFloat pHeight = height * pWidth / width;
        
        return SIZE(pWidth, pHeight);
        
    }else if (width < height){
        
        if (height < 250) {
            return SIZE(width, height);
        }
        
        CGFloat pHeight = 250;
        CGFloat pWidth = width * pHeight / height;
        
        return SIZE(pWidth, pHeight);
        
    }else{
        
        if (width < (KSCREEN_W - 60)/2) {
            return SIZE(width, height);
        }
        return SIZE((KSCREEN_W - 60)/2, (KSCREEN_W - 60)/2);
        
    }
    
}
#pragma mark ---- 录音全部状态的监听 以及视图的构建 切换
-(void)toDoRecord
{

    WeakSelf
    //手指按下
    self.recordBtn.recordTouchDownAction = ^(EMORecordButton *sender){

        NSLog(@"开始录音");

        AVAudioSessionRecordPermission permission = AVAudioSession.sharedInstance.recordPermission;
        //在此添加新的判定 undetermined，否则新安装后的第一次询问会出错。新安装后的第一次询问为 undetermined，而非 denied。
        if (permission == AVAudioSessionRecordPermissionDenied || permission == AVAudioSessionRecordPermissionUndetermined) {
            [AVAudioSession.sharedInstance requestRecordPermission:^(BOOL granted) {
                if (!granted) {
                    [EMOCommenMethods showAlertTitle:@"无法访问麦克风" message:@"请打开您的麦克风权限" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
                        UIApplication *app = [UIApplication sharedApplication];
                        NSURL *settingsURL = [NSURL URLWithString:UIApplicationOpenSettingsURLString];
                        if ([app canOpenURL:settingsURL]) {
                            [app openURL:settingsURL options:nil completionHandler:nil];
                        }
                    }];

                }
            }];
            return;
        }

        if (sender.highlighted) {
            sender.highlighted = YES;
            [sender setButtonStateWithRecording];
        }
        
        weakSelf.recordStartTime = [NSDate date];

        [weakSelf startRecord];
        
        
        weakSelf.currentRecordState = EMORecordState_Recording;
        
        [weakSelf dispatchVoiceState];
        
    };
    
    //手指抬起
    self.recordBtn.recordTouchUpInsideAction = ^(EMORecordButton *sender){
        NSLog(@"完成录音");
        if (AVAudioSession.sharedInstance.recordPermission == AVAudioSessionRecordPermissionDenied) {
            return;
        }
        NSTimeInterval interval = [[NSDate date] timeIntervalSinceDate:weakSelf.recordStartTime];
        if(interval < 2 || interval > 60){
            if(interval < 2){
                [weakSelf.voiceRecordCtrl updateUIWithRecordState:EMORecordState_RecordTooShort];
                
                weakSelf.currentRecordState = EMORecordState_RecordTooShort;
                
                [weakSelf dispatchVoiceState];
            }
            [weakSelf cancelRecord];
        }
        else{

            NSString *path = [weakSelf stopRecord];

            if (path) {
                [weakSelf sendRecordFile:path duration:interval];

            }
            
            [sender setButtonStateWithNormal];
            weakSelf.currentRecordState = EMORecordState_Normal;
            
            [weakSelf dispatchVoiceState];
        }
        

    };

    //手指滑出按钮
    self.recordBtn.recordTouchUpOutsideAction = ^(EMORecordButton *sender){
        NSLog(@"取消录音");
        [sender setButtonStateWithNormal];
        weakSelf.currentRecordState = EMORecordState_Cancel;
        
        [weakSelf cancelRecord];

        [weakSelf dispatchVoiceState];
    };

    //中间状态  从 TouchDragInside ---> TouchDragOutside
    self.recordBtn.recordTouchDragExitAction = ^(EMORecordButton *sender){
        weakSelf.currentRecordState = EMORecordState_ReleaseToCancel;
        
        [weakSelf dispatchVoiceState];
    };

    //中间状态  从 TouchDragOutside ---> TouchDragInside
    self.recordBtn.recordTouchDragEnterAction = ^(EMORecordButton *sender){
        NSLog(@"继续录音");
        weakSelf.currentRecordState = EMORecordState_Recording;
        
        [weakSelf dispatchVoiceState];
    };
}

- (void)dispatchVoiceState
{
    [self.voiceRecordCtrl updateUIWithRecordState:self.currentRecordState];
}

- (void)startRecord
{
    AVAudioSession *session = [AVAudioSession sharedInstance];
    NSError *error = nil;
    [session setCategory:AVAudioSessionCategoryPlayAndRecord error:&error];
    [session setActive:YES error:&error];

    //设置参数
    // 3.设置录音的一些参数
    NSMutableDictionary *setting = [NSMutableDictionary dictionary];
    // 音频格式
    setting[AVFormatIDKey] = @(kAudioFormatLinearPCM);
    // 录音采样率(Hz) 如：AVSampleRateKey==8000/44100/96000（影响音频的质量）
    setting[AVSampleRateKey] = @(8000);
    // 音频通道数 1 或 2
    setting[AVNumberOfChannelsKey] = @(1);
    // 线性音频的位深度  8、16、24、32
    setting[AVLinearPCMBitDepthKey] = @(16);
    //录音的质量
    setting[AVEncoderAudioQualityKey] = [NSNumber numberWithInt:AVAudioQualityHigh];
    

    NSString *uuid = [NSString stringWithFormat:@"%ld", (long)[[NSDate date] timeIntervalSince1970]];
    NSString *path = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) lastObject];
    NSString *filePath = [path stringByAppendingPathComponent:FORMAT(@"%@.wav",uuid)];
    NSURL *url = [NSURL fileURLWithPath:filePath];
    
    self.recorder = [[AVAudioRecorder alloc] initWithURL:url settings:setting error:nil];
    self.recorder.meteringEnabled = YES;

    if ([self.recorder prepareToRecord] == YES){
        self.recorder.meteringEnabled = YES;
        [self.recorder record];
    }else {
        NSLog(@"FlyElephant--初始化录音失败");
    }
    self.recordTimer = [NSTimer scheduledTimerWithTimeInterval:0.5 target:self selector:@selector(recordTick:) userInfo:nil repeats:YES];
}


- (void)recordTick:(NSTimer *)timer{
    [self.recorder updateMeters];
    float power = [self.recorder averagePowerForChannel:0];
    [self onFakeTimerTimeOut];

    NSTimeInterval interval = self.recorder.currentTime;
    if(interval >= 55 && interval < 60){

    }
    if(interval >= 60){
        NSString *path = [self stopRecord];
        if (path) {
            [self sendRecordFile:path duration:interval];
        }
    }
    
}

//判断是否允许使用麦克风7.0新增的方法requestRecordPermission
-(BOOL)canRecord
{
    __block BOOL bCanRecord = YES;
    AVAudioSession *audioSession = [AVAudioSession sharedInstance];
    if ([audioSession respondsToSelector:@selector(requestRecordPermission:)]) {
        [audioSession performSelector:@selector(requestRecordPermission:) withObject:^(BOOL granted) {
            if (granted) {
                bCanRecord = YES;
            }
            else {
                bCanRecord = NO;
                dispatch_async(dispatch_get_main_queue(), ^{
                    [[[UIAlertView alloc] initWithTitle:nil
                                                message:@"app需要访问您的麦克风。\n请启用麦克风-设置/隐私/麦克风"
                                               delegate:nil
                                      cancelButtonTitle:@"关闭"
                                      otherButtonTitles:nil] show];
                });
            }
        }];
    }
    return bCanRecord;
}



- (void)onFakeTimerTimeOut
{
    [self.recorder updateMeters];
    float   level = 0.0f;                // The linear 0.0 .. 1.0 value we need.
    
    float   minDecibels = -80.0f; // Or use -60dB, which I measured in a silent room.
    float decibels = [self.recorder peakPowerForChannel:0];
    if (decibels < minDecibels)
    {
        level = 0.0f;
    }
    else if (decibels >= 0.0f)
    {
        level = 1.0f;
    }
    else
    {
        float   root            = 2.0f;
        float   minAmp          = powf(10.0f, 0.05f * minDecibels);
        float   inverseAmpRange = 1.0f / (1.0f - minAmp);
        float   amp             = powf(10.0f, 0.05f * decibels);
        float   adjAmp          = (amp - minAmp) * inverseAmpRange;
        level = powf(adjAmp, 1.0f / root);
    }
    
    [self.voiceRecordCtrl updatePower:level];
}

- (NSString *)stopRecord
{
    if(self.recordTimer){
        [self.recordTimer invalidate];
        self.recordTimer = nil;
    }
    if([self.recorder isRecording]){
        [self.recorder stop];
    }
    return self.recorder.url.path;
}

- (void)cancelRecord
{
    if(self.recordTimer){
        [self.recordTimer invalidate];
        self.recordTimer = nil;
    }
    if([self.recorder isRecording]){
        [self.recorder stop];
    }
    NSString *path = self.recorder.url.path;
    if([[NSFileManager defaultManager] fileExistsAtPath:path]){
        [[NSFileManager defaultManager] removeItemAtPath:path error:nil];
    }
}

@end
