//
//  EMOSKillShowView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOSKillShowView.h"
#import "EMOSkillShowCollectionViewCell.h"


@interface EMOSKillShowView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;


@end


@implementation EMOSKillShowView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    if (self) {
        self.backgroundColor = KClearColor;
        [self addSubview:self.cycleScrollView];
        self.cycleScrollView.sd_resetLayout
        .leftSpaceToView(self,15)
        .rightSpaceToView(self, 15)
        .topEqualToView(self)
        .heightIs(frame.size.height);
        [self.cycleScrollView setImageURLStringsGroup:@[@"1",@"2",@"3"]];
    }
    return self;
}

- (void)setDataArray:(NSArray *)dataArray
{
    _dataArray=dataArray;
    
    NSMutableArray * tempArray=[NSMutableArray array];
    for (int a=0; a<dataArray.count; a++)
    {
        [tempArray addObject:@"1"];
    }
    [self.cycleScrollView setImageURLStringsGroup:tempArray];

}
/** 点击图片回调 */
- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index
{
    
}
/** 如果你需要自定义cell样式，请在实现此代理方法返回你的自定义cell的class。 */
- (Class)customCollectionViewCellClassForCycleScrollView:(SDCycleScrollView *)view
{
    return [EMOSkillShowCollectionViewCell class];
}
/** 如果你自定义了cell样式，请在实现此代理方法为你的cell填充数据以及其它一系列设置 */
- (void)setupCustomCell:(UICollectionViewCell *)cell forIndex:(NSInteger)index cycleScrollView:(SDCycleScrollView *)view
{
    EMOSkillShowCollectionViewCell * tjCell =(EMOSkillShowCollectionViewCell *)cell;
    tjCell.index=index;
    tjCell.dataModel=self.dataArray[index];
    WS(weakSelf);
    tjCell.orderActionBlock = ^(EMOSkillModel * _Nonnull model) {
        if (weakSelf.tapActionBlock)
        {
            weakSelf.tapActionBlock(model);
        }
    };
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
        _cycleScrollView.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        _cycleScrollView.showPageControl = YES;
        _cycleScrollView.hidesForSinglePage = YES;
        _cycleScrollView.autoScrollTimeInterval = 3;
//        _cycleScrollView.pageControlBottomOffset = -25;
        _cycleScrollView.currentPageDotColor = FCOLOR(@"#916BFE");
        _cycleScrollView.pageDotColor = FCOLOR(@"#F3F4F8");
        _cycleScrollView.pageControlDotSize=CGSizeMake(9, 4.5);

    }
    return _cycleScrollView;
}

@end
