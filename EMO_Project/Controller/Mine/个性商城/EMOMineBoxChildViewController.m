//
//  EMOMineBoxChildViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/6.
//

#import "EMOMineBoxChildViewController.h"

#import "EMOMineDecorateBoxCell.h"

#import "EMOBoxShowHeadReusableView.h"

#import "EMOShopBuyBottomView.h"

#import "EMOShopBuyPopView.h"


@interface EMOMineBoxChildViewController ()<UICollectionViewDelegate,UICollectionViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,EMOBaseViewDelegate>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property (nonatomic, assign) NSInteger    selectIndex;

@property (nonatomic, strong) EMOShopBuyBottomView   * bottomView;

@end

@implementation EMOMineBoxChildViewController

#pragma mark - JXCategoryListContentViewDelegate
- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor=KClearColor;
    _selectIndex = -1;

    self.bottomView.sd_layout
    .leftSpaceToView(self.view, 0)
    .rightSpaceToView(self.view, 0)
    .bottomEqualToView(self.view)
    .heightIs(0);

    [self.view addSubview:self.collectionView];
    self.collectionView.sd_layout
    .leftSpaceToView(self.view, 0)
    .rightSpaceToView(self.view, 0)
    .topSpaceToView(self.view, 0)
    .bottomSpaceToView(self.bottomView, 0);

    WS(weakSelf);
    self.bottomView.boxUserActionBlock = ^(NSString * _Nonnull titleStr, NSInteger selectType) {
        if (selectType==1)
        {
            [weakSelf buyDecorate];
        }else
        {
            if ([titleStr isEqualToString:@"取消穿戴"])
            {
                [weakSelf cancleDecorete];
            }else
            {
                [weakSelf userDecorete];
            }
        }
    };
    [self requestGoodsList];
}
-(void)userDecorete
{
    if (self.selectIndex<0||self.selectIndex>=self.listArray.count)
    {
        return;
    }

    EMODecorateModel *model = self.listArray[self.selectIndex];

    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_post:api_decorate_use param:@{@"dress_id":@(model.dress_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc){
            
            [weakSelf requestGoodsList];
            weakSelf.bottomView.hidden = YES;
            weakSelf.bottomView.sd_resetLayout
            .leftSpaceToView(weakSelf.view, 0)
            .rightSpaceToView(weakSelf.view, 0)
            .bottomEqualToView(weakSelf.view)
            .heightIs(0);

            HUD(@"穿戴成功");
            if (EMOLiveManager.shared.roomIdStr.length >0)
            {
                NSDictionary * dict =@{@"model":model,@"isUse":@(1)};

                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventShopAvatarUpdate, dict);
            }

        }
        [[EMOHUDManager shareInstance] hide];

    }];

}
-(void)cancleDecorete
{
    if (self.selectIndex<0||self.selectIndex>=self.listArray.count)
    {
        return;
    }
    EMODecorateModel *model = self.listArray[self.selectIndex];

    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_post:api_decorate_cancel param:@{@"dress_id":@(model.dress_id)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc){
            if (EMOLiveManager.shared.roomIdStr.length >0)
            {
                NSDictionary * dict =@{@"model":model,@"isUse":@(0)};
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventShopAvatarUpdate, dict);
            }

            [weakSelf requestGoodsList];

            weakSelf.bottomView.hidden = YES;
            weakSelf.bottomView.sd_resetLayout
            .leftSpaceToView(weakSelf.view, 0)
            .rightSpaceToView(weakSelf.view, 0)
            .bottomEqualToView(weakSelf.view)
            .heightIs(0);
        }
        [[EMOHUDManager shareInstance] hide];
    }];


}
-(void)requestGoodsList
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_decorate_my param:@{@"type":@(self.index),@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }

            NSArray *datas = [EMODecorateModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (datas.count == 0) {
                [weakSelf.collectionView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        
        weakSelf.selectIndex =[weakSelf getCurrentSelectIndex];
        if (weakSelf.selectIndex>=0)
        {
            weakSelf.bottomView.hidden = NO;
            weakSelf.bottomView.sd_resetLayout
            .leftSpaceToView(weakSelf.view, 0)
            .rightSpaceToView(weakSelf.view, 0)
            .bottomEqualToView(weakSelf.view)
            .heightIs(kSafeBottomSpace+80);
            
            EMODecorateModel *model = weakSelf.listArray[weakSelf.selectIndex];

            [weakSelf.bottomView setChooseAction:model];
            
            NSDictionary * dict =@{@"model":model,@"index":@(weakSelf.index)};
            EMO_NOTIFICATION_OBJ(EMOBoxShowHeadReusableView.class, EMORYActionEventShopBoxShowNoti, dict);
        }
        [weakSelf.collectionView.mj_header endRefreshing];
        [weakSelf.collectionView.mj_footer endRefreshing];
        [weakSelf.collectionView reloadData];
        [[EMOHUDManager shareInstance] hide];

    }];
}
-(NSInteger)getCurrentSelectIndex
{
    __block NSInteger select =-1;
    [self.listArray enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        EMODecorateModel * model =(EMODecorateModel *)obj;
        if (model.is_use)
        {
            select =idx;
            *stop=YES;

        }
    }];
    return select;

}

- (void)buyDecorate
{
    NSLog(@"buy");
    
    EMODecorateModel *goodsModel =self.listArray[self.selectIndex];
    
    EMOShopBuyPopView *buyView = [[EMOShopBuyPopView alloc]initWithFrame:RootVC.view.bounds goodsModel:goodsModel];
    [RootVC.view addSubview:buyView];
    [buyView startAnimation];
    WS(weakSelf);
    buyView.reracherBlock = ^{
        [weakSelf pushWithName:@"EMOMainWalletVC"];
    };
    buyView.buyActionBlock = ^(EMODecoratePriceModel * _Nonnull selectM) {
        NSString *detailStr = FORMAT(@"您将续费[%@]有效期%zd天，是否继续？",goodsModel.name,selectM.time);
        [EMOCommenMethods showAlertTitle:@"购买提示" message:detailStr cancelButtonTitle:@"取消" sureButtonTitle:@"确认购买" cancelBlock:^{} sureBlock:^{
            [[EMOHUDManager shareInstance] show];

            [EMONetWork emo_post:api_decorate_buy param:@{@"dress_id":@(goodsModel.dress_id),@"time":@(selectM.time),@"num":@(1)} succ:^(EMOResponse * _Nonnull response) {
                [[EMOHUDManager shareInstance] hide];

                if (response.isSucc)
                {
                    [EMOCommenMethods showAlertTitle:@"提示" message:FORMAT(@"您已成功购买了 %@ 赶紧穿戴上吧~",goodsModel.name) cancelButtonTitle:@"" sureButtonTitle:@"去装扮" cancelBlock:^{} sureBlock:^{

                    }];

                }else
                {
                    [EMOCommenMethods showAlertTitle:@"提示" message:@"购买失败请重新购买" cancelButtonTitle:@"取消" sureButtonTitle:@"重新购买" cancelBlock:^{} sureBlock:^{
                    }];
                }
            }];
        }];
    };

}


-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(KSCREEN_W, 162);
}
-(UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath
{
    UICollectionReusableView * reusableView=nil;

    if (kind==UICollectionElementKindSectionHeader)
    {
        EMOBoxShowHeadReusableView * headView = (EMOBoxShowHeadReusableView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"titleHeader" forIndexPath:indexPath];
        headView.type=self.index;
        reusableView=headView;
    }

    return reusableView;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOMineDecorateBoxCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineDecorateBoxCell" forIndexPath:indexPath];
    cell.selectIndex = indexPath.row == _selectIndex;
    if (!CheckArrayNull(self.listArray))
    {
        cell.dataModel=self.listArray[indexPath.item];
    }
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.listArray.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    _selectIndex = indexPath.row;
    

    [collectionView reloadData];
    
    EMODecorateModel *model = self.listArray[indexPath.row];

    [self.bottomView setChooseAction:model];
    
    NSDictionary * dict =@{@"model":model,@"index":@(self.index)};
    EMO_NOTIFICATION_OBJ(EMOBoxShowHeadReusableView.class, EMORYActionEventShopBoxShowNoti, dict);
    
    if (model.kind!=0)
    {
        HUD(model.get_readme);
        self.bottomView.hidden = YES;
        self.bottomView.sd_resetLayout
        .leftSpaceToView(self.view, 0)
        .rightSpaceToView(self.view, 0)
        .bottomEqualToView(self.view)
        .heightIs(CGFLOAT_MIN);

    }else{
        self.bottomView.hidden = NO;
        self.bottomView.sd_resetLayout
        .leftSpaceToView(self.view, 0)
        .rightSpaceToView(self.view, 0)
        .bottomEqualToView(self.view)
        .heightIs(kSafeBottomSpace+80);

    }

    
}

#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}
- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView
{
    return -162;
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

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        CGFloat imgW =((KSCREEN_W-60))/3;
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(imgW, 150);
        layout.minimumLineSpacing=13;
        layout.minimumInteritemSpacing=13;
        layout.sectionInset = UIEdgeInsetsMake(0, 15, 0, 15);

        layout.scrollDirection = UICollectionViewScrollDirectionVertical;

        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, CGFLOAT_MIN) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.emptyDataSetSource = self;
        _collectionView.emptyDataSetDelegate = self;

        _collectionView.pagingEnabled = NO;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMOMineDecorateBoxCell class] forCellWithReuseIdentifier:@"EMOMineDecorateBoxCell"];
        [_collectionView registerClass:[EMOBoxShowHeadReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"titleHeader"];

        
        WS(weakSelf);
        _collectionView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestGoodsList];
        }];
        _collectionView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf requestGoodsList];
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
- (EMOShopBuyBottomView *)bottomView{
    if (!_bottomView) {
        _bottomView = [[EMOShopBuyBottomView alloc]initType:YES];
        _bottomView.hidden = YES;
        [self.view addSubview:_bottomView];
    }
    return _bottomView;
}

@end
