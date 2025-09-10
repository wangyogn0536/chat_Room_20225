//
//  EMOMessageNotiViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOMessageNotiViewController.h"

#import "EMODaShenListSingleView.h"

@interface EMOMessageNotiViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic ,strong)EMODaShenListSingleView * phoneView;

@property(nonatomic ,strong)EMODaShenListSingleView * phoneNotiView;

@property(nonatomic ,strong)EMODaShenListSingleView * messageNotiView;

@property(nonatomic ,strong)EMODaShenListSingleView * videoPlayView;


@property(nonatomic ,strong)NSString * notify_mobile;

@property(nonatomic ,strong)NSString * select_notify_config;

@property(nonatomic ,strong)NSString * all_notify_config;

@end

@implementation EMOMessageNotiViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self requestSkillNotiConfigList];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
}

-(void)initUI
{
    self.title=@"消息通知";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 0, kSafeBottomSpace, 0));
    
    [self.scrollView addSubview:self.phoneView];
//    [self.scrollView addSubview:self.phoneNotiView];
    [self.scrollView addSubview:self.messageNotiView];
    [self.scrollView addSubview:self.videoPlayView];

    self.phoneView.sd_layout
    .topSpaceToView(self.scrollView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(54);
        
    self.messageNotiView.sd_layout
    .topSpaceToView(self.phoneView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(54);


//    self.messageNotiView.sd_layout
//    .topSpaceToView(self.phoneNotiView, 10)
//    .leftSpaceToView(self.scrollView, 0)
//    .rightSpaceToView(self.scrollView, 0)
//    .heightIs(54);
        

    self.videoPlayView.sd_layout
    .topSpaceToView(self.messageNotiView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(54);
        
    [self.scrollView setupAutoContentSizeWithBottomView:self.videoPlayView bottomMargin:10];
}

-(void)requestSkillNotiConfigList
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_verify_notify_config_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            weakSelf.notify_mobile=FORMAT(@"%@",response.data[@"notify_mobile"]);
            weakSelf.select_notify_config=FORMAT(@"%@",response.data[@"select_notify_config"]);
            weakSelf.all_notify_config=FORMAT(@"%@",response.data[@"all_notify_config"]);
            
            weakSelf.phoneView.contentStr=KIFISNULL(weakSelf.notify_mobile);
            
            if (!KStringIsNull(weakSelf.select_notify_config))
            {
                NSArray * selectArr =[weakSelf.select_notify_config componentsSeparatedByString:@","];
                weakSelf.messageNotiView.isOpen=[selectArr containsObject:@"1"];
                weakSelf.videoPlayView.isOpen=[selectArr containsObject:@"2"];
            }else
            {
                weakSelf.messageNotiView.isOpen=NO;
                weakSelf.videoPlayView.isOpen=NO;
            }
        }
        [[EMOHUDManager shareInstance] hide];

    }];
}

-(void)changeNotiSwitch:(BOOL)isOpen dataid:(NSString *)dataStr
{
    NSDictionary * dict =@{@"type":@"3",
                           @"data_id":dataStr,
                           @"data_status":@(isOpen)
    };
    [EMONetWork emo_post:api_verify_set_config_status param:dict succ:^(EMOResponse * _Nonnull response) {
        HUD(@"更新成功");
    }];
}
#pragma mark lazy
- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        _scrollView.backgroundColor=WhiteColor;
    }
    return _scrollView;
}
- (EMODaShenListSingleView *)phoneView
{
    if (!_phoneView){
        _phoneView=[[EMODaShenListSingleView alloc] initWithIsSwitch:NO];
        _phoneView.titleStr=@"当前通知手机";
        WS(weakSelf);
        _phoneView.actionBlock = ^{
            [weakSelf pushWithName:@"EMONotiPhoneEditViewController" params:@{@"phoneStr":KIFISNULL(weakSelf.notify_mobile)}];
        };
    }
    return _phoneView;
}
- (EMODaShenListSingleView *)phoneNotiView
{
    if (!_phoneNotiView){
        _phoneNotiView=[[EMODaShenListSingleView alloc] initWithIsSwitch:YES];
        _phoneNotiView.titleStr=@"电话通知";
        _phoneNotiView.contentStr=@"当有人下单或预约时会收到电话播报";
        WS(weakSelf);
        _phoneNotiView.switchBlock = ^(BOOL isOpen) {
            
        };
    }
    return _phoneNotiView;
}

- (EMODaShenListSingleView *)messageNotiView
{
    if (!_messageNotiView){
        _messageNotiView=[[EMODaShenListSingleView alloc] initWithIsSwitch:YES];
        _messageNotiView.titleStr=@"短信通知";
        _messageNotiView.contentStr=@"当有人下单或预约时会收到短信通知";
        WS(weakSelf);
        _messageNotiView.switchBlock = ^(BOOL isOpen) {
            [weakSelf changeNotiSwitch:isOpen dataid:@"1"];
        };
    }
    return _messageNotiView;
}
- (EMODaShenListSingleView *)videoPlayView
{
    if (!_videoPlayView){
        _videoPlayView=[[EMODaShenListSingleView alloc] initWithIsSwitch:YES];
        _videoPlayView.titleStr=@"App内语音播报";
        _videoPlayView.contentStr=@"当有人下单或预约时会收到语音播报";
        WS(weakSelf);
        _videoPlayView.switchBlock = ^(BOOL isOpen) {
            [weakSelf changeNotiSwitch:isOpen dataid:@"2"];
        };
    }
    return _videoPlayView;
}

@end
