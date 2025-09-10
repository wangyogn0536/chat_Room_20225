//
//  EMOEmoReceiveViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/11.
//

#import "EMOEmoReceiveViewController.h"

#import "EMOEmoStatesView.h"

#import "EMOReceiveEmoPopView.h"


@interface EMOEmoReceiveViewController ()

@property (nonatomic, strong) UIButton   * closeBtn;

@property (nonatomic, strong) UIImageView   * bgImageView;

@property (nonatomic, strong) UIImageView   * stateImgView;

@property (nonatomic, strong) EMOReceiveEmoPopView   * receiveView;

@property (nonatomic, assign) BOOL   isToTalk;

@end

@implementation EMOEmoReceiveViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    if (self.isToTalk)
    {
        [self.navigationController popViewControllerAnimated:YES];
    }
}
- (void)viewDidLoad {
    [super viewDidLoad];
    
    [self setupSubView];
}

-(void)setupSubView
{
    [self.view addSubview:self.bgImageView];
    [self.bgImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.mas_equalTo(UIEdgeInsetsZero);
    }];
    
    [self.view addSubview:self.stateImgView];
    [self.stateImgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(55);
        make.size.mas_equalTo(CGSizeMake(47, 27));
    }];
    
    [self.view addSubview:self.closeBtn];
    [self.closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.centerY.mas_equalTo(self.stateImgView.mas_centerY);
        make.size.mas_equalTo(CGSizeMake(30, 30));
    }];
    
    [self.view addSubview:self.receiveView];
    [self.receiveView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.stateImgView.mas_bottom).offset(50);
        make.bottom.mas_equalTo(kSafeBottomSpace);
        make.left.right.mas_equalTo(0);
    }];
    
}


#pragma mark lazy

- (EMOReceiveEmoPopView *)receiveView
{
    if (!_receiveView)
    {
        _receiveView =[EMOReceiveEmoPopView new];
        _receiveView.noteSendTime=self.noteSendTime;
        _receiveView.noteIdStr=self.noteIdStr;
        _receiveView.userIdStr=self.userIdStr;
        _receiveView.contentStr=self.contentStr;
        _receiveView.avatarStr=self.userAvatarStr;
        
        WS(weakSelf);
        _receiveView.backBlock = ^{
            [[EMOIMSDKManager shared] receiveEnd];
            [weakSelf dismissViewControllerAnimated:YES completion:^{
            }];
        };
        
        _receiveView.endBlock = ^(NSInteger userId) {
            [weakSelf dismissViewControllerAnimated:YES completion:^{
                EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
                singleChatVC.user_id = [EMOAPPTool chatUserID:userId];

                [EMOCommenMethods.currentVC.navigationController pushViewController:singleChatVC animated:YES];
            }];

        };

    }
    return _receiveView;
}
- (UIImageView *)bgImageView
{
    if (!_bgImageView)
    {
        _bgImageView=[UIImageView new];
        _bgImageView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImageView.image=IMAGE(@"无月亮-BK");
        _bgImageView.userInteractionEnabled=YES;
    }
    return _bgImageView;
}

- (UIImageView *)stateImgView
{
    if (!_stateImgView)
    {
        _stateImgView =[UIImageView new];
        _stateImgView.image=USER.info.emoReceverStatus?IMAGE(@"开关设置"):IMAGE(@"开关设置1");

        _stateImgView.contentMode=UIViewContentModeScaleAspectFill;
        _stateImgView.clipsToBounds=YES;
        _stateImgView.userInteractionEnabled=YES;
        WS(weakSelf);
        [_stateImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            
            EMOEmoStatesView *statusView = [[EMOEmoStatesView alloc]initWithFrame:RootVC.view.bounds];
            statusView.selectBlock = ^(NSInteger selectIndex) {
                weakSelf.stateImgView.image=USER.info.emoReceverStatus?IMAGE(@"开关设置"):IMAGE(@"开关设置1");
            };
            
            [weakSelf.view addSubview:statusView];
            [statusView startAnimation];
        }];
    }
    return _stateImgView;
}
- (UIButton *)closeBtn
{
    if (!_closeBtn)
    {
        _closeBtn =[UIButton buttonWithImage:@"emo_close"];
        WS(weakSelf);
        [_closeBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [[EMOIMSDKManager shared] receiveEnd];
            [weakSelf dismissViewControllerAnimated:YES completion:^{
            }];
        }];
    }
    return _closeBtn;
}
@end
