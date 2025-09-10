//
//  EMOUserTJCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOUserTJCell.h"

#import "EMOUserTJCollectionViewCell.h"

@interface EMOUserTJCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic,strong)UIImageView * bgImgView;
@property(nonatomic,strong)UILabel * titleLab;

@end

@implementation EMOUserTJCell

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

    
    [self.bgImgView addSubview:self.titleLab];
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

        self.titleLab.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .bottomSpaceToView(self.bgImgView,0)
        .rightEqualToView(self.bgImgView)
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
        .topSpaceToView(self.contentView, 5)
        .heightIs((KSCREEN_W-45)/4+35);

        self.titleLab.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .topSpaceToView(self.bgImgView,0)
        .rightEqualToView(self.bgImgView)
        .heightIs(35);

        self.collectionView.sd_resetLayout
        .leftSpaceToView(self.bgImgView,0)
        .rightSpaceToView(self.bgImgView, 0)
        .bottomSpaceToView(self.bgImgView,0)
        .heightIs((KSCREEN_W-45)/4);
        
        [self.collectionView reloadData];
        [self setupAutoHeightWithBottomView:self.bgImgView bottomMargin:5];
    }
    
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOUserTJCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOUserTJCollectionViewCellID" forIndexPath:indexPath];
    cell.dataModel=self.dataArray[indexPath.item];
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return _dataArray.count;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOHomeRoomModel * model=self.dataArray[indexPath.item];
    if (self.roomActionBlock)
    {
        self.roomActionBlock(model);
    }
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 5; // 行间距
        layout.minimumInteritemSpacing = 0; //
        layout.itemSize = SIZE((KSCREEN_W-45)/4, (KSCREEN_W-45)/4);
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, CGFLOAT_MIN) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.pagingEnabled = NO;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerClass:[EMOUserTJCollectionViewCell class] forCellWithReuseIdentifier:@"EMOUserTJCollectionViewCellID"];
    }
    return _collectionView;
}

- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
//        _bgImgView =[[UIImageView alloc]initWithImage:IMAGE(@"userTJBg")];
        _bgImgView =[[UIImageView alloc]initWithImage:IMAGE(@"")];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFit;
        _bgImgView.clipsToBounds=YES;
        _bgImgView.userInteractionEnabled=YES;
    }
    return _bgImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithText:@"精选房间" font:PFSCRegular(18) textColor:@"#000000" textAlignment:UITextAlignmentLeft];
    }
    return _titleLab;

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
