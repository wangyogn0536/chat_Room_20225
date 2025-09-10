//
//  EMOMessagChildViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOMessagChildViewController.h"

#import "EMOMessageListCell.h"

#import "EMOMessageHeadView.h"

#import "EMOMessageViewController.h"

#import "EMONotiListViewController.h"

@interface EMOMessagChildViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)EMOMessageHeadView * headView;

@property(nonatomic ,strong)NSMutableArray * orderList;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property (nonatomic, strong) RCConversation   * lastConvrsation;

/** <#statements#>  */
@property (nonatomic, assign) int    pageSize;

@property (nonatomic, assign) BOOL    isShow;

@property (nonatomic, assign) NSInteger  talkNum;

@property (nonatomic, strong) RCConversation   * systemConvrsation;
@property (nonatomic, strong) RCConversation   * systemOrderConvrsation;


@property (nonatomic, copy) NSArray   * titles;
@property (nonatomic, copy) NSArray   * images;

@property (nonatomic, strong) UIButton * searchBtn;

@property (nonatomic, strong) UIButton * rankingBtn;

@end

@implementation EMOMessagChildViewController

//- (UIView *)listView {
//    return self.view;
//}
- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    
    [self refreshHead];
    [self requestOrderNums];
    [self refreshNotiMessage];

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.fd_prefersNavigationBarHidden = YES;

    self.pageSize=20;
    self.talkNum=0;
    self.view.backgroundColor=FCOLOR(@"#FFFFFF");
    
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"home_1")];
    imgView.contentMode = UIViewContentModeScaleToFill;
    [self.view addSubview:imgView];

    imgView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    UILabel *titleLab = [UILabel labelWithText:@"消息" font:PFSCMedium(18) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    [self.view addSubview:titleLab];

    titleLab.sd_layout
    .leftSpaceToView(self.view, 15)
    .topSpaceToView(self.view, kStatusBarHeight)
    .heightIs(40)
    .widthIs(100);
    
    [self.view addSubview:self.searchBtn];
    
    [self.view addSubview:self.rankingBtn];
    self.rankingBtn.sd_layout
    .rightSpaceToView(self.view, 5)
    .centerYEqualToView(titleLab)
    .heightIs(40)
    .widthEqualToHeight();

    self.searchBtn.sd_layout
    .rightSpaceToView(self.rankingBtn, 0)
    .centerYEqualToView(titleLab)
    .heightIs(40)
    .widthEqualToHeight();

    [self.view addSubview:self.tableView];
    
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(kNavHeight, 0, 0, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }else {
        self.automaticallyAdjustsScrollViewInsets = NO;
    }
    CGFloat imgW =(KSCREEN_W-50)/3;
    CGFloat imgH =imgW*.602;

    self.headView =[[EMOMessageHeadView alloc]initWithFrame:CGRectMake(0, 0, KSCREEN_W, 105)];
    
    [self.tableView setTableHeaderView:self.headView];

    WS(weakSelf);
    self.headView.tapActionBlock = ^(NSString * _Nonnull opertionStr) {
        if ([opertionStr isEqualToString:@"订单消息"]) {
            if (weakSelf.systemOrderConvrsation) {
                [[RCCoreClient sharedCoreClient] clearMessagesUnreadStatus:ConversationType_SYSTEM targetId:weakSelf.systemOrderConvrsation.targetId];
            }
            EMONotiListViewController * notiVC =[EMONotiListViewController new];
            notiVC.titleStr=@"订单消息";
            notiVC.type=1;
            [weakSelf.navigationController pushViewController:notiVC animated:YES];
        }else if ([opertionStr isEqualToString:@"系统通知"])
        {
            if (weakSelf.systemConvrsation) {
                [[RCCoreClient sharedCoreClient] clearMessagesUnreadStatus:ConversationType_SYSTEM targetId:weakSelf.systemConvrsation.targetId];
            }

            EMONotiListViewController * notiVC =[EMONotiListViewController new];
            notiVC.titleStr=@"系统通知";
            notiVC.type=0;
            [weakSelf.navigationController pushViewController:notiVC animated:YES];

        }
        else
        {
            UIViewController *vc = [NSClassFromString(@"EMOUserRecomentViewController") new];
            vc.hidesBottomBarWhenPushed = YES;
            [weakSelf.navigationController pushViewController:vc animated:YES];
        }
    };
    [self requestOrderNums];

    [self refreshNotiMessage];
    [self EMOAddNotifiCationEvent];

}
- (void)buttonAction:(UIButton *)sender{
    if (sender.tag == 1) {
        [self deleteAction];
        EMOTabbarController *vc = (EMOTabbarController *)RootVC;
        [vc clearUnreadCount];
    }else if (sender.tag == 2){
        UIViewController *vc = [NSClassFromString(@"EMOSarchRoomViewController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];
    }
}

- (void)openWeChat:(NSString *)url
{
     [[UIApplication sharedApplication]openURL:URL(url) options:@{}completionHandler:^(BOOL  success) { }];
}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventChatClear) {
        [self deleteAction];
    }else if (event == EMOActionEventNewMessage) {
        [self refreshHead];
        [self requestOrderNums];
    }else if (event==EMOActionEventNewNotiMessage)
    {
        [self refreshNotiMessage];
    }
}

-(void)refreshNotiMessage
{
    NSArray * converList =[[RCCoreClient sharedCoreClient] getConversationList:@[@(ConversationType_SYSTEM)]];
        

    NSString * systemNoti =@"system";
    
    NSString * orderNoti =@"systemOrder";

    NSString *systemNotiPix =FORMAT(@"%@%@",USER.info.im_info.prefix,systemNoti);
    
    NSString *orderNotiPix =FORMAT(@"%@%@",USER.info.im_info.prefix,orderNoti);

    for (RCConversation * conver in converList)
    {
        if ([conver.senderUserId isEqualToString:systemNotiPix])
        {
            dispatch_async(dispatch_get_main_queue(), ^{
                self.systemConvrsation=conver;
                self.headView.systemNum=conver.unreadMessageCount;
//                NSTimeInterval timeInterval = conver.sentTime/1000;
//
//                NSString * timeText = [NSDate convertConversationTime:timeInterval];
//                self.headView.systemTime=timeText;
//                if ([conver.lastestMessage isMemberOfClass:[RCTextMessage class]]) {
//
//                    RCTextMessage * text =(RCTextMessage *)conver.latestMessage;
//                    self.headView.systemContext=text.content;
//                }

            });
        }else if ([conver.senderUserId isEqualToString:orderNotiPix])
        {
            dispatch_async(dispatch_get_main_queue(), ^{
                self.systemOrderConvrsation=conver;
                self.headView.systemOrderNum=conver.unreadMessageCount;
            });
        }
    }
}
-(void)refreshHead
{
    self.lastConvrsation=nil;
    [self refreshAction];
}
-(void)refreshFoot
{
    [self refreshAction];
}
-(void)requestOrderNums
{
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_get_orders_nums param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSString * orderNum =FORMAT(@"%@",response.data[@"nums"]);
            weakSelf.talkNum =orderNum.integerValue+USER.talkOrderNum;

        }else
        {
            weakSelf.talkNum =USER.talkOrderNum;
        }
        [weakSelf.tableView reloadData];
    }];
}

-(BOOL)isHavePeopleGuideSkill
{
    BOOL isHave=NO;
    for (EMOSkillModel * skill in USER.info.skill_info) {
        if ([skill isMemberOfClass:[EMOSkillModel class]]&&[skill.name isEqualToString:@"新人引导"])
        {
            isHave=YES;
            break;
        }
    }
    return isHave;
}
-(BOOL)isHaveOhterGuideSkill
{
    BOOL isHave=NO;
    for (EMOSkillModel * skill in USER.info.skill_info) {
        if ([skill isMemberOfClass:[EMOSkillModel class]]&&![skill.name isEqualToString:@"新人引导"])
        {
            isHave=YES;
            break;
        }
    }
    return isHave;
}

- (void)refreshAction{
    
    self.orderList=[NSMutableArray array];
//    if (!CheckArrayNull(USER.info.skill_info))
//    {
//        if ([self isHavePeopleGuideSkill])
//        {
//            EMOChatMessageModel * model =EMOChatMessageModel.new;
//            model.content=@"新用户推荐";
//            [self.orderList addObject:model];
//        }
//    }
    
    if (USER.info.show_center)
    {
        EMOChatMessageModel * model =EMOChatMessageModel.new;
        model.content=@"接单中心";
        [self.orderList addObject:model];
    }

    long long time =0;
    if (self.lastConvrsation)
    {
        time=self.lastConvrsation.sentTime;
    }
    
    NSArray * converList =[[RCIMClient sharedRCIMClient] getConversationList:@[@(ConversationType_PRIVATE)] count:self.pageSize startTime:time];
    
    if (time ==0)
    {
        [self.listArray removeAllObjects];
        [self.listArray addObjectsFromArray:self.orderList];
    }

    [self.listArray addObjectsFromArray:converList];

    if (!CheckArrayNull(converList))
    {
        self.lastConvrsation=converList.lastObject;
    }
    if (converList.count<self.pageSize)
    {
        [self.tableView.mj_footer endRefreshingWithNoMoreData];
    }
    [self.tableView.mj_header endRefreshing];
    [self.tableView.mj_footer endRefreshing];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tableView reloadData];
    });
    
}

// 清空消息
- (void)deleteAction{
    WS(weakSelf);
    for (id  converUser in self.listArray) {
        if ([converUser isMemberOfClass:[RCConversation class]])
        {
            RCConversation   * conversation =(RCConversation *)converUser;

            if (conversation.unreadMessageCount>0)
            {
                if ([[RCCoreClient sharedCoreClient] clearMessagesUnreadStatus:ConversationType_PRIVATE targetId:conversation.targetId]) {
                    conversation.unreadMessageCount=0;
                    dispatch_async(dispatch_get_main_queue(), ^{
                        [weakSelf.tableView reloadData];
                    });
                }
            }
        }
    }
    if (weakSelf.systemConvrsation) {
        [[RCCoreClient sharedCoreClient] clearMessagesUnreadStatus:ConversationType_SYSTEM targetId:weakSelf.systemConvrsation.targetId];
        dispatch_async(dispatch_get_main_queue(), ^{
            self.headView.systemNum=0;
        });

    }
    if (weakSelf.systemOrderConvrsation) {
        if([[RCCoreClient sharedCoreClient] clearMessagesUnreadStatus:ConversationType_SYSTEM targetId:weakSelf.systemOrderConvrsation.targetId])
        {
            dispatch_async(dispatch_get_main_queue(), ^{
                self.headView.systemOrderNum=0;
            });
        }
    }

    [self clearTalkNum];
    [self.tableView reloadData];

}
-(void)clearTalkNum
{
    WS(weakSelf);
    [EMONetWork emo_get:api_playwith_clear_orders_nums param:@{} succ:^(EMOResponse * _Nonnull response) {
        weakSelf.talkNum=0;
        USER.talkOrderNum=0;
        [weakSelf.tableView reloadData];
    }];
}


#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 80;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOMessageListCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOMessageListCellID forIndexPath:indexPath];
    cell.sd_indexPath=indexPath;
    
    if (!CheckArrayNull(self.listArray))
    {
        cell.contentModel=self.listArray[indexPath.row];

        id conentM=self.listArray[indexPath.row];
        if ([conentM isMemberOfClass:[EMOChatMessageModel class]])
        {
            EMOChatMessageModel * contentStr=(EMOChatMessageModel *)conentM;
            if ([contentStr.content isEqualToString:@"接单中心"])
            {
                cell.orderNum=self.talkNum;
            }

        }
    }

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    id conentM=self.listArray[indexPath.row];
    if ([conentM isMemberOfClass:[EMOChatMessageModel class]])
    {
        EMOChatMessageModel * contentStr=(EMOChatMessageModel *)conentM;
        if ([contentStr.content isEqualToString:@"新用户推荐"])
        {
            [self pushWithName:@"EMOUserRecomentViewController"];
        }else if ([contentStr.content isEqualToString:@"接单中心"])
        {
            [self pushWithName:@"EMOReveivingOrderViewController"];
        }
    }else if ([conentM isMemberOfClass:[RCConversation class]])
    {
        RCConversation *conversation = (RCConversation *)conentM;

        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id=conversation.targetId;
        singleChatVC.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:singleChatVC animated:YES];

    }
    
}
#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView
{
    return IMAGE(@"EMO_empty_img");
}
- (NSAttributedString *)descriptionForEmptyDataSet:(UIScrollView *)scrollView {
    NSString *text = @"空空如也";
    
    NSMutableParagraphStyle *paragraph = [NSMutableParagraphStyle new];
    paragraph.lineBreakMode = NSLineBreakByWordWrapping;
    paragraph.alignment = NSTextAlignmentCenter;
    
    NSDictionary *attributes = @{
        NSFontAttributeName:[UIFont systemFontOfSize:14.0f],
        NSForegroundColorAttributeName:[UIColor lightGrayColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}


#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate=self;
        _tableView.dataSource=self;
//        _tableView.emptyDataSetSource = self;
//        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOMessageListCell class] forCellReuseIdentifier:EMOMessageListCellID];
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf refreshHead];
        }];
        _tableView.mj_footer =[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            [weakSelf refreshFoot];
        }];
        UILongPressGestureRecognizer *longpress = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(pressAction:)];
        longpress.minimumPressDuration=.75;
        [self.tableView addGestureRecognizer:longpress];
    }
    return _tableView;
}

- (void)pressAction:(UILongPressGestureRecognizer *)longPressGesture
{
    NSIndexPath *currentIndexPath=nil;
    if (longPressGesture.state == UIGestureRecognizerStateBegan) {//手势开始
        CGPoint point = [longPressGesture locationInView:self.tableView];
        currentIndexPath = [self.tableView indexPathForRowAtPoint:point];
    }
    
    if (longPressGesture.minimumPressDuration >= .75)//手势结束
    {
        if (self.isShow)
        {
            return;
        }
        if (CheckArrayNull(self.listArray)) {
            return;
        }

        if (!currentIndexPath) {
            return;
        }
        id conentM=self.listArray[currentIndexPath.row];
        if (![conentM isMemberOfClass:[RCConversation class]])
        {
            return;
        }
        WS(weakSelf);
        RCConversation *converUser =self.listArray[currentIndexPath.row];
        NSArray * titles;
        if ([EMOIMMSGProcess getConversationTopStatus:ConversationType_PRIVATE targetId:converUser.targetId])
        {
            titles=@[@"取消置顶",@"删除"];
        }else
        {
            titles=@[@"置顶",@"删除"];
        }
        
        EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:titles cancelTitle:@"取消" selectedBlock:^(NSString *title) {
            weakSelf.isShow=NO;
            [weakSelf userAction:title indexPath:currentIndexPath];
        } cancelBlock:^{
            weakSelf.isShow=NO;

        }];
        optionsView.backgroundColor=FCOLOR(@"#242237");
        optionsView.color=FCOLOR(@"#ffffff");
        self.isShow=YES;
        [RootVC.view addSubview:optionsView];
    }
}

-(void)userAction:(NSString *)titleStr indexPath:(NSIndexPath *)path
{
    if (!path){
        return;
    }
    RCConversation *converUser =self.listArray[path.row];

    if ([titleStr isEqualToString:@"置顶"])
    {
        [EMOIMMSGProcess setConversationToTop:ConversationType_PRIVATE targetId:converUser.targetId isTop:YES];
        [self refreshHead];

    }else if ([titleStr isEqualToString:@"删除"])
    {
        [[RCCoreClient sharedCoreClient] removeConversation:converUser.conversationType targetId:converUser.targetId];

        [self.listArray removeObjectAtIndex:path.row];
        [self.tableView deleteRowsAtIndexPaths:@[path]
                                              withRowAnimation:UITableViewRowAnimationFade];
        EMO_NOTIFICATION_OBJ(EMOTabbarController.class, EMOActionEventNewMessage, @{});
    }else if ([titleStr isEqualToString:@"取消置顶"])
    {
        [EMOIMMSGProcess setConversationToTop:ConversationType_PRIVATE targetId:converUser.targetId isTop:NO];
        [self refreshHead];

    }
}

- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray=[NSMutableArray array];
    }
    return _listArray;
}
- (UIButton *)rankingBtn
{
    if (!_rankingBtn)
    {
        _rankingBtn= [UIButton buttonWithImage:@"myql"];
        
        [_rankingBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _rankingBtn.tag = 1;
    }
    return _rankingBtn;
}
- (UIButton *)searchBtn
{
    if (!_searchBtn)
    {
        _searchBtn= [UIButton buttonWithImage:@"mytj"];
        
        [_searchBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        _searchBtn.tag = 2;
    }
    return _searchBtn;
}


@end
