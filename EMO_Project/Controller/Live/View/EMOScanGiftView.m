//
//  EMOScanGiftView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOScanGiftView.h"
#import "EMOScanGiftViewCell.h"

@interface EMOScanGiftView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;
@property (nonatomic, strong) UICollectionView   * collectView;

@end

@implementation EMOScanGiftView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.backgroundColor = [FCOLOR(@"#040404") colorWithAlphaComponent:0.2];
        self.mainView.backgroundColor = FCOLOR(@"#ffffff");
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(350 + kTabBottomHeight);
            make.height.mas_equalTo(350 + kTabBottomHeight);
        }];
        
        UILabel *titleLab = [UILabel labelWithFont:PFSCBold(15) textColor:@"#141414" textAlignment:0];
        titleLab.text = @"请选择触发二维码的礼物";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.top.mas_equalTo(15);
            make.height.mas_equalTo(25);
        }];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 10;
        layout.minimumInteritemSpacing = 10;
        layout.itemSize = SIZE((KSCREEN_W - 50)/2, 36);
        
        UICollectionView *collectView = [[UICollectionView alloc]initWithFrame:FRAME(0, 50, KSCREEN_W, 60) collectionViewLayout:layout];
        collectView.contentInset = UIEdgeInsetsMake(0, 20, 0, 20);
        collectView.delegate = self;
        collectView.dataSource = self;
        collectView.backgroundColor = UIColor.whiteColor;
        [self.mainView addSubview:collectView];
        _collectView = collectView;
        
        [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(50);
            make.bottom.mas_equalTo(-kTabBottomHeight - 76);
        }];
        
        [collectView registerNib:[UINib nibWithNibName:@"EMOScanGiftViewCell" bundle:nil] forCellWithReuseIdentifier:@"EMOScanGiftViewCell"];
        
        UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(16) title:@"确定"];
        submitBtn.backgroundColor = FCOLOR(@"#8886FF");
        submitBtn.yy_radius = 23;
        [submitBtn addTarget:self action:@selector(submitClickAction) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:submitBtn];
        
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(240, 46));
            make.bottom.mas_equalTo(-kTabBottomHeight-20);
            make.centerX.mas_equalTo(0);
        }];
        
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:15];
        
        self.selectIndex = -1;
        
        [self getGiftsRequest];
    }
    return self;
}

- (void)getGiftsRequest{
    WS(weakSelf);
    [EMONetWork emo_post:api_room_gift_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSArray *datas = [EMOGiftModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            [weakSelf.dataArr addObjectsFromArray:datas];
            
            [weakSelf.collectView reloadData];
        }
    }];
    
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOScanGiftViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOScanGiftViewCell" forIndexPath:indexPath];
    
    cell.model = self.dataArr[indexPath.row];
    
    if (self.selectIndex == indexPath.row) {
        cell.titleLab.textColor = UIColor.whiteColor;
        cell.titleLab.backgroundColor = FCOLOR(@"#8886FF");
    }else{
        cell.titleLab.textColor = FCOLOR(@"#141414");
        cell.titleLab.backgroundColor = FCOLOR(@"#ECECEC");
    }
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    self.selectIndex = indexPath.row;
    
    [collectionView reloadData];
    
}

- (void)submitClickAction{
    
    if (self.selectIndex == -1) {
        HUD(@"请选择礼物");
        return;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:obj:index:)]) {
        [self.delegate _viewSelect:self obj:self.dataArr[self.selectIndex] index:0];
    }
    
    if (self.selectIndex == -1) {
        HUD(@"请选择礼物");
        return;
    }
    
    [self closeView];
}

@end
