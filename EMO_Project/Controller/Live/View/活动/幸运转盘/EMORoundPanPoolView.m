//
//  EMORoundPanPoolView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import "EMORoundPanPoolView.h"
#import "EMORoundPanPoolCell.h"

@interface EMORoundPanPoolView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UITableView   * tbView;
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, strong) UICollectionView   * collectView;

@property (nonatomic, strong) UILabel   * tadayXHLab;
@property (nonatomic, strong) UILabel   * tadayCCLab;
@property (nonatomic, strong) UILabel   * tadayBLLab;

@end
@implementation EMORoundPanPoolView

- (instancetype)init
{
    self = [super init];
    if (self) {
                
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;

        self.frame = FRAME((KSCREEN_W-325)/2, (KSCREEN_H - 554) / 2 + 30, 325, 554);
        
        UIImageView *backView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_chou_pan_23")];
        backView.userInteractionEnabled = YES;
        [self addSubview:backView];
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_room_img_77"];
        [closeBtn addTarget:self action:@selector(closeAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];

        
        [backView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.left.bottom.mas_equalTo(0);
        }];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-5);
            make.top.mas_equalTo(15);
        }];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(325 / 3, 135);
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        
        UICollectionView *collectView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collectView.delegate = self;
        collectView.dataSource = self;
        collectView.backgroundColor = UIColor.clearColor;
        collectView.showsVerticalScrollIndicator = NO;
        collectView.showsHorizontalScrollIndicator = NO;
        [self addSubview:collectView];
        [collectView registerNib:[UINib nibWithNibName:@"EMORoundPanPoolCell" bundle:nil] forCellWithReuseIdentifier:@"EMORoundPanPoolCell"];
        _collectView = collectView;
        
        [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(50);
        }];
     
        
       [self requestLotteryInfo];
   }
   return self;
}

- (void)requestLotteryInfo{
    WS(weakSelf);
   [EMONetWork emo_get:api_egg_info param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
       if (response.isSucc&&!CheckDictNull(response.data)){

           weakSelf.dataArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
           
           [weakSelf.collectView reloadData];
       }
   }];
   
}

- (void)closeAction{
    [self dismiss];
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMORoundPanPoolCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMORoundPanPoolCell" forIndexPath:indexPath];
    
    cell.model = self.dataArr[indexPath.row];

    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}
@end
