//
//  EMOKuoLieGameCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOKuoLieGameCell.h"

#import "EMOKLTJCollectionViewCell.h"

@interface EMOKuoLieGameCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic,strong) UICollectionView * collectionView;

@property(nonatomic,strong)UIButton * titleBtn;

@end

@implementation EMOKuoLieGameCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        self.contentView.backgroundColor=KClearColor;
        self.backgroundColor=KClearColor;

        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.titleBtn];
    [self.contentView addSubview:self.collectionView];
}

- (void)setGameArray:(NSArray *)gameArray
{
    _gameArray=gameArray;
    if (CheckArrayNull(gameArray))
    {
        self.titleBtn.sd_resetLayout
        .leftSpaceToView(self.contentView, 15)
        .topEqualToView(self.contentView)
        .heightIs(CGFLOAT_MIN)
        .widthIs(CGFLOAT_MIN);

        self.collectionView.sd_resetLayout
        .leftSpaceToView(self.contentView, 15)
        .topSpaceToView(self.titleBtn, 0)
        .rightEqualToView(self.contentView)
        .heightIs(CGFLOAT_MIN);
    }else
    {
        self.titleBtn.sd_resetLayout
        .leftSpaceToView(self.contentView, 15)
        .topEqualToView(self.contentView)
        .heightIs(40)
        .widthIs(70);
        if (gameArray.count==1)
        {
            self.collectionView.sd_resetLayout
            .leftSpaceToView(self.contentView, 15)
            .topSpaceToView(self.titleBtn, 0)
            .rightSpaceToView(self.contentView,15)
            .heightIs(83);

        }else
        {
            self.collectionView.sd_resetLayout
            .leftSpaceToView(self.contentView, 15)
            .topSpaceToView(self.titleBtn, 0)
            .rightSpaceToView(self.contentView,15)
            .heightIs(179);
        }
        
        
        [self.collectionView reloadData];
    }

}
- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOKLTJCollectionViewCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOKLTJCollectionViewCell" forIndexPath:indexPath];
    if (!CheckArrayNull(self.gameArray)) {
        cell.dataModel=self.gameArray[indexPath.item];
    }
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.gameArray.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{

    HUD(@"该房间暂未开播");
    
}


- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.minimumLineSpacing = 13; // 行间距
        layout.minimumInteritemSpacing = 13; //
        layout.itemSize = SIZE(83, 83);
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
- (UIButton *)titleBtn
{
    if (!_titleBtn)
    {
        _titleBtn=[UIButton buttonWithTitle:@"快速进房" titleColor:@"#333333" font:PFSCMedium(14)];
        [_titleBtn setImage:IMAGE(@"快速进房icon") forState:UIControlStateNormal];
        
        [_titleBtn setImagePositionWithType:SSImagePositionTypeLeft spacing:5];
    }
    return _titleBtn;
}

@end
