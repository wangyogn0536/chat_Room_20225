//
//  EMONobleChildController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMONobleChildController.h"
#import "EMONobleVipItemCell.h"
#import "EMONobleIconReusableView.h"

#import "EMONobleBuyView.h"
#import "EMONobleBottomView.h"


@interface EMONobleChildController ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, strong) UICollectionView   * collectionView;

@property (nonatomic, strong) EMONobleBottomView   * bottomView;

@property (nonatomic, assign) CGFloat    item_h;

@end

@implementation EMONobleChildController

- (UIView *)listView{
    return self.view;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(KSCREEN_W-30, self.item_h);
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.backgroundColor = UIColor.clearColor;
    }
    return _collectionView;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    self.view.backgroundColor = UIColor.clearColor;
    
    NSInteger index = self.model.privilege_list.count / 3;
    NSInteger row   = self.model.privilege_list.count % 3 > 0? 1 : 0;
    
    NSInteger col = index + row;
    self.item_h = 37 + 105*col + 13;
    
    [self.view addSubview:self.bottomView];
    [self.bottomView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.height.mas_equalTo(83+kSafeBottomSpace);
    }];

    [self.view addSubview:self.collectionView];
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(0);
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.bottom.mas_equalTo(self.bottomView.mas_top).offset(0);
    }];

    [self.collectionView registerNib:[UINib nibWithNibName:@"EMONobleVipItemCell" bundle:nil] forCellWithReuseIdentifier:@"EMONobleVipItemCell"];
    [_collectionView registerClass:[EMONobleIconReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"EMONobleIconReusableView"];

    self.bottomView.model=self.model;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    EMONobleVipItemCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMONobleVipItemCell" forIndexPath:indexPath];
    
//    cell.privilege_id = self.model.privilege_id;
    cell.privilege = self.model.privilege_list;
    
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return 1;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(KSCREEN_W-30, 220);
}

- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath{
    if ([kind isEqualToString:@"UICollectionElementKindSectionHeader"]) {
        
        EMONobleIconReusableView *header = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"EMONobleIconReusableView" forIndexPath:indexPath];
        
        header.model = self.model;
        
        return header;
    }
    
    return UICollectionReusableView.new;
    
}



- (EMONobleBottomView *)bottomView
{
    if (!_bottomView)
    {
        _bottomView=[EMONobleBottomView new];
        WS(weakSelf);
        _bottomView.buyBlock = ^{
            EMONobleBuyView *buyView = [[EMONobleBuyView alloc]initWithFrame:RootVC.view.bounds goodsModel:weakSelf.model];

            [RootVC.view addSubview:buyView];
            [buyView startAnimation];
            
            buyView.reracherBlock = ^{
                [weakSelf pushWithName:@"EMOMainWalletVC"];
            };
            buyView.buyActionBlock = ^{
                [weakSelf buyNoble];
            };
        };
    }
    return _bottomView;
}

-(void)buyNoble
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_post:api_noble_buy param:@{@"noble_id":self.model.nobleId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            if (!weakSelf.model.is_buy) {
                weakSelf.model.is_buy=1;
            }
            weakSelf.bottomView.model=weakSelf.model;
            [EMOCommenMethods showAlertTitle:@"提示" message:@"您已成功购买" cancelButtonTitle:@"" sureButtonTitle:@"确定" cancelBlock:^{} sureBlock:^{
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMORYActionEventShopNobleUpdate, @{@"iconStr":KIFISNULL(weakSelf.model.icon_url)});

            }];

        }else
        {
            [EMOCommenMethods showAlertTitle:@"提示" message:@"购买失败请重新购买" cancelButtonTitle:@"取消" sureButtonTitle:@"重新购买" cancelBlock:^{} sureBlock:^{
            }];
        }
    }];

}

@end
