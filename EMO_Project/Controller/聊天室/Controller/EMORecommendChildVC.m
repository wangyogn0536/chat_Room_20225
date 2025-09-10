//
//  EMORecommendChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecommendChildVC.h"

#import "EMORecommentCollectCell.h"
#import "EMORemBannerCollectCell.h"
#import "EMORemListCollectCell.h"

#import "UICollectionViewPPLayout.h"

@interface EMORecommendChildVC ()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,UICollectionViewPPLayoutDeleaget>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property(nonatomic ,strong)NSMutableArray * bannerArray;

@property(nonatomic ,strong)UICollectionViewFlowLayout *listLayout;

@property(nonatomic ,strong)UICollectionViewPPLayout *menuLayout;

@property (nonatomic, copy) void(^listScrollViewDidScroll)(UIScrollView *scrollView);

@property(nonatomic ,assign)BOOL isList;

@end

@implementation EMORecommendChildVC

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}
- (void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    self.isList=[EMOAPPTool homeListStyle];

}
- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=KClearColor;
    self.isList=[EMOAPPTool homeListStyle];

    [self.view addSubview:self.collectionView];
    self.collectionView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));

    if (self.type==100)
    {
        [self requestHotRoomList];
    }else
    {
        [self requestRoomList];
    }
    
    [self EMOAddNotifiCationEvent];

}


- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param
{
    if (event==EMOActionEventHomeListChange)
    {
        self.isList=[EMOAPPTool homeListStyle];
        
        [self changeListStyle];
    }
}

-(void)changeListStyle
{
    if (self.isList)
    {
        self.collectionView.collectionViewLayout=self.listLayout;
    }else
    {
        self.collectionView.collectionViewLayout=self.menuLayout;
    }
    [self.collectionView reloadData];
}
- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.bannerArray=[NSMutableArray arrayWithArray:banners];
            
            [weakSelf changeListStyle];
        }
    }];
}

-(void)requestRoomList
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    self.isList=[EMOAPPTool homeListStyle];

    [EMONetWork emo_get:api_room_channel_room param:@{@"page":@(self.page),@"channel_id":KIFISNULL(self.model.channleId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }
            NSMutableArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (datas.count == 0) {
                [weakSelf.collectionView.mj_footer endRefreshingWithNoMoreData];
            }else
            {
                for (EMOHomeRoomModel * model in datas)
                {
                    model.tempPeople=[NSArray arrayWithArray:[weakSelf setNormalData]];
                }
            }
            
            [weakSelf.listArray addObjectsFromArray:datas];
        }

        [weakSelf.collectionView.mj_header endRefreshing];
        [weakSelf.collectionView.mj_footer endRefreshing];
        [weakSelf.collectionView reloadData];
        [[EMOHUDManager shareInstance] hide];
        [weakSelf requestHomeBanner];

    }];
}

- (void)requestHotRoomList{
    

    NSDictionary *dict = @{@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }
            NSMutableArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (datas.count == 0) {
                [weakSelf.collectionView.mj_footer endRefreshingWithNoMoreData];
            }else
            {
                for (EMOHomeRoomModel * model in datas)
                {
                    model.tempPeople=[NSArray arrayWithArray:[weakSelf setNormalData]];
                }
            }
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        
        [weakSelf.collectionView.mj_header endRefreshing];
        [weakSelf.collectionView.mj_footer endRefreshing];
        [weakSelf.collectionView reloadData];
        [[EMOHUDManager shareInstance] hide];
        [weakSelf requestHomeBanner];
    }];
}
-(NSMutableArray *)setNormalData
{
    NSMutableArray * tempArr =[NSMutableArray array];
    
    for (int a=0; a<5; a++)
    {
        NSInteger index = arc4random()%60;

        NSString * imgStr =FORMAT(@"image%d",index+1);
        
        if ([tempArr containsObject:imgStr])
        {
            if (index<=58)
            {
                imgStr =FORMAT(@"image%d",index+2);
            }else
            {
                imgStr =FORMAT(@"image%d",index-10);
            }
        }
        [tempArr addObject:imgStr];
    }
    return tempArr;
}

#pragma mark - UIScrollViewDelegate
- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    !self.listScrollViewDidScroll ? : self.listScrollViewDidScroll(scrollView);
}

#pragma mark - GKPageListViewDelegate

- (UIScrollView *)listScrollView {
    return self.collectionView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView * _Nonnull))callback {
    self.listScrollViewDidScroll = callback;
}

- (CGFloat)waterFallLayout:(UICollectionViewPPLayout *)waterFallLayout heightForItemAtIndexPath:(NSUInteger)indexPath itemWidth:(CGFloat)itemWidth
{
    if (self.isList)
    {
        return 96;
    }else
    {
        if (indexPath==1)
        {
            return 86;
        }
        return 178;
    }
}
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    if (self.isList)
    {
        EMORemListCollectCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMORemListCollectCell" forIndexPath:indexPath];

        if (!CheckArrayNull(self.listArray))
        {
            cell.dataModel=self.listArray[indexPath.item];
        }
        return cell;
    }else
    {
        if (indexPath.item==1)
        {
            EMORemBannerCollectCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMORemBannerCollectCell" forIndexPath:indexPath];
            if (!CheckArrayNull(self.listArray))
            {
                cell.listArr=self.bannerArray;
            }
            return cell;

        }else
        {
            EMORecommentCollectCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMORecommentCollectCell" forIndexPath:indexPath];
            if (!CheckArrayNull(self.listArray))
            {
                EMOHomeRoomModel *model;

                if (indexPath.item>1)
                {
                    model=self.listArray[indexPath.item-1];
                }else if (indexPath.item==0)
                {
                    model=self.listArray[indexPath.item];
                }

                cell.dataModel=model;
            }
            return cell;
        }
    }
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    
    if (self.isList)
    {
        return self.listArray.count;
    }else
    {
        if (!CheckArrayNull(self.listArray))
        {
            return self.listArray.count+1;
        }
        return self.listArray.count;
    }

}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOHomeRoomModel *model;
    
    if (self.isList)
    {
        model=self.listArray[indexPath.item];
        
    }else
    {
        if (indexPath.item==1)
        {
            return;
        }else
        {
            if (indexPath.item>1)
            {
                model=self.listArray[indexPath.item-1];
            }else if (indexPath.item==0)
            {
                model=self.listArray[indexPath.item];
            }
        }
        
    }
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.room_id)]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
    }

}

#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return KClearColor;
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
        NSForegroundColorAttributeName:[UIColor whiteColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}

#pragma mark - lazy
- (UICollectionViewFlowLayout *)listLayout
{
    if (!_listLayout)
    {
        _listLayout= [[UICollectionViewFlowLayout alloc]init];
        _listLayout.minimumLineSpacing = 0; // 行间距
        _listLayout.minimumInteritemSpacing = 0; //
        _listLayout.itemSize = SIZE(KSCREEN_W, 96);
        _listLayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        _listLayout.sectionInset=UIEdgeInsetsMake(0, 0, 0, 0);
    }
    return _listLayout;
}
- (UICollectionViewPPLayout *)menuLayout
{
    if (!_menuLayout)
    {
        _menuLayout=[[UICollectionViewPPLayout alloc]init];
        _menuLayout.delegate=self;
    }
    return _menuLayout;
}
- (UICollectionView *)collectionView{
    if (!_collectionView) {
        self.isList=[EMOAPPTool homeListStyle];

        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, CGFLOAT_MIN) collectionViewLayout:self.isList?self.listLayout:self.menuLayout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.emptyDataSetSource = self;
        _collectionView.emptyDataSetDelegate = self;

        _collectionView.pagingEnabled = NO;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMORecommentCollectCell class] forCellWithReuseIdentifier:@"EMORecommentCollectCell"];
        [_collectionView registerClass:[EMORemBannerCollectCell class] forCellWithReuseIdentifier:@"EMORemBannerCollectCell"];
        [_collectionView registerClass:[EMORemListCollectCell class] forCellWithReuseIdentifier:@"EMORemListCollectCell"];
        WS(weakSelf);
        _collectionView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            if (weakSelf.type==100)
            {
                [weakSelf requestHotRoomList];
            }else
            {
                [weakSelf requestRoomList];
            }
        }];
        _collectionView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            if (weakSelf.type==100)
            {
                [weakSelf requestHotRoomList];
            }else
            {
                [weakSelf requestRoomList];
            }
        }];

    }
    return _collectionView;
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
