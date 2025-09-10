//
//  EMORemBannerCollectCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORemBannerCollectCell.h"

#import "EMORoomUserView.h"

@interface EMORemBannerCollectCell ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;


@end

@implementation EMORemBannerCollectCell
- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.backgroundColor = KClearColor;
        [self.contentView addSubview:self.cycleScrollView];
        
        self.cycleScrollView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        self.cycleScrollView.cornerRadius=10;
    }
    return self;
}
- (void)setListArr:(NSArray *)listArr{
    
    _listArr=listArr;
    if (!CheckArrayNull(listArr))
    {
        NSMutableArray * imgArr =[NSMutableArray array];
        for (EMOBannerModel *model in listArr) {
            [imgArr addObject:model.cover_url];
        }
        [self.cycleScrollView setImageURLStringsGroup:imgArr];
    }

}
- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
    EMOBannerModel * bannerModel =self.listArr[index];
    if ([bannerModel.jump_address containsString:@"http"]){

        [EMOAPPTool toWebController:bannerModel.title url:bannerModel.jump_address navi:YES];
        return;
    }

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
        _cycleScrollView.hidesForSinglePage = NO;
        _cycleScrollView.autoScrollTimeInterval = 3;
        _cycleScrollView.pageControlBottomOffset = -25;
        _cycleScrollView.currentPageDotColor = UIColor.whiteColor;
        _cycleScrollView.pageDotColor = [FCOLOR(@"#ffffff") colorWithAlphaComponent:0.5];
        _cycleScrollView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    }
    return _cycleScrollView;
}

@end
