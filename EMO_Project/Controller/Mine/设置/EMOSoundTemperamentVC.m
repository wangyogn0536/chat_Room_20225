//
//  EMOSoundTemperamentVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/9.
//

#import "EMOSoundTemperamentVC.h"

@interface EMOSoundTemperamentVC ()<EMORecorderToolDelegate>
@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UIView *leftView;

@property (weak, nonatomic) IBOutlet UIButton *playBtn;

@property (weak, nonatomic) IBOutlet EMOCycleView *cycleView;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;

@property (nonatomic, assign) int duration;
/** 录音文件是否正在播放  */
@property (nonatomic, assign) BOOL    isPlay;
/** 是否正在录音  */
@property (nonatomic, assign) BOOL    isRecorder;

/** <#statements#>  */
@property (nonatomic, strong) NSURL   * recordFileUrl;

@end

@implementation EMOSoundTemperamentVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    [self.view az_backgroundWithVerticalColors:@[FCOLOR(@"#892BE6"),FCOLOR(@"#4C3BB3")]];
    
    self.cycleView.color = FCOLOR(@"#ffffff");
    EMORecorderTool.sharedRecorder.delegate = self;
    self.leftView.hidden = YES;

    [EMORecorderTool.sharedRecorder destructionRecordingFile];

    [self getWordsRequest];
}

- (void)getWordsRequest{
    WS(weakSelf);
    [EMONetWork emo_post:api_appraisal_words param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.titleLab.text = response.data[@"content"];
            
        }
    }];
    
}

- (IBAction)buttonAction:(UIButton *)sender {

    
    if (sender.tag == 0) {
        
        [self.navigationController popViewControllerAnimated:YES];

    }else if (sender.tag == 1){

        [self getWordsRequest];
        
    }else if (sender.tag == 2){
        
        self.duration = 0;
        self.timeLab.text = @"00:00";
        [self.playBtn setImage:IMAGE(@"EMO_mine_13") forState:0];
        [self.cycleView drawProgress:0];
        self.leftView.hidden = YES;
        
        [EMORecorderTool.sharedRecorder destructionRecordingFile];
        
    }else if (sender.tag == 3){
        
        if (self.duration == 0) {
            
            [EMORecorderTool.sharedRecorder  startRecording];
            [self.playBtn setImage:IMAGE(@"EMO_mine_15") forState:0];
            self.isRecorder = YES;
            
        }else{
            
            if (self.isRecorder) {
                self.isRecorder = NO;
                [EMORecorderTool.sharedRecorder stopRecording];
                [self.playBtn setImage:IMAGE(@"EMO_mine_14") forState:0];

                return;
            }
            
            if (self.isPlay) {
                
                [self.playBtn setImage:IMAGE(@"EMO_mine_14") forState:0];
                [EMORecorderTool.sharedRecorder  stopPlaying];
                
            }else{
                
                [self.playBtn setImage:IMAGE(@"EMO_mine_15") forState:0];
                [EMORecorderTool.sharedRecorder  playRecordingFile];
                
            }
            
            self.isPlay = !self.isPlay;
        }
        
    }else if (sender.tag == 4){
        
        if (_recordFileUrl) {
            
            NSData *data = [NSData dataWithContentsOfURL:_recordFileUrl];
            if (data) {
                [EMOHUDManager.shareInstance show];
                [EMONetWork EMO_updateAudio:data api:api_system_upload param:@{} succ:^(EMOResponse * _Nonnull response) {
                    
                    if (response.isSucc) {
                        
                        if (self.saveSoundIdentificationBack) {
                            self.saveSoundIdentificationBack(response.data[@"url"], self.duration);
                        }
                        
                        [self.navigationController popViewControllerAnimated:YES];
                    }
                    [EMOHUDManager.shareInstance hide];
                }];

            }
            
        }
        
        
    }
}


// 正在录音
- (void)recorder:(EMORecorderTool *)recorder didstartRecoring:(int)no{
    
    self.duration = no;
    
    NSString *timeStr = no<10 ? FORMAT(@"0%d",no):FORMAT(@"%d",no);
    self.timeLab.text = FORMAT(@"00:%@",timeStr);
    
    if (no >= 60) {
        [EMORecorderTool.sharedRecorder stopRecording];
    }
    
    [self.cycleView drawProgress:no/60.0];
    
}

// 录音结束
- (void)recordDidFinishRecord:(NSURL *)recordFileUrl{
    if (self.duration > 10) {
        
        [self.playBtn setImage:IMAGE(@"EMO_mine_14") forState:0];
         self.leftView.hidden = NO;
        
        _recordFileUrl = recordFileUrl;
        
    }else{
        
        self.duration = 0;
        self.timeLab.text = @"00:00";
        [self.playBtn setImage:IMAGE(@"EMO_mine_13") forState:0];
        [self.cycleView drawProgress:0];
        HUD(@"录音时长不可小于10秒！");
        
    }
    
}

// 录音播放结束
- (void)recordToolDidFinishPlay:(EMORecorderTool *)recorder{
    self.isPlay = NO;
    [self.playBtn setImage:IMAGE(@"EMO_mine_14") forState:0];

    
}

- (void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    
    EMORecorderTool.sharedRecorder.delegate = nil;
    [EMORecorderTool.sharedRecorder destructionRecordingFile];

}



@end
