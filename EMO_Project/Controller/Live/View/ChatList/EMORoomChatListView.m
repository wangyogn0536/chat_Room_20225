//
//  EMORoomChatListView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/2.
//

#import "EMORoomChatListView.h"
#import "EMOMessageListCell.h"
#import "EMORoomSingleView.h"

@interface EMORoomChatListView ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UITableView   * tbView;

@property (nonatomic, strong) NSTimer *timer;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    pageSize;


/** 未读条数  */
@property (nonatomic, assign) NSInteger    strangerCount;

/** <#statements#>  */
@property (nonatomic, copy) NSArray   * userIDArr;

/** <#statements#>  */
@property (nonatomic, copy) NSArray   * titles;
@property (nonatomic, copy) NSArray   * images;

@property(nonatomic ,strong)EMORoomSingleView * singleView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property (nonatomic, strong) RCConversation   * lastConvrsation;


@end

@implementation EMORoomChatListView

- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]init];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = UITableViewAutomaticDimension;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor whiteColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [self.mainView addSubview:tbView];
        _tbView = tbView;
    }
    return _tbView;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(360 + kTabBottomHeight);
            make.height.mas_equalTo(360 + kTabBottomHeight);
        }];

        [self.tbView registerClass:[EMOMessageListCell class] forCellReuseIdentifier:EMOMessageListCellID];
        [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(12.5);
        }];
        
        self.pageSize=20;
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:10];
        
    }
    return self;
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

- (void)refreshAction{
    
    long long time =0;
    if (self.lastConvrsation)
    {
        time=self.lastConvrsation.sentTime;
    }
    
    NSArray * converList =[[RCIMClient sharedRCIMClient] getConversationList:@[@(ConversationType_PRIVATE)] count:self.pageSize startTime:time];
    
    if (time ==0)
    {
        [self.listArray removeAllObjects];
    }

    [self.listArray addObjectsFromArray:converList];

    if (!CheckArrayNull(converList))
    {
        self.lastConvrsation=converList.lastObject;
    }
    if (converList.count<self.pageSize)
    {
        [self.tbView.mj_footer endRefreshingWithNoMoreData];
    }
    [self.tbView.mj_header endRefreshing];
    [self.tbView.mj_footer endRefreshing];
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tbView reloadData];
    });
    
}


// 清空消息
- (void)deleteAction{
    
    for (RCConversation *converUser in self.dataArr) {
        [EMOIMMSGProcess deleteMessages:ConversationType_PRIVATE targetId:converUser.targetId success:^{
            
        }];

    }
    [self.tbView reloadData];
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
    return 70;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOMessageListCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOMessageListCellID forIndexPath:indexPath];
    cell.sd_indexPath=indexPath;
    
    if (!CheckArrayNull(self.listArray))
    {
        cell.contentModel=self.listArray[indexPath.row];
    }

    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;

}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 0.01;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if (_singleView) {
        [_singleView removeFromSuperview];
        _singleView = nil;
    }
    
    RCConversation *conversation = self.listArray[indexPath.row];
    RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:conversation.targetId];

    EMORoomSingleView *singleView = [[EMORoomSingleView alloc]initWithFrame:EMOCommenMethods.currentVC.view.bounds user_id:conversation.targetId name:userInfo.name];
    [EMOCommenMethods.currentVC.view addSubview:singleView];
    [singleView startAnimation];
    _singleView = singleView;

    [self closeView];
}


- (void)startAnimation{
    
    [super startAnimation];
        
    [self refreshHead];
    EMOTabbarController *vc = (EMOTabbarController *)RootVC;
    [vc getTotalUnreadMessageCount];
    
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
