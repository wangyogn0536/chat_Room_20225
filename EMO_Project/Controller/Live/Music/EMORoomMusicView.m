//
//  EMORoomMusicView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomMusicView.h"

#import "EMOMusicLocalViewController.h"

#import "EMOMusicRemoteViewController.h"

@interface EMORoomMusicView ()<RCRTCAudioMixerAudioPlayDelegate>


@end

@implementation EMORoomMusicView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        [RCRTCAudioMixer.sharedInstance setDelegate:self];

    }
    return self;
}


- (void)showMusicWith:(UIView *)view{
    
    CGFloat x = view.origin.x;
    CGFloat y = view.origin.y;

    CGFloat update_y = 0.0;
    CGFloat update_x = 0.0;
    
    if (y < 190 + kNavHeight) {
        
        update_y = view.origin.y + 30 ;
        
    }else {
        
        update_y = view.origin.y - 188 + 30;

    }

    
    if (x < KSCREEN_W/2) {
        update_x = 30;
    }else{
        update_x = KSCREEN_W - 190-30;
    }

    [self.view mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(update_x);
        make.top.mas_equalTo(update_y);
    }];
    
}


- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event{
    
    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }
    
    self.hidden = YES;
    
}
- (void)didPlayToEnd
{
    [self playEndAction];
}

- (void)playEndAction{
    
    if (self.playType == 0) { //循环播放

        self.selectIndex ++;
        
        if (self.selectIndex == self.dataArr.count) {
            
            self.selectIndex = 0;
        }
        
    }else if (self.playType == 1){ //单曲播放
        
        
    }else if (self.playType == 2){ // 随机播放
        
        NSInteger select = arc4random() % self.dataArr.count;
        self.selectIndex = select;
        
    }else if (self.playType == 3){
        
        self.selectIndex ++;
        
        if (self.selectIndex == self.dataArr.count) {
            self.selectIndex = 0;
        }
        
    }
    
    [self playerMusic];
}

- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag == 1) { //向前
        
        if (self.selectIndex == 0) {
            
            self.selectIndex = self.dataArr.count - 1;
            
        }else{
            self.selectIndex --;
        }

        [self playerMusic];
        
        self.playBtn.selected = NO;
        
        sender.enabled = NO;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.8 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            sender.enabled = YES;
        });
        
    }else if (sender.tag == 2){ // 暂停
        if (!sender.selected) {
            [[RCRTCAudioMixer sharedInstance] pause];
        }else{
            [[RCRTCAudioMixer sharedInstance] resume];
        }
        sender.selected = !sender.selected;
        
    }else if (sender.tag == 3){ // 向后
        
        self.selectIndex ++;
        
        if (self.selectIndex == self.dataArr.count) {
            self.selectIndex = 0;
        }
        
        [self playerMusic];
        
        self.playBtn.selected = NO;
        
    }else if (sender.tag == 4){// 播放顺序
        
        self.playType ++;
        if (self.playType == 4) {
            self.playType = 0;
        }
        
        if (self.playType == 0) {
            
            [sender setTitle:@" 顺序播放" forState:0];
            [sender setImage:IMAGE(@"EMO_room_btn_35") forState:0];
            
        }else if (self.playType == 1){
            
            [sender setTitle:@" 单曲循环" forState:0];
            [sender setImage:IMAGE(@"EMO_room_btn_34") forState:0];
            
        }else if (self.playType == 2){
            
            [sender setTitle:@" 随机播放" forState:0];
            [sender setImage:IMAGE(@"EMO_room_btn_38") forState:0];
            
        }else if (self.playType == 3){
            
            [sender setTitle:@" 列表循环" forState:0];
            [sender setImage:IMAGE(@"EMO_room_btn_36") forState:0];
            
        }
    }
    
    if (sender.tag == 1 || sender.tag == 3) {
        self.leftBtn.enabled = NO;
        self.rightBtn.enabled = NO;

        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            self.leftBtn.enabled = YES;
            self.rightBtn.enabled = YES;
        });
    }
    
}

- (void)setMusicArr:(NSMutableArray *)musicArr{
    self.dataArr = [musicArr mutableCopy];
    self.playBtn.selected = NO;
    
    [self playerMusic];
    
}

- (void)playerMusic{
    
    if (self.dataArr.count == 0) {
        [[RCRTCAudioMixer sharedInstance] pause];
        self.playBtn.selected = YES;
        return;
    }
    
    if (self.selectIndex >= self.dataArr.count)
    {
        EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomCloseMusic, @{@"view":self});
        EMO_NOTIFICATION_OBJ(EMOMusicLocalViewController.class, EMOActionEventRoomCloseMusic, @{});
        EMO_NOTIFICATION_OBJ(EMOMusicRemoteViewController.class, EMOActionEventRoomCloseMusic, @{});
        return;
    }
    
    EMOMusicModel *model = self.dataArr[self.selectIndex];
    
    _play_id = model.musicId;
    
    self.nameLab.text = model.name;
    
    [RCRTCAudioMixer.sharedInstance stop];

    BOOL isPlay=[RCRTCAudioMixer.sharedInstance startMixingWithURL:URL(model.resource_url) playback:YES mixerMode:RCRTCMixerModeMixing loopCount:1];


    EMO_NOTIFICATION_OBJ(EMOMusicLocalViewController.class, EMOActionEventMusicSwitch, @{@"play_id":@(self.play_id)});
    EMO_NOTIFICATION_OBJ(EMOMusicRemoteViewController.class, EMOActionEventMusicSwitch, @{@"play_id":@(self.play_id)});

}

- (void)removeMusicIndex:(NSInteger)ID{
    
    NSMutableArray *datas = [[NSMutableArray alloc]initWithArray:self.dataArr];
    
    EMOMusicModel *rModel;
    for (EMOMusicModel *model in datas) {
        if (model.musicId == ID) {
            rModel = model;
        }
    }
    
    if (rModel) {
        [datas removeObject:rModel];

    }
    
    self.dataArr = datas;
}

@end
