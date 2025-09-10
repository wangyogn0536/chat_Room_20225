//
//  NHomeHeaderView.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/8/29.
//

#import "NHomeHeaderView.h"
#import "EMOPartyHeadView.h"
#import "NewHomeCollectionViewCell.h"

@interface NHomeHeaderView () <UICollectionViewDelegate,UICollectionViewDataSource>
@property (weak, nonatomic) IBOutlet UIView *bannerView;
@property (nonatomic, strong) EMOPartyHeadView *headerView2;
@property (weak, nonatomic) IBOutlet UIView *roomBg;
@property (weak, nonatomic) IBOutlet UILabel *tipsLabel;

@property (weak, nonatomic) IBOutlet UIImageView *t1Img;
@property (weak, nonatomic) IBOutlet UIImageView *t2Img;
@property (weak, nonatomic) IBOutlet UIImageView *t3Img;
@property (weak, nonatomic) IBOutlet UIImageView *tag1;
@property (weak, nonatomic) IBOutlet UIImageView *tag2;
@property (weak, nonatomic) IBOutlet UIImageView *tag3;
@property (weak, nonatomic) IBOutlet UILabel *room1;
@property (weak, nonatomic) IBOutlet UILabel *room2;
@property (weak, nonatomic) IBOutlet UILabel *room3;
@property (weak, nonatomic) IBOutlet UIButton *hot1;
@property (weak, nonatomic) IBOutlet UIButton *hot2;
@property (weak, nonatomic) IBOutlet UIButton *hot3;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *hot_top;

@property (weak, nonatomic) IBOutlet UICollectionView *myCollectionView;

@end
@implementation NHomeHeaderView

- (void)awakeFromNib {
    [super awakeFromNib];
    
    // 初始化时配置 UI 组件
    [self setBannerviewUI];
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc] init];
    layout.scrollDirection = UICollectionViewScrollDirectionVertical;
    // 设置代理
    self.myCollectionView.delegate = self;
    self.myCollectionView.dataSource = self;
    [self.myCollectionView setCollectionViewLayout:layout];
    
    // 注册 cell
    UINib *cellNib = [UINib nibWithNibName:@"NewHomeCollectionViewCell" bundle:nil];
    [self.myCollectionView registerNib:cellNib forCellWithReuseIdentifier:@"NewHomeCollectionViewCell"];
//    self.t1Img addGestureRecognizer:
    
    // Do any additional setup after loading the view.
    self.t1Img .userInteractionEnabled = YES;
    self.t2Img .userInteractionEnabled = YES;
    self.t3Img .userInteractionEnabled = YES;

    [self.t1Img addTarget:self action:@selector(joinRoom1)];
    [self.t2Img addTarget:self action:@selector(joinRoom2)];
    [self.t3Img addTarget:self action:@selector(joinRoom3)];

}
- (void)joinRoom1{
    EMOHomeRoomModel * model = _topArray[0];
    if (self.joinRoomBlock) {
        self.joinRoomBlock(model);
    }
}
- (void)joinRoom2{
    EMOHomeRoomModel * model = _topArray[1];
    if (self.joinRoomBlock) {
        self.joinRoomBlock(model);
    }
}
- (void)joinRoom3{
    EMOHomeRoomModel * model = _topArray[2];
    if (self.joinRoomBlock) {
        self.joinRoomBlock(model);
    }
}
- (void)setBannerviewUI{
    if (!_headerView2) {
        _headerView2 = [[EMOPartyHeadView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W-32, 289)];
    }
    [self.bannerView  addSubview: self.headerView2];
    [self requestHomeBanner];
}

- (void)requestHomeBanner{

    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {

            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.headerView2.listArr = banners.mutableCopy;
        }
    }];
}

- (void)setTopArray:(NSMutableArray *)topArray{
    _topArray = topArray;
    if (topArray.count >= 3) {
        self.hot_top.constant = 249;
        self.roomBg.hidden = NO;
        self.tipsLabel.hidden = NO;
        for (int i = 0 ; i < 3; i++) {
            EMOHomeRoomModel * model = topArray[i];
            
            if (i == 0) {
                [self.t1Img sd_setImageWithURL:[NSURL URLWithString:model.cover_url]];
                self.room1.text = model.room_name;
                if (model.heat > 10000) {
                    int a = (int)(model.heat / 10000);
                    [self.hot1 setTitle:[NSString stringWithFormat:@" %dW",a] forState:UIControlStateNormal];
                }else{
                    [self.hot1 setTitle:[NSString stringWithFormat:@" %ld",model.heat] forState:UIControlStateNormal];
                }
                
            }
            if (i == 1) {
                [self.t2Img sd_setImageWithURL:[NSURL URLWithString:model.cover_url]];
                self.room2.text = model.room_name;
                if (model.heat > 10000) {
                    int a = (int)(model.heat / 10000);
                    [self.hot2 setTitle:[NSString stringWithFormat:@" %dW",a] forState:UIControlStateNormal];
                }else{
                    [self.hot2 setTitle:[NSString stringWithFormat:@" %ld",model.heat] forState:UIControlStateNormal];
                }
                
            }
            if (i == 2) {
                [self.t3Img sd_setImageWithURL:[NSURL URLWithString:model.cover_url]];
                self.room3.text = model.room_name;
                if (model.heat > 10000) {
                    int a = (int)(model.heat / 10000);
                    [self.hot3 setTitle:[NSString stringWithFormat:@" %dW",a] forState:UIControlStateNormal];
                }else{
                    [self.hot3 setTitle:[NSString stringWithFormat:@" %ld",model.heat] forState:UIControlStateNormal];
                }
                
            }
            
        }
    }else{
        self.hot_top.constant = 10;
        self.roomBg.hidden = YES;
        self.tipsLabel.hidden = YES;
    }
}
- (void)setDataArray:(NSMutableArray *)dataArray{
    _dataArray = dataArray;
    [self.myCollectionView reloadData];
    
}
// 数据源方法，返回 10 个 cell
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArray.count; // 确保返回 10 个 cell
}

// 配置每个 cell
- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    NewHomeCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"NewHomeCollectionViewCell" forIndexPath:indexPath];

    // 假设你的 cell 数据是一个简单的字符串，按实际需求修改
    cell.model = self.dataArray[indexPath.item];

    return cell;
}
// 处理 cell 点击事件
- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    // 获取被点击的 model
    EMOHomeRoomModel *selectedModel = self.dataArray[indexPath.item];

    // 打印出选择的房间信息（可以根据需求修改）
    NSLog(@"Selected room: %@", selectedModel.room_name);
    if (self.joinRoomBlock) {
        self.joinRoomBlock(selectedModel);
    }
//        [self joinRoom:selectedModel];
}

// MARK: - UICollectionViewDelegateFlowLayout (代理方法控制cell的布局)
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath {
    CGFloat collectionWidth = kScreenWidth - 32;
    CGFloat itemWidth = (collectionWidth - 9) / 2.0;  // 设置每个cell宽度
    return CGSizeMake(itemWidth, 161);  // 设置高度
}

// 设置每行之间的间隔
- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout minimumLineSpacingForSectionAtIndex:(NSInteger)section {
    return 10; // 行间距
}

// 设置每个cell之间的间隔
- (CGFloat)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout minimumInteritemSpacingForSectionAtIndex:(NSInteger)section {
    return 9;  // 中间间距
}
@end
