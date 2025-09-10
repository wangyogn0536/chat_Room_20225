//
//  EMOUserDetailController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOUserDetailController.h"
#import "EMOEditUserInfoVC.h"
#import "EMOReportController.h"

@interface EMOUserDetailController ()<JXCategoryViewDelegate,JXPagerViewDelegate>

/* <#statements#> **/
@property (nonatomic, assign) NSInteger    selectIndex;
/** <#statements#>  */
@property (nonatomic, strong) UIView   * sectionView;

@end

@implementation EMOUserDetailController

- (UIView *)sectionView{
    if (!_sectionView) {
        _sectionView = [UIView new];
        _sectionView.backgroundColor = UIColor.whiteColor;
        _sectionView.frame = FRAME(0,0 , KSCREEN_W, 44);
        [self.view addSubview:_sectionView];
    }
    return _sectionView;
}
-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self getUserDetailRequest];

}
- (void)viewDidLoad {
    [super viewDidLoad];
        
    self.userGiftsView.user_id = self.user_id;

    [self.dataArr addObject:self.userInfoView];
    [self.dataArr addObject:self.userGiftsView];

    [self.sectionView addSubview:self.titleView];
    self.titleView.listContainer = (id<JXCategoryViewListContainer>)self.pagingView.listContainerView;
    [self.editBtn addTarget:self action:@selector(editAction) forControlEvents:UIControlEventTouchUpInside];
    
    [self.naviView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.mas_equalTo(0);
        make.height.mas_equalTo(kStatusBarHeight + 44);
    }];
    
    self.otherView.hidden = YES;
    self.editBtn.hidden = YES;
    
    
    if (_user_id != USER.info.user_id) {
        self.naviView.rightBtn.hidden = NO;
        [self.naviView.rightBtn addTarget:self action:@selector(rightAction) forControlEvents:UIControlEventTouchUpInside];
    }else{
        self.naviView.rightBtn.hidden = YES;
    }
    
    [self EMOAddNotifiCationEvent];

    self.naviView.titleLab.text = @"";

}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventDeleteDaynmic) {
        
//        [self.dynamicView headerRefreshAction];
        
    }
}

- (void)rightAction{
    
    NSMutableArray *titles = @[].mutableCopy;
    if (self.infoModel.is_black) {
        [titles addObject:@"移出黑名单"];
    }else{
        [titles addObject:@"拉黑"];
    }
    [titles addObject:@"举报"];
    
    WeakSelf
    EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
        
        [weakSelf action:title];
        
    } cancelBlock:^{ }];
    
    [self.view addSubview:optionsView];
    
    
}

- (void)action:(NSString *)title{
    if ([title isEqualToString:@"移出黑名单"]) {
        [self removeBlackRequest];
    }else if ([title isEqualToString:@"拉黑"]){
        WS(weakSelf);
        [EMOCommenMethods showAlertTitle:@"提示" message:@"加入黑名单后，你将不再收到对方消息也无法关注对方，并且你们相互看不到对方所有动态" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
            [weakSelf joinBlackRequest];
        }];

    }else if ([title isEqualToString:@"举报"]){
        EMOReportController *vc = EMOReportController.new;
        vc.titleStr = @"举报";
        [self.navigationController pushViewController:vc animated:YES];
    }
    
    
}

- (void)removeBlackRequest{
    
    [EMOHUDManager.shareInstance show];

    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.user_id];
    WS(weakSelf);

    [[RCCoreClient sharedCoreClient] removeFromBlacklist:rcUserIdStr success:^{
        [EMOHUDManager.shareInstance hide];
        weakSelf.infoModel.is_black=0;

        HUD(@"移除黑名单成功");
    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

    }];
}

- (void)joinBlackRequest{
    WS(weakSelf);
    [EMOHUDManager.shareInstance show];

    NSString * rcUserIdStr =[EMOAPPTool chatUserID:self.user_id];

    [[RCCoreClient sharedCoreClient] addToBlacklist:rcUserIdStr success:^{
        [EMOHUDManager.shareInstance hide];
        weakSelf.infoModel.is_black=1;

        [[RCCoreClient sharedCoreClient] removeConversation:ConversationType_PRIVATE targetId:rcUserIdStr];
        if (weakSelf.infoModel.is_follow)
        {
            [weakSelf changeUserFollow];
        }
        HUD(@"加入黑名单成功");
    } error:^(RCErrorCode status) {
        [EMOHUDManager.shareInstance hide];

    }];
    
}

-(void)changeUserFollow
{
    WS(weakSelf);

    [EMONetWork emo_post:api_follower_operate param:@{@"user_id":@(self.infoModel.user_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
        weakSelf.infoModel.is_follow = [response.data[@"is_follow"] boolValue];
        }
    }];

}

- (void)editAction{
    EMOEditUserInfoVC *vc = [[EMOEditUserInfoVC alloc]init];
    [self.navigationController pushViewController:vc animated:YES];
}

- (UIView *)tableHeaderViewInPagerView:(JXPagerView *)pagerView{
    return self.headerView;
}

- (NSUInteger)tableHeaderViewHeightInPagerView:(JXPagerView *)pagerView{
    if (self.infoModel&&!CheckArrayNull(self.infoModel.skill_info))
    {
        if (self.infoModel.user_id == USER.info.user_id)
        {
            return 427;
        }
        return 427+160;
    }
    return 427;
}

- (NSUInteger)heightForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return 44;
}

- (UIView *)viewForPinSectionHeaderInPagerView:(JXPagerView *)pagerView {
    return self.sectionView;
}

- (NSInteger)numberOfListsInPagerView:(JXPagerView *)pagerView {
    return self.dataArr.count;
}

- (id<JXPagerViewListViewDelegate>)pagerView:(JXPagerView *)pagerView initListAtIndex:(NSInteger)index {
    return self.dataArr[index];
}

- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index {
    self.selectIndex = index;
}

// 列表滑动
- (void)pagerView:(JXPagerView *)pagerView mainTableViewDidScroll:(UIScrollView *)scrollView{
    
    CGFloat offsety = scrollView.contentOffset.y;
    
    [self.naviView mainTableViewDidScrollOffset:offsety];
    if (offsety>kNavHeight) {
        self.naviView.rightBtn.selected = YES;
    }else{
        self.naviView.rightBtn.selected = NO;
    }
}


- (void)getUserDetailRequest{
    WS(weakSelf);

    [EMONetWork emo_get:api_user_homepage param:@{@"user_id":@(self.user_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            EMOUserInfoModel *infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            weakSelf.headerView.infoModel = infoModel;
            weakSelf.userInfoView.infoModel = infoModel;
            
            if (infoModel.user_id == USER.info.user_id) {
                weakSelf.otherView.hidden = YES;
                weakSelf.editBtn.hidden = NO;
            }else{
                weakSelf.otherView.hidden = NO ;
                weakSelf.editBtn.hidden = YES;
            }
            
            weakSelf.infoModel = infoModel;
            
            NSString * rcUserIdStr =[EMOAPPTool chatUserID:weakSelf.user_id];
            [[RCCoreClient sharedCoreClient] getBlacklistStatus:rcUserIdStr success:^(int bizStatus) {
                
                if (bizStatus==0)
                {
                    weakSelf.infoModel.is_black=1;
                }else
                {
                    weakSelf.infoModel.is_black=0;
                }
            } error:^(RCErrorCode status) {
                
            }];

            weakSelf.focuBtn.selected = infoModel.is_follow;
            
            weakSelf.naviView.titleLab.text = infoModel.nickname;
            [weakSelf.pagingView reloadData];
        }
    }];
    
}

@end
