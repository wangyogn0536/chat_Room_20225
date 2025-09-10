//
//  EMOWheatListView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOWheatListView.h"
#import "EMOScanGiftViewCell.h"

@interface EMOWheatListView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * selectArr;
/** <#statements#>  */
@property (nonatomic, strong) UICollectionView   * collectView;
/** 全选  */
@property (nonatomic, strong) UIButton   * allBtn;

@end

@implementation EMOWheatListView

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
        titleLab.text = @"请选择触发二维码的麦位 (可多选)";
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
        
        _allBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(10) title:@"全选"];
        _allBtn.backgroundColor = FCOLOR(@"#D9D9D9");
        _allBtn.yy_radius = 10;
        [_allBtn addTarget:self action:@selector(allChooseAction) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:_allBtn];
        
        [_allBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-20);
            make.size.mas_equalTo(SIZE(40, 20));
            make.centerY.mas_equalTo(titleLab);
        }];
        
        self.dataArr = @[
            @{
                @"name":@"房主麦位",
                @"wheat":@"0"
            },
            @{
                @"name":@"1号麦位",
                @"wheat":@"1"
            },
            @{
                @"name":@"2号麦位(贵宾位)",
                @"wheat":@"2"
            },
            @{
                @"name":@"3号麦位",
                @"wheat":@"3"
            },
            @{
                @"name":@"4号麦位",
                @"wheat":@"4"
            },
            @{
                @"name":@"5号麦位",
                @"wheat":@"5"
            },
            @{
                @"name":@"6号麦位",
                @"wheat":@"6"
            },
            @{
                @"name":@"7号麦位",
                @"wheat":@"7"
            },
            @{
                @"name":@"8号麦位",
                @"wheat":@"8"
            },
        
        ].mutableCopy;
        
        self.selectArr = @[].mutableCopy;
        
        [collectView reloadData];
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:15];
        

    }
    return self;
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOScanGiftViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOScanGiftViewCell" forIndexPath:indexPath];
    
    NSDictionary *dict = self.dataArr[indexPath.row];
    
    cell.dict = dict;
    
    if ([self.selectArr containsObject:dict]) {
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
    
    EMOBaseModel *model = self.dataArr[indexPath.row];
    
    if ([self.selectArr containsObject:model]) {
        
        [self.selectArr removeObject:model];
        
    }else{
        
        [self.selectArr addObject:model];
        
    }
    
    [collectionView reloadData];
    
    if (self.selectArr.count != 8) {
        
        _allBtn.backgroundColor = FCOLOR(@"#D9D9D9");
        
    }else{
        
        _allBtn.backgroundColor = FCOLOR(@"#8886FF");
        
    }
    
}

- (void)allChooseAction{
    
    if (self.selectArr.count == 8) {
        
        [self.selectArr removeAllObjects];
        [self.collectView reloadData];

        _allBtn.backgroundColor = FCOLOR(@"#D9D9D9");
        
        return;
    }
    
    for (NSDictionary *dict in self.dataArr) {
        
        if (![self.selectArr containsObject:dict]) {

            [self.selectArr addObject:dict];
            
        }
        
    }
    
    [self.collectView reloadData];
    _allBtn.backgroundColor = FCOLOR(@"#8886FF");

}

- (void)submitClickAction{
    
    if (self.selectArr.count == 0) {
        HUD(@"请选择麦位");
        return;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:obj:index:)]) {
        [self.delegate _viewSelect:self obj:self.selectArr index:1];
    }
    
    if (self.selectArr.count > 0) {
        [self closeView];
    }else{
        HUD(@"请选择麦位");
    }
}

@end
