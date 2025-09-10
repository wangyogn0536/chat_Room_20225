//
//  EMOYuJianViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/8.
//

#import "EMOYuJianViewController.h"

#import "EMOYuJianHeadView.h"

#import "EMOYujianCardModel.h"
#import "EMOYuJianBottomView.h"
#import "NewPagedFlowView.h"

#import "EMOYuJianTalkViewController.h"

@interface EMOYuJianViewController ()<NewPagedFlowViewDelegate, NewPagedFlowViewDataSource>

@property (nonatomic ,strong) EMOYuJianHeadView *headView;

@property (nonatomic, strong) NewPagedFlowView   * pagedFlowView;

@property (nonatomic ,strong) EMOYuJianBottomView *bottomView;


@property(nonatomic,strong)UIScrollView * scrollView;

@property(nonatomic,strong)NSMutableArray* listArray;

@property(nonatomic,assign)NSInteger currentType;

@property(nonatomic,assign)NSInteger currentIndex;

@property(nonatomic,assign)NSInteger currentSex;

@property(nonatomic,strong)NSArray * vcTypeArray;

@property(nonatomic,assign)NSInteger is_order;

@end

@implementation EMOYuJianViewController

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}
-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self requestOrderType];

}
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.currentType=0;
    self.currentIndex=0;
    self.currentSex=2;
    self.view.backgroundColor=KClearColor;
    
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mycallbk")];
    imgView.contentMode = 2;
    [self.view addSubview:imgView];

    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.mas_equalTo(0);
    }];

    
    [self.view addSubview:self.scrollView];
    [self.scrollView addSubview:self.headView];
    [self.scrollView addSubview:self.pagedFlowView];
    [self.scrollView addSubview:self.bottomView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    
    self.bottomView.sd_layout
    .leftSpaceToView(self.scrollView, 32)
    .rightSpaceToView(self.scrollView, 32)
    .topSpaceToView(self.pagedFlowView, 46)
    .heightIs(56);
    
    [self.scrollView setupAutoContentSizeWithBottomView:self.bottomView bottomMargin:10];
    [self requestOrderType];

    [self.pagedFlowView reloadData];
}
- (void)requestOrderType
{
    WS(weakSelf);
    [EMONetWork emo_get:api_order_get_types param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            NSString * vcTypeStr =FORMAT(@"%@",response.data[@"types"]);

            if (!KStringIsNull(vcTypeStr))
            {
                weakSelf.vcTypeArray=[vcTypeStr componentsSeparatedByString:@","];
                [weakSelf requestYuJianList];
            }
        }
    }];
}
-(void)requestYuJianList
{
    WS(weakSelf);
    if (self.currentType>=self.vcTypeArray.count)
    {
        return;
    }
    NSDictionary * dict =@{@"meet_id":self.vcTypeArray[self.currentType],@"sex":@(self.currentSex)};
    [EMONetWork emo_get:api_order_get_dispatch_lists param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            NSArray * datas= [EMOYujianCardModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.listArray=[NSMutableArray arrayWithArray:datas];
            weakSelf.is_order =[response.data[@"is_order"] integerValue];

            if (!CheckArrayNull(weakSelf.listArray)) {
                weakSelf.bottomView.is_order=weakSelf.is_order;
                
                weakSelf.bottomView.cardModel=weakSelf.listArray.firstObject;

                [weakSelf.bottomView setHidden:NO];
            }else
            {
                [weakSelf.bottomView setHidden:YES];
            }

        }
        if (CheckArrayNull(weakSelf.listArray)) {
            [weakSelf showEmpty:@"空空如也"];
        }else{
            [weakSelf hiddenEmpty];
        }

        [weakSelf.pagedFlowView reloadData];
    }];

}

-(void)commitOrder
{
    WS(weakSelf);

    if (self.currentType>=self.vcTypeArray.count)
    {
        return;
    }

    EMOYujianCardModel * model =self.listArray[self.currentIndex];

    [[EMOHUDManager shareInstance] show];
    NSDictionary * dict =@{@"skill_id":self.vcTypeArray[self.currentType],@"sex":KIFISNULL(model.sex),@"meet_card_id":model.cardId,@"timbre_id":model.timbre_id};
    [EMONetWork emo_post:api_order_dispatch_order param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc){
            EMOChatMessage * message =[EMOChatMessage messageWithContent:IntToString(USER.info.user_id)];
            EMOChatMessageModel * messageModel=[EMOChatMessageModel new];
            messageModel.opt=@"TalkOrderNumRefresh";
            model.sex=IntToString(weakSelf.currentSex);
            messageModel.yujianModel=model;
            message.extra=[messageModel mj_JSONString];
            [EMOIMMSGProcess sendSuperMessage:message pushContent:@"" pushData:@"" success:^{
                
            }];

            NSString *orderIdStr =FORMAT(@"%@",response.data[@"order_id"]);
            EMOYuJianTalkViewController *talkVC =[EMOYuJianTalkViewController new];
            talkVC.currentTypeStr=weakSelf.currentType==0?@"心动连麦":@"挚爱连麦";
            talkVC.status=RCRTCCallStatus_Dialing;
            EMOOrderModel * orderModel=[EMOOrderModel new];
            orderModel.orderId=orderIdStr;
            orderModel.avatar=USER.info.avatar;
            orderModel.nickname=USER.info.nickname;
            orderModel.user_id=IntToString(USER.info.user_id);
            orderModel.play_avatar=model.card_url;
            orderModel.play_nickname=model.voice_name;

            talkVC.orderModel=orderModel;
            talkVC.isBoss=YES;
            [[EMOIMSDKManager shared] setInYJChatTalk:YES];

            [weakSelf.navigationController pushViewController:talkVC animated:YES];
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

#pragma mark NewPagedFlowView Delegate
- (CGSize)sizeForPageInFlowView:(NewPagedFlowView *)flowView {
    
    return CGSizeMake(KSCREEN_W - 100 ,(KSCREEN_W - 50)*1.2);
}

- (void)didSelectCell:(UIView *)subView withSubViewIndex:(NSInteger)subIndex {
    
    NSLog(@"点击了第%ld张图",(long)subIndex + 1);
    
}

- (void)didScrollToPage:(NSInteger)pageNumber inFlowView:(NewPagedFlowView *)flowView
{
    
    if (CheckArrayNull(self.listArray))
    {
        return;
    }
    if (pageNumber<=self.listArray.count-1)
    {
        PGIndexBannerSubiew * view =(PGIndexBannerSubiew *)[flowView.scrollView viewWithTag:pageNumber];
        if ([view isKindOfClass:[PGIndexBannerSubiew class]])
        {
            [view stopPlay];
        }
    }
    NSLog(@"ViewController 滚动到了第%ld页",pageNumber);
    self.currentIndex=pageNumber;
    EMOYujianCardModel * model =self.listArray[pageNumber];
    self.bottomView.is_order=self.is_order;
    
    self.bottomView.cardModel=model;

}

#pragma mark NewPagedFlowView Datasource
- (NSInteger)numberOfPagesInFlowView:(NewPagedFlowView *)flowView {
    
    return self.listArray.count;
    
}
- (PGIndexBannerSubiew *)flowView:(NewPagedFlowView *)flowView cellForPageAtIndex:(NSInteger)index{
    PGIndexBannerSubiew *bannerView = [flowView dequeueReusableCell];
    if (!bannerView) {
        bannerView = [[PGIndexBannerSubiew alloc] init];
        bannerView.tag = index;
//        bannerView.layer.cornerRadius = 13;
//        bannerView.layer.masksToBounds = YES;
    }
    bannerView.model=self.listArray[index];
    
    return bannerView;
}


#pragma mark - init 属性初始化
- (NewPagedFlowView *)pagedFlowView{
    if (!_pagedFlowView) {
        NewPagedFlowView *pageFlowView = [[NewPagedFlowView alloc] initWithFrame:CGRectMake(0,kNavHeight+20, KSCREEN_W, 540)];
        pageFlowView.delegate = self;
        pageFlowView.dataSource = self;
        pageFlowView.minimumPageAlpha = 0.1;
        pageFlowView.isCarousel = YES;
        pageFlowView.orientation = NewPagedFlowViewOrientationHorizontal;
        pageFlowView.isOpenAutoScroll = YES;
        pageFlowView.leftRightMargin = 40;
        pageFlowView.backgroundColor = UIColor.clearColor;
        _pagedFlowView = pageFlowView;
    }
    return _pagedFlowView;
}

- (EMOYuJianBottomView *)bottomView
{
    if (!_bottomView)
    {
        _bottomView=[EMOYuJianBottomView new];
        WS(weakSelf);
        _bottomView.tapActionBlock = ^{
            if (EMOLiveManager.shared.roomIdStr.length >0)
            {
                [EMOCommenMethods showAlertTitle:@"提 示" message:@"确定从当前房间退出吗" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{ } sureBlock:^{
                    [[EMOLiveManager shared] closeRoomActionsuc:^{
                        [weakSelf commitOrder];

                    }];
                }];
            }else
            {
                [weakSelf commitOrder];
            }
        };
    }
    return _bottomView;
}

- (EMOYuJianHeadView *)headView{
    if(!_headView){
        _headView=[[EMOYuJianHeadView alloc]initWithFrame:CGRectMake(0, kStatusBarHeight, KSCREEN_W, 48)];
        WS(weakSelf);

        _headView.loveChangeBlock = ^(NSInteger type) {
            [weakSelf.navigationController popViewControllerAnimated:YES];
        };
        _headView.sexChangeBlock = ^(NSInteger type) {
            
            [EMOCommenMethods showSheetViewWithTitle:@"选择声音性别" message:@"" cancelButtonTitle:@"取消" titleArray:@[@"全部",@"男",@"女"] cancelBlock:^{
                
            } sureBlock:^(UIAlertAction * _Nonnull action) {
                
                if ([action.title isEqualToString:@"全部"])
                {
                    weakSelf.currentSex=0;
                }else if ([action.title isEqualToString:@"男"])
                {
                    weakSelf.currentSex=1;
                }else
                {
                    weakSelf.currentSex=2;
                }
                [weakSelf requestYuJianList];
            }];
        };
    }
    return _headView;
}

- (UIScrollView *)scrollView{
    if(!_scrollView){
        _scrollView=UIScrollView.new;
        _scrollView.backgroundColor=KClearColor;
        //开启横向弹动效果
        _scrollView.alwaysBounceHorizontal = YES;
        //隐藏横向滚动条
        _scrollView.showsHorizontalScrollIndicator = NO;
        //隐藏竖向滚动条
        _scrollView.showsVerticalScrollIndicator = NO;
    }
    return _scrollView;
}
- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray=[NSMutableArray array];
    }
    return _listArray;
}

@end
