//
//  EMOPartTopRoomHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/8.
//

#import "EMOPartTopRoomHeadView.h"

#import "EMONewTJCollectionViewCell.h"

@interface EMOPartTopRoomHeadView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) UILabel * topLab;

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;
@property(nonatomic,strong)UIImageView * bgImgView;

@end

@implementation EMOPartTopRoomHeadView

-(instancetype)init
{
    if (self=[super init])
    {
        self.clipsToBounds=YES;
        [self addSubview:self.topLab];

        self.topLab.sd_resetLayout
        .leftSpaceToView(self, 15)
        .topSpaceToView(self, 20)
        .rightSpaceToView(self, 15)
        .heightIs(20);

        [self addSubview:self.bgImgView];

        [self.bgImgView addSubview:self.cycleScrollView];
        
        self.bgImgView.sd_resetLayout
        .leftSpaceToView(self,15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.topLab, 10)
        .heightIs((KSCREEN_W-30)*.391);

        self.cycleScrollView.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .bottomSpaceToView(self.bgImgView,10)
        .rightEqualToView(self.bgImgView)
        .heightIs(85);
    }
    return self;
}
- (void)setDataArray:(NSArray *)dataArray
{
    _dataArray=dataArray;
    NSMutableArray * imgArr =[NSMutableArray array];
    for (EMOBaseModel *model in dataArray) {
        [imgArr addObject:@"1"];
    }
    [self.cycleScrollView setImageURLStringsGroup:imgArr];
}

/** 点击图片回调 */
- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index
{
    EMOHomeRoomModel * model=self.dataArray[index];
    if (self.roomActionBlock)
    {
        self.roomActionBlock(model);
    }
}
/** 如果你需要自定义cell样式，请在实现此代理方法返回你的自定义cell的class。 */
- (Class)customCollectionViewCellClassForCycleScrollView:(SDCycleScrollView *)view
{
    return [EMONewTJCollectionViewCell class];
}
/** 如果你自定义了cell样式，请在实现此代理方法为你的cell填充数据以及其它一系列设置 */
- (void)setupCustomCell:(UICollectionViewCell *)cell forIndex:(NSInteger)index cycleScrollView:(SDCycleScrollView *)view
{
    EMONewTJCollectionViewCell * tjCell =(EMONewTJCollectionViewCell *)cell;
    
    tjCell.dataModel=self.dataArray[index];
}



#pragma mark -- LazyLoad
- (SDCycleScrollView *)cycleScrollView {
    if (!_cycleScrollView) {
        _cycleScrollView = [[SDCycleScrollView alloc] init];
        _cycleScrollView.delegate = self;
        _cycleScrollView.backgroundColor = UIColor.clearColor;
        _cycleScrollView.pageControlStyle = SDCycleScrollViewPageContolStyleClassic;
        _cycleScrollView.autoScroll = YES;
        _cycleScrollView.infiniteLoop = YES;
        _cycleScrollView.showPageControl = NO;
        _cycleScrollView.scrollDirection = UICollectionViewScrollDirectionVertical;
        _cycleScrollView.autoScrollTimeInterval = 5;
    }
    return _cycleScrollView;
}
- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[[UIImageView alloc]initWithImage:IMAGE(@"newTJBg")];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFit;
        _bgImgView.clipsToBounds=YES;
        _bgImgView.userInteractionEnabled=YES;
    }
    return _bgImgView;
}

- (UILabel *)topLab
{
    if (!_topLab)
    {
        _topLab =[UILabel labelWithText:@"今日TOP" font:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentLeft];
    }
    return _topLab;
}
@end
