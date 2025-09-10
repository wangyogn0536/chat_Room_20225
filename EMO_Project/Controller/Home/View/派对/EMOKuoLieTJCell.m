//
//  EMOKuoLieTJCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOKuoLieTJCell.h"

#import "EMOKLTJCollectionViewCell.h"

@interface EMOKuoLieTJCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic,strong)UIImageView * bgImgView;

@end

@implementation EMOKuoLieTJCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.bgImgView];
    [self.bgImgView addSubview:self.collectionView];
}

- (void)setDataArray:(NSArray *)dataArray
{
    _dataArray=dataArray;
    
    if (CheckArrayNull(dataArray))
    {
        self.bgImgView.sd_resetLayout
        .leftSpaceToView(self.contentView,15)
        .rightSpaceToView(self.contentView, 15)
        .topEqualToView(self.contentView)
        .heightIs(CGFLOAT_MIN);

        self.collectionView.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .bottomSpaceToView(self.bgImgView,0)
        .rightEqualToView(self.bgImgView)
        .heightIs(CGFLOAT_MIN);
        [self setupAutoHeightWithBottomView:self.bgImgView bottomMargin:0];

    }else
    {
        self.bgImgView.sd_resetLayout
        .leftSpaceToView(self.contentView,15)
        .rightSpaceToView(self.contentView, 15)
        .topSpaceToView(self.contentView, 10)
        .heightIs((KSCREEN_W-30)*.609);

        self.collectionView.sd_resetLayout
        .leftSpaceToView(self.bgImgView,10)
        .rightSpaceToView(self.bgImgView, 10)
        .bottomSpaceToView(self.bgImgView,10)
        .heightIs((KSCREEN_W-30)*.464);
        
        [self.collectionView reloadData];
        [self setupAutoHeightWithBottomView:self.bgImgView bottomMargin:5];
    }
    

}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOKLTJCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOKLTJCollectionViewCell" forIndexPath:indexPath];
    cell.dataModel=[EMOBaseModel new];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return _dataArray.count;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{

    NSLog(@"_____index___%ld",indexPath.item);
//    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
//
//
//        [self.delegate _tableviewSelect:nil index:0];
//    }
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        CGFloat imgW =((KSCREEN_W-30)*.464-10)/2;
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 5; // 行间距
        layout.minimumInteritemSpacing = 5; //
        layout.itemSize = SIZE(imgW, imgW);
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, CGFLOAT_MIN) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.pagingEnabled = NO;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMOKLTJCollectionViewCell class] forCellWithReuseIdentifier:@"EMOKLTJCollectionViewCell"];
    }
    return _collectionView;
}

- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[[UIImageView alloc]initWithImage:IMAGE(@"扩列推荐-底板")];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFill;
        _bgImgView.clipsToBounds=YES;
        _bgImgView.userInteractionEnabled=YES;

    }
    return _bgImgView;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
