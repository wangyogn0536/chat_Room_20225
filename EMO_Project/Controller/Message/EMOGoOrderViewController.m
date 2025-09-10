//
//  EMOGoOrderViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOGoOrderViewController.h"

#import "EMOGoOrderTagView.h"

#import "EMOGoOrderNumView.h"

#import "EMOGoOrderRemarkView.h"

#import "EMOGoOrderBottomView.h"

#import "EMOYuJianViewController.h"

@interface EMOGoOrderViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic ,strong)NSString * numberStr;

@property(nonatomic ,strong)EMOGoOrderTagView * typeView;
@property(nonatomic ,strong)EMOGoOrderTagView * unitView;

@property(nonatomic ,strong)EMOGoOrderNumView * numView;

@property(nonatomic ,strong)EMOGoOrderRemarkView * remarkView;

@property(nonatomic ,strong)EMOGoOrderBottomView * bottomView;

@end

@implementation EMOGoOrderViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"填写订单";
    [self hbdbarShadowHidden];
    self.fd_prefersNavigationBarHidden=NO;
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.numberStr=@"1";
    [self setupSubViews];
    
    self.typeView.contentStr=self.model.name;
    self.unitView.contentStr=self.model.unit;
    self.bottomView.model=self.model;
    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
    [self.view addGestureRecognizer:pan];

}
- (void)backBtnClick
{
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:[EMOYuJianViewController class]]) {
           [self.navigationController popToViewController:controller animated:YES];
           return;
        }
    }
    [self.navigationController popViewControllerAnimated:YES];
}

-(void)setupSubViews
{
    [self.view addSubview:self.scrollView];
    [self.view addSubview:self.bottomView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(10, 0, kSafeBottomSpace+50, 0));
    self.bottomView.sd_layout
    .leftEqualToView(self.view)
    .rightEqualToView(self.view)
    .bottomEqualToView(self.view)
    .heightIs(50+kSafeBottomSpace);

    [self.scrollView addSubview:self.typeView];
    [self.scrollView addSubview:self.unitView];
    [self.scrollView addSubview:self.numView];
    [self.scrollView addSubview:self.remarkView];

    self.typeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.scrollView, 15)
    .heightIs(76);
    self.unitView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.typeView, 10)
    .heightIs(76);
    self.numView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.unitView, 10)
    .heightIs(40);
    self.remarkView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.numView, 10)
    .heightIs(210);
    
    [self.scrollView setupAutoContentSizeWithBottomView:self.remarkView bottomMargin:10];
}

-(void)commitOrder
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    NSDictionary * dict =@{@"skill_id":self.model.skill_id,@"unit":self.model.unit,@"num":self.numberStr,@"remarks":KIFISNULL(self.remarkView.textView.inputStr),@"play_user_id":self.userIdStr};
    
    [EMONetWork emo_post:api_playwith_order param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            EMOChatMessage * message =[EMOChatMessage messageWithContent:@"NormalOrderNumRefresh"];
            EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
            messageModel.opt=@"NormalOrderNumRefresh";
            EMOUserInfo * userInfo =[EMOUserInfo new];
            userInfo.user_id=self.userIdStr.integerValue;
            messageModel.toUserInfo=userInfo;
            message.extra=[messageModel mj_JSONString];
            [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
            }];

            [weakSelf sendRefreshMessage];

            if (weakSelf.IsNeedToTalk)
            {
                EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
                singleChatVC.user_id=[EMOAPPTool chatUserID:weakSelf.userIdStr.integerValue];
                singleChatVC.hidesBottomBarWhenPushed = YES;
                [weakSelf.navigationController pushViewController:singleChatVC animated:YES];
            }else
            {
                [weakSelf.navigationController popViewControllerAnimated:YES];
            }
            HUD(@"下单成功");

        }else
        {
            if (response.code==1003)
            {
                [EMOCommenMethods showAlertTitle:@"提示" message:FORMAT(@"金币不足，是否去充值") cancelButtonTitle:@"取消" sureButtonTitle:@"去充值" cancelBlock:^{} sureBlock:^{
                    [weakSelf pushWithName:@"EMOMainWalletVC"];
                }];

            }
        }
    }];
}
-(void)sendRefreshMessage
{
    EMOChatMessage * message =[EMOChatMessage messageWithContent:@""];
    EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
    messageModel.opt=@"ChatOrderRefresh";
    message.extra=[messageModel mj_JSONString];

    [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
        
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

- (EMOGoOrderTagView *)typeView
{
    if (!_typeView)
    {
        _typeView =[EMOGoOrderTagView new];
        _typeView.titleStr=@"陪玩方式";
    }
    return _typeView;
}

- (EMOGoOrderTagView *)unitView
{
    if (!_unitView)
    {
        _unitView =[EMOGoOrderTagView new];
        _unitView.titleStr=@"陪玩单位";
    }
    return _unitView;
}
- (EMOGoOrderNumView *)numView
{
    if (!_numView)
    {
        _numView =[EMOGoOrderNumView new];
        WS(weakSelf);
        _numView.changeNumBlock = ^(NSString * _Nonnull numberStr) {
            weakSelf.numberStr=numberStr;
            
            weakSelf.bottomView.numberStr=numberStr;
        };
    }
    return _numView;
}

- (EMOGoOrderRemarkView *)remarkView
{
    if (!_remarkView)
    {
        _remarkView =[EMOGoOrderRemarkView new];
    }
    return _remarkView;
}

- (EMOGoOrderBottomView *)bottomView
{
    if (!_bottomView)
    {
        _bottomView =[EMOGoOrderBottomView new];
        _bottomView.backgroundColor=WhiteColor;
        WS(weakSelf);
        _bottomView.actionBlock = ^(NSString * _Nonnull opertionStr) {
            [weakSelf commitOrder];
        };
    }
    return _bottomView;
}


@end
