//
//  EMOMineController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOMineController.h"
#import "EMOMineHeaderReusableView.h"
#import "EMOMineController+EMOMine.h"
#import "EMOPurchaseTool.h"

#import "EMOMineRoomCell.h"
#import "EMOMineAccountCell.h"
#import "EMOMineSkillCell.h"
#import "EMOMineMenuCell.h"


@interface EMOMineController ()<UICollectionViewDelegate,UICollectionViewDataSource>

/* collect view **/
@property (nonatomic, strong) UICollectionView   * collectionView;

@property (nonatomic, strong) NSArray   * listArray;

/** 个人信息详情  */
@property (nonatomic, strong) EMOUserInfoModel   * infoModel;
@property (nonatomic, strong) EMOUserBindModel   * bindModel;

@property(nonatomic,strong)NSString * jbString;

@property(nonatomic,strong)NSString * syString;

@end

@implementation EMOMineController


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.listArray=@[@"skill",@"menu"];

//    self.listArray=@[@"room",@"account",@"skill",@"menu"];
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"home_1")];
    imgView.contentMode = 2;
    [self.view addSubview:imgView];

    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.left.right.bottom.mas_equalTo(0);
    }];
//    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(kStatusBarHeight);
    }];
    self.view.backgroundColor = KClearColor;
        
    //获取单例
//    EMOPurchaseTool *IAPTool = [EMOPurchaseTool defaultTool];
//    NSArray *datas = @[
//        @"10",
//        @"11",
//        @"12"
//    ];
//    //向苹果询问哪些商品能够购买
//    [IAPTool requestProductsWithProductArray:datas];
}
#pragma mark network

- (void)requestUserInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_user_info param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            weakSelf.infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            
            if (weakSelf.infoModel) {
                USER.info.avatar   = weakSelf.infoModel.avatar;
                USER.info.nickname = weakSelf.infoModel.nickname;
                USER.info.sex      = weakSelf.infoModel.sex;
                USER.info.skill_info      = weakSelf.infoModel.skill_info.mutableCopy;
                USER.info.nofity_yujian=weakSelf.infoModel.nofity_yujian;
                USER.info.show_center=weakSelf.infoModel.show_center;
                USER.info.transfer_status=weakSelf.infoModel.transfer_status;

            }
            [EMOAccountModel saveUerInfo:[USER.info mj_keyValues]];
            
            [weakSelf.collectionView reloadData];
            
        }
        [weakSelf.collectionView.mj_header endRefreshing];
    }];
}

- (void)getUserBindCheck{
    WS(weakSelf);

    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];
            USER.info.is_real_name      = weakSelf.bindModel.is_real_name;
            [EMOAccountModel saveUerInfo:[USER.info mj_keyValues]];
            [weakSelf.collectionView reloadData];
        }
    }];
    
}


- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.syString = FORMAT(@"%.2f",[response.data[@"diamond"] floatValue]);
            NSInteger coin = [response.data[@"coin"] integerValue];
            weakSelf.jbString = IntToString(coin);
            [weakSelf.collectionView reloadData];

        }
        [weakSelf.collectionView.mj_header endRefreshing];

    }];
    
}


- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self requestUserInfo];
    [self getWalletRequest];
    
    [self getUserBindCheck];
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
        
    //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {

    NSString * indenti=self.listArray[indexPath.item];
    if ([indenti isEqualToString:@"room"])
    {
        EMOMineRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineRoomCell" forIndexPath:indexPath];
        
        return cell;

    }else if ([indenti isEqualToString:@"account"])
    {
        EMOMineAccountCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineAccountCell" forIndexPath:indexPath];
//        cell.jbString=self.jbString;
        cell.syString=self.jbString;
        cell.jbString=self.syString;

        return cell;

    }else if ([indenti isEqualToString:@"skill"])
    {
        EMOMineSkillCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineSkillCell" forIndexPath:indexPath];
        cell.isSkillAuth=USER.info.show_center;

        return cell;

    }else if ([indenti isEqualToString:@"menu"])
    {
        EMOMineMenuCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineMenuCell" forIndexPath:indexPath];
        cell.bindModel=self.bindModel;
        return cell;
    }
    
    UICollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"UICollectionViewCell" forIndexPath:indexPath];
    return cell;
}


- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    
    return self.listArray.count;
    
}
// UICollectionView 布局方法：为每个 item 设置大小
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath
{
    NSString * indenti=self.listArray[indexPath.item];
    if ([indenti isEqualToString:@"room"])
    {
        return CGSizeMake(KSCREEN_W, 173);
    }else if ([indenti isEqualToString:@"account"])
    {
        return CGSizeMake(KSCREEN_W, 74);
    }else if ([indenti isEqualToString:@"skill"])
    {
        if (USER.info.show_center)
        {
            return CGSizeMake(KSCREEN_W, 100);
        }
        return CGSizeMake(KSCREEN_W, 50);

    }else if ([indenti isEqualToString:@"menu"])
    {
        return CGSizeMake(KSCREEN_W, 245);
    }
    return CGSizeMake(KSCREEN_W, CGFLOAT_MIN);

}

- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath {
   // 判断当前需要的是 header 还是其他类型的补充视图
   if([kind isEqualToString:UICollectionElementKindSectionHeader]){
       
       // 创建并返回头部视图
       EMOMineHeaderReusableView * headView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header" forIndexPath:indexPath];
       
       // 如果用户信息模型存在，绑定到视图上
       if (self.infoModel) {
           headView.model = self.infoModel;
       }
       
       return headView;
   }
   
   // 如果没有匹配的类型，则返回 nil
   return nil;
}

// UICollectionView 布局方法：为每个 section 的 header 设置大小
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section{

    return CGSizeMake(KSCREEN_W, 311);
}
// UICollectionView 代理方法：当用户点击某个 item 时调用
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
//    NSDictionary *dict = self.dataArr[indexPath.row];
//
//    [self didSelectItemAtIndexTitle:dict[@"title"]];
    
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 8; // 行间距
        layout.minimumInteritemSpacing = 0; //

        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.contentInset = UIEdgeInsetsMake(0, 0, 150, 0);
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMOMineRoomCell class] forCellWithReuseIdentifier:@"EMOMineRoomCell"];
        [_collectionView registerClass:[EMOMineAccountCell class] forCellWithReuseIdentifier:@"EMOMineAccountCell"];
        [_collectionView registerClass:[EMOMineSkillCell class] forCellWithReuseIdentifier:@"EMOMineSkillCell"];
        [_collectionView registerClass:[EMOMineMenuCell class] forCellWithReuseIdentifier:@"EMOMineMenuCell"];
        [_collectionView registerClass:[UICollectionViewCell class] forCellWithReuseIdentifier:@"UICollectionViewCell"];
        
        [_collectionView registerNib:[UINib nibWithNibName:@"EMOMineHeaderReusableView" bundle:nil] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header"];
        _collectionView.showsVerticalScrollIndicator = NO;
        WS(weakSelf);
        _collectionView.mj_header=[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf requestUserInfo];
            [weakSelf getWalletRequest];

        }];
        [self.view addSubview:_collectionView];

    }
    return _collectionView;
}


@end
