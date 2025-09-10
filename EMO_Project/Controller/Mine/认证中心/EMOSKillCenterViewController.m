//
//  EMOSKillCenterViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOSKillCenterViewController.h"

#import "EMOSkillCenterCollectionCell.h"

#import "EMOSkillModel.h"

#import "EMOSkillStatusViewController.h"

#import "EMOUserAuthPopView.h"

@interface EMOSKillCenterViewController ()<UICollectionViewDataSource,UICollectionViewDelegate>

@property(nonatomic, strong) UICollectionView * collectionView;

@property(nonatomic, strong) NSMutableArray * listArray;

@end

@implementation EMOSKillCenterViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];

}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
    [self requestSkillList];
}
-(void)initUI
{
    self.title=@"认证小助手";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    self.fd_prefersNavigationBarHidden=NO;
    [self.view addSubview:self.collectionView];
    
    self.collectionView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 0, kSafeBottomSpace, 0));
}

-(void)requestSkillList
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_verify_verify_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc)
        {
            NSMutableArray *datas = [EMOSkillModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.listArray=[NSMutableArray arrayWithArray:datas];
            [weakSelf.collectionView reloadData];

        }
        [[EMOHUDManager shareInstance] hide];

    }];
}

-(void)requestSKillStatus:(EMOSkillModel *)model
{
    WS(weakSelf);
    [EMONetWork emo_post:api_verify_skill_status param:@{@"skill_id":KIFISNULL(model.skillId),@"skill_category_id":KIFISNULL(model.skill_category_id)
} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc)
        {
            if (response.data&&!CheckDictNull(response.data))
            {
                [self pushWithName:@"EMOSkillStatusViewController" params:@{@"skillid":KIFISNULL(model.skillId),@"skillcategoryid":KIFISNULL(model.skill_category_id),@"titleStr":KIFISNULL(model.name)}];
            }else
            {
                [weakSelf jumpVCWith:model];
            }
        }
    }];
}
-(void)jumpVCWith:(EMOSkillModel *)selectM
{
    if ([selectM.name isEqualToString:@"新人引导"])
    {
        [self pushWithName:@"EMOUserGuideViewController" params:@{@"model":selectM}];
    }else
    {
        [self pushWithName:@"EMOYuJianSkillViewController" params:@{@"model":selectM,@"titleStr":KIFISNULL(selectM.name)}];
    }
}

#pragma mark----collectionViewDelegate
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {

    EMOSkillModel *model = self.listArray[section];
    return model.childrens.count;
        
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return self.listArray.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    EMOSkillCenterCollectionCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOSkillCenterCollectionCell" forIndexPath:indexPath];
    
    EMOSkillModel *model = self.listArray[indexPath.section];

    cell.model=model.childrens[indexPath.item];
    return cell;
}

// 返回Header/Footer内容
- (UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath {
    
    if ([kind isEqualToString:UICollectionElementKindSectionHeader]) {          // Header视图
        // 从复用队列中获取HooterView
        UICollectionReusableView *headerView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"MyHeader" forIndexPath:indexPath];
        // 设置HooterView
        headerView.backgroundColor = [UIColor whiteColor];
        
        for (UIView * view in headerView.subviews)
        {
            [view removeFromSuperview];
        }
        
        EMOSkillModel *model = self.listArray[indexPath.section];

        UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        titleLab.text=model.name;
        titleLab.frame=CGRectMake(0, 15, 120, 23);
        [headerView addSubview:titleLab];
        return headerView;
        
    }
    return nil;
}
// 返回Header的尺寸大小
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout*)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section {
    
    return CGSizeMake(KSCREEN_W, 48);
}
-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (USER.info.is_real_name!=1)
    {
        EMOUserAuthPopView *authView = [[EMOUserAuthPopView alloc]initWithFrame:RootVC.view.bounds];
        [RootVC.view addSubview:authView];
        [authView startAnimation];
        return;
    }

    EMOSkillModel *model = self.listArray[indexPath.section];
    EMOSkillModel *selectModel =model.childrens[indexPath.item];
    selectModel.skill_category_id=model.skillId;
    [self requestSKillStatus:selectModel];

}


- (NSString *)dencode:(NSString *)base64String
{
    NSData *data = [[NSData alloc]initWithBase64EncodedString:base64String options:NSDataBase64DecodingIgnoreUnknownCharacters];
    NSString *string = [[NSString alloc]initWithData:data encoding:NSUTF8StringEncoding];
    return string;
}


#pragma mark lazy

- (UICollectionView *)collectionView {
    if (!_collectionView) {
        UICollectionViewFlowLayout *flowLayout = [[UICollectionViewFlowLayout alloc] init];
        CGFloat width =(KSCREEN_W-50)/3;
        flowLayout.itemSize = CGSizeMake(width, width*.924+28);
        flowLayout.scrollDirection = UICollectionViewScrollDirectionVertical;
        flowLayout.minimumLineSpacing = 10;
        flowLayout.minimumInteritemSpacing = 10;
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:flowLayout];
        _collectionView.backgroundColor=[UIColor whiteColor];
        _collectionView.contentInset = UIEdgeInsetsMake(0, 15, 0, 15);
        _collectionView.showsHorizontalScrollIndicator = NO;
        [_collectionView registerClass:[EMOSkillCenterCollectionCell class] forCellWithReuseIdentifier:@"EMOSkillCenterCollectionCell"];
        [_collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"MyHeader"];

        _collectionView.dataSource = self;
        _collectionView.delegate = self;
    }
    return _collectionView;
}

- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray =[NSMutableArray array];
    }
    return _listArray;
}
@end
