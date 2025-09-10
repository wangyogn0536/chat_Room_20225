//
//  EMOShopMainViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/4.
//

#import "EMOShopMainViewController.h"

#import "EMOShopMenuHeadReusableView.h"

#import "EMOShopTitleHeadReusableView.h"

#import "EMOShopGoodListCell.h"

#import "EMOShopBuyPopView.h"

@interface EMOShopMainViewController ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic ,strong)NSMutableArray * hotArray;

@property(nonatomic ,strong)NSMutableArray * newArray;

@property(nonatomic ,strong)NSMutableArray * bannerArray;


@end

@implementation EMOShopMainViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.navigationItem.title = @"个性商城";
    
    self.fd_prefersNavigationBarHidden = NO;

    self.view.backgroundColor = FCOLOR(@"#f0f0f0");
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"myhomebk")];
    imgView.contentMode = 2;
    [self.view addSubview:imgView];

    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.mas_equalTo(0);
    }];


    [self hbdbarShadowHidden];
    [self setRightNavigationItem];
    [self.view addSubview:self.collectionView];
    self.collectionView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));
    
    [self requestHomeBanner];

    [self getHotGoodsRequest];
}

- (void)getHotGoodsRequest{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_mine_decorate_index param:@{@"type":@(0)} succ:^(EMOResponse * _Nonnull response)
     {
        if (response.isSucc&&!CheckDictNull(response.data)){
            NSArray *tjDatas = [EMODecorateModel mj_objectArrayWithKeyValuesArray:response.data[@"tuijian_list"]];
            NSArray *hotDatas = [EMODecorateModel mj_objectArrayWithKeyValuesArray:response.data[@"hot_list"]];

            weakSelf.hotArray=[NSMutableArray arrayWithArray:hotDatas];
            
            weakSelf.newArray=[NSMutableArray arrayWithArray:tjDatas];

        }
        [weakSelf.collectionView.mj_header endRefreshing];

        [weakSelf.collectionView reloadData];

    }];
}


- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"4"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {
         
            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.bannerArray = [NSMutableArray arrayWithArray:banners];
            [weakSelf.collectionView reloadData];
        }
    }];
    
}

- (void)setRightNavigationItem{
    UIBarButtonItem * rightBtn = [[UIBarButtonItem alloc] init];
    UIView *view = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 49, 30)];
    UIButton *button = [UIButton buttonWithTitle:@"背包" titleColor:@"#333333" font:PFSCRegular(15)];
    button.frame = view.bounds;
    [button addTarget:self action:@selector(rightBarButtonItemClicked:) forControlEvents:UIControlEventTouchUpInside];
    [view addSubview:button];
    rightBtn.customView = view;
    self.navigationItem.rightBarButtonItem = rightBtn;
}
-(void)rightBarButtonItemClicked:(UIButton *)sender
{
    [self pushWithName:@"EMOMineBoxViewController"];
}
#pragma mark CollectionDataSource

-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    if (section==0)
    {
//        return CGSizeMake(KSCREEN_W, 300);
        return CGSizeMake(KSCREEN_W, 180);
    }
    return CGSizeMake(KSCREEN_W, 40);
}
-(UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath
{
    UICollectionReusableView * reusableView=nil;

    if (kind==UICollectionElementKindSectionHeader)
    {
        if (indexPath.section==0)
        {
            EMOShopMenuHeadReusableView * headView = (EMOShopMenuHeadReusableView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"menuHeader" forIndexPath:indexPath];
            WS(weakSelf);
            headView.selectActionBlock = ^(NSInteger index) {
                NSArray * array =@[@"麦位框",@"进场秀",@"座驾"];

                [weakSelf pushWithName:@"EMOShopCategaryViewController" params:@{@"titleStr":array[index],@"type":@(index)}];
            };
            headView.listArr=self.bannerArray.mutableCopy;
            reusableView=headView;
        }else
        {
            EMOShopTitleHeadReusableView * headView = (EMOShopTitleHeadReusableView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"titleHeader" forIndexPath:indexPath];
            reusableView=headView;            
        }
    }

    return reusableView;
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOShopGoodListCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOShopGoodListCell" forIndexPath:indexPath];
    if (indexPath.section==0)
    {
        if (!CheckArrayNull(self.newArray)) {
            cell.dataModel=self.newArray[indexPath.item];
        }
    }else
    {
        if (!CheckArrayNull(self.hotArray)) {
            cell.dataModel=self.hotArray[indexPath.item];
        }
    }
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (section==0)
    {
        return self.newArray.count;

    }
    return self.hotArray.count;
}
-(NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    return 2;
}


- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{

    NSLog(@"_____index___%ld",indexPath.item);
    EMODecorateModel *goodsModel;
    
    if (indexPath.section==0)
    {
        goodsModel =self.newArray[indexPath.item];
    }else
    {
        goodsModel =self.hotArray[indexPath.item];
    }
    if (goodsModel.kind!=0)
    {
        HUD(goodsModel.get_readme);
        return;
    }
    EMOShopBuyPopView *buyView = [[EMOShopBuyPopView alloc]initWithFrame:RootVC.view.bounds goodsModel:goodsModel];
    buyView.contentStr=KIFISNULL(goodsModel.msgContent);
    [RootVC.view addSubview:buyView];
    [buyView startAnimation];
    WS(weakSelf);
    buyView.reracherBlock = ^{
        [weakSelf pushWithName:@"EMOMainWalletVC"];
    };
    buyView.buyActionBlock = ^(EMODecoratePriceModel * _Nonnull selectM) {
        NSString *detailStr = FORMAT(@"您将购买[%@]有效期%zd天，是否继续？",goodsModel.name,selectM.time);
        [EMOCommenMethods showAlertTitle:@"购买提示" message:detailStr cancelButtonTitle:@"取消" sureButtonTitle:@"确认购买" cancelBlock:^{} sureBlock:^{
            [[EMOHUDManager shareInstance] show];

            [EMONetWork emo_post:api_decorate_buy param:@{@"dress_id":@(goodsModel.dress_id),@"time":@(selectM.time),@"num":@(1)} succ:^(EMOResponse * _Nonnull response) {
                [[EMOHUDManager shareInstance] hide];

                if (response.isSucc)
                {
                    [EMOCommenMethods showAlertTitle:@"提示" message:FORMAT(@"您已成功购买了 %@ 赶紧穿戴上吧~",goodsModel.name) cancelButtonTitle:@"" sureButtonTitle:@"去装扮" cancelBlock:^{} sureBlock:^{
                        [weakSelf pushWithName:@"EMOMineBoxViewController"];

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

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        CGFloat imgW =((KSCREEN_W-60))/3;
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(imgW, 160);
        layout.minimumLineSpacing=13;
        layout.minimumInteritemSpacing=13;
        layout.sectionInset = UIEdgeInsetsMake(0, 15, 0, 15);

        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        
        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, CGFLOAT_MIN) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.pagingEnabled = NO;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMOShopGoodListCell class] forCellWithReuseIdentifier:@"EMOShopGoodListCell"];
        [_collectionView registerClass:[EMOShopMenuHeadReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"menuHeader"];
        [_collectionView registerClass:[EMOShopTitleHeadReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"titleHeader"];
        WS(weakSelf);
        _collectionView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf requestHomeBanner];

            [weakSelf getHotGoodsRequest];
        }];

    }
    return _collectionView;
}

- (NSMutableArray *)newArray
{
    if (!_newArray)
    {
        _newArray=[NSMutableArray array];
    }
    return _newArray;
}
- (NSMutableArray *)hotArray
{
    if (!_hotArray)
    {
        _hotArray=[NSMutableArray array];
    }
    return _hotArray;
}
- (NSMutableArray *)bannerArray
{
    if (!_bannerArray)
    {
        _bannerArray=[NSMutableArray array];
    }
    return _bannerArray;
}


@end
