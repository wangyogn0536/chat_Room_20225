//
//  EMODaShenViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMODaShenViewController.h"

#import "EMOYujianTextChooseView.h"

#import "EMODaShenConfigList.h"

@interface EMODaShenViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic ,strong)EMOYujianTextChooseView * messageView;

@property(nonatomic ,strong)EMOYujianTextChooseView * jiedanView;

@property(nonatomic ,strong)EMOYujianTextChooseView * paidanView;

@property(nonatomic ,strong)EMOYujianTextChooseView * skillView;


@end

@implementation EMODaShenViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self requestSkillList];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
}

-(void)initUI
{
    self.title=@"大神中心";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 0, kSafeBottomSpace, 0));
    
    [self.scrollView addSubview:self.messageView];
    [self.scrollView addSubview:self.jiedanView];
    [self.scrollView addSubview:self.paidanView];
    [self.scrollView addSubview:self.skillView];

    self.messageView.sd_layout
    .topSpaceToView(self.scrollView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);

    self.jiedanView.sd_layout
    .topSpaceToView(self.messageView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        

    self.paidanView.sd_layout
    .topSpaceToView(self.jiedanView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        

    self.skillView.sd_layout
    .topSpaceToView(self.paidanView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        
    [self.scrollView setupAutoContentSizeWithBottomView:self.skillView bottomMargin:10];

}

#pragma makr lazy


-(void)requestSkillList
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_verify_config_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            
            EMODaShenConfigList *statusModel = [EMODaShenConfigList mj_objectWithKeyValues:response.data];
            
            if (statusModel)
            {
                if (!KStringIsNull(statusModel.notify))
                {
                    NSArray * notiArr =[statusModel.notify componentsSeparatedByString:@","];
                    NSMutableArray * tempArray=[NSMutableArray array];
                    for (NSString * noti in notiArr)
                    {
                        if ([noti isEqualToString:@"1"])
                        {
                            [tempArray addObject:@"短信通知"];
                        }
                        if ([noti isEqualToString:@"2"])
                        {
                            [tempArray addObject:@"APP内语音播报"];
                        }
                    }
                    NSString * titleStr =[tempArray componentsJoinedByString:@"&"];
                    self.messageView.contentStr=titleStr;

                }else
                {
                    self.messageView.contentStr=@"全部关闭";
                }
                if (statusModel.tasking)
                {
                    if ([statusModel.tasking.notify_counts isEqualToString:@"0"])
                    {
                        self.jiedanView.contentStr=@"全部关闭";
                    }else
                    {
                        NSString * taskString =FORMAT(@"接单中（%@/%@）",statusModel.tasking.notify_counts,statusModel.tasking.skill_counts);
                        self.jiedanView.contentStr=taskString;
                    }
                }
                if (statusModel.dispatch)
                {
                    if ([statusModel.dispatch.notfiy_meet_count isEqualToString:@"0"])
                    {
                        self.paidanView.contentStr=@"全部关闭";
                    }else
                    {
                        NSString * taskString =FORMAT(@"接单中（%@/%@）",statusModel.dispatch.notfiy_meet_count,statusModel.dispatch.meet_card_counts);
                        self.paidanView.contentStr=taskString;
                    }
                }
            }
        }
        [[EMOHUDManager shareInstance] hide];

    }];
}


#pragma makr lazy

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
- (EMOYujianTextChooseView *)messageView
{
    if (!_messageView){
        _messageView=[EMOYujianTextChooseView new];
        _messageView.titleStr=@"消息通知";
//        _messageView.contentStr=@"电话号码&系统语音";
        WS(weakSelf);
        [_messageView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf pushWithName:@"EMOMessageNotiViewController"];
        }];
    }
    return _messageView;
}
- (EMOYujianTextChooseView *)jiedanView
{
    if (!_jiedanView){
        _jiedanView=[EMOYujianTextChooseView new];
        _jiedanView.titleStr=@"接单开关";
        WS(weakSelf);
        [_jiedanView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf pushWithName:@"EMOJieDanSwitchViewController"];
        }];
    }
    return _jiedanView;
}

- (EMOYujianTextChooseView *)paidanView
{
    if (!_paidanView){
        _paidanView=[EMOYujianTextChooseView new];
        _paidanView.titleStr=@"抢单开关";
        _paidanView.contentStr=@"全部关闭";

        WS(weakSelf);
        [_paidanView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf pushWithName:@"EMOPaiDanSwitchViewController"];
        }];
    }
    return _paidanView;
}

- (EMOYujianTextChooseView *)skillView
{
    if (!_skillView){
        _skillView=[EMOYujianTextChooseView new];
        _skillView.titleStr=@"官方技能";
        _skillView.contentStr=@"查看全部";

        WS(weakSelf);
        [_skillView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf pushWithName:@"EMOUserSkillListViewController"];
        }];
    }
    return _skillView;
}

@end
