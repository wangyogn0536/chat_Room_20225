//
//  EMOSoundIdentificationVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/15.
//

#import "EMOSoundIdentificationVC.h"
#import "EMOSoundCardView.h"

@interface EMOSoundIdentificationVC ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet EMOCycleView *cycleView;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;

@property (weak, nonatomic) IBOutlet UIView *leftView;
@property (weak, nonatomic) IBOutlet UIView *rightView;

@property (weak, nonatomic) IBOutlet UIButton *playBtn;

/** <#statements#>  */
@property (nonatomic, strong) NSTimer   * collectTimer;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    collectTimes;

@end

@implementation EMOSoundIdentificationVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"声音气质鉴定";

    self.leftView.hidden = YES;
    self.rightView.hidden = YES;

    [self getWordsRequest];
    
    self.cycleView.color = FCOLOR(@"#6DD2B4");
}

- (void)backBtnClick{
    [self invalidateTimer];
    
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)viewWillDisappear:(BOOL)animated{
    [super viewWillDisappear:animated];
    
    [self invalidateTimer];
}


- (void)getWordsRequest{
    WS(weakSelf);

    [EMONetWork emo_post:api_appraisal_words param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            weakSelf.titleLab.text = response.data[@"content"];
            
        }
    }];
    
}

- (IBAction)buttonAction:(UIButton *)sender { 
    
    if (sender.tag == 1) {
        
        [self getWordsRequest];
        
    }else if (sender.tag == 2){
        
        self.timeLab.text = @"00:00";
        self.playBtn.selected = NO;
        
        self.leftView.hidden = YES;
        self.rightView.hidden = YES;
        
        [self.cycleView drawProgress:0.0];
        
    }else if (sender.tag == 3){
        
        if (sender.selected == NO) {
            
            [self collectTimerBegin];
            
        }else{
            
            if (_collectTimes < 6) {
                HUD(@"录制时长不得少于五秒");
                return;
            }
            
            [self invalidateTimer];
            
            self.leftView.hidden = NO;
            self.rightView.hidden = NO;
            
        }
        
        sender.selected = !sender.selected;
        
        
    }else if (sender.tag == 4){
        
        self.timeLab.text = @"00:00";
        self.playBtn.selected = NO;
        
        self.leftView.hidden = YES;
        self.rightView.hidden = YES;
        
        [self getSoundAppraisalSound];
        
        [self.cycleView drawProgress:0.0];

    }
    
    
}

- (void)getSoundAppraisalSound{
    WS(weakSelf);

    [EMONetWork emo_post:api_appraisal_sound_user param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_controllerSelect:index:)]) {
                [weakSelf.delegate _controllerSelect:response.data[@"z"] index:1];
            }
            
            EMOSoundCardView *view = [[EMOSoundCardView alloc]init];
            [view showInView:weakSelf.view];
            
            view.dict = response.data;
            
        }
    }];
    
}


- (void)collectTimerBegin{
    
    if (!_collectTimer) {
        _collectTimer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_collectTimer forMode:NSRunLoopCommonModes];
    }
}

- (void)timerEvent{
    _collectTimes ++;
        
    NSString *secondStr = _collectTimes < 10? FORMAT(@"00:0%zd",_collectTimes) : FORMAT(@"00:%zd",_collectTimes);
    
    _timeLab.text = secondStr;
    
    if (_collectTimes == 60) {
        
        [self invalidateTimer];
        
        self.leftView.hidden = NO;
        self.rightView.hidden = NO;
        self.playBtn.selected = NO;
    }
    
    [self.cycleView drawProgress:_collectTimes/60.0];
}

- (void)invalidateTimer
{
    _collectTimes = 0;
    
    if (_collectTimer) {
        
        [_collectTimer invalidate];
        _collectTimer = nil;
        
    }
    
}


@end
