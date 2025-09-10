//
//  EMOAdvertisController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/2.
//

#import "EMOAdvertisController.h"
#import "EMOAdvertisWebVC.h"

@interface EMOAdvertisController ()

/** 倒计时  */
@property (nonatomic, strong) UIButton   * timeBtn;
/* 计时器 */
@property(nonatomic, strong) NSTimer   * timer;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    times;

@end

@implementation EMOAdvertisController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.

    NSString *urlStr = [USERDEFAULTS objectForKey:EMO_Screen_Image];
    
    UIImageView *imgView = [[UIImageView alloc]init];
    imgView.userInteractionEnabled = YES;
    imgView.contentMode = 2;
    [self.view addSubview:imgView];
    
    [imgView emo_AFImage:urlStr placehoderImage:@""];
    
    [imgView addTarget:self action:@selector(screenImgViewAction)];
    
    _timeBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(11) title:@"跳过(4)"];
    [_timeBtn addTarget:self action:@selector(buttonAction) forControlEvents:UIControlEventTouchUpInside];
    _timeBtn.yy_radius = 13;
    _timeBtn.backgroundColor = RGBS(0x141414, 0.14);
    [self.view addSubview:_timeBtn];

    
    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.left.right.mas_equalTo(0);
    }];
    
    [_timeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(kStatusBarHeight + 44);
        make.size.mas_equalTo(SIZE(55, 26));
    }];

    _times = 3;
    
    [self timerBegin];
    
}

- (void)timerBegin{
    
    if (!_timer) {
        _timer = [NSTimer timerWithTimeInterval:1.0 target:self selector:@selector(timerEvent) userInfo:nil repeats:YES];
        [[NSRunLoop currentRunLoop] addTimer:_timer forMode:NSRunLoopCommonModes];
    }
}

- (void)invalidateTimer
{
    _times = 0;
    if (_timer) {
        [_timer invalidate];
        _timer = nil;
    }
}

- (void)timerEvent{
    
    [self.timeBtn setTitle:FORMAT(@"跳过(%zd)",_times) forState:0];
    
    _times --;
    
    if (_times < 0) {
        [self invalidateTimer];
        [AppDelegate switchRootViewController:@"EMOTabbarController"];
    }
    
}

- (void)buttonAction{
    
    [self invalidateTimer];
    
    [AppDelegate switchRootViewController:@"EMOTabbarController"];
}

- (void)screenImgViewAction{
    [self invalidateTimer];

    EMOAdvertisWebVC *webVC = EMOAdvertisWebVC.new;
    webVC.urlTitle = [USERDEFAULTS objectForKey:EMO_Screen_Title] ? : @"";;
    webVC.urlStr   = [USERDEFAULTS objectForKey:EMO_Screen_Url] ? : @"";
    [self.navigationController pushViewController:webVC animated:YES];
    
}

@end
