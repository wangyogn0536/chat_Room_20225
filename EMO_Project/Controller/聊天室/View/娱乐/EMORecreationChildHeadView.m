//
//  EMORecreationChildHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecreationChildHeadView.h"

@interface EMORecreationChildHeadView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@end

@implementation EMORecreationChildHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self addSubview:self.cycleScrollView];
        self.cycleScrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(10, 15, 10, 15));
        self.cycleScrollView.cornerRadius=15;

    }
    return self;
}
- (void)setBannerArr:(NSArray *)bannerArr
{
    _bannerArr=bannerArr;
    if (!CheckArrayNull(bannerArr))
    {
        NSMutableArray *images = @[].mutableCopy;
        for (EMOBannerModel * model in bannerArr) {
            [images addObject:model.cover_url];
        }
        if (images.count>0) {
            self.cycleScrollView.imageURLStringsGroup = @[@"bk"];
        }
    }
}


- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
//    EMOBannerModel *model = self.dataArr[index];
//    NSDictionary *dict = @{
//        @"index":@(index),
//        @"model":model
//    };
    
//    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomBannerAction, dict);

}

#pragma mark --  LazyLoad
- (SDCycleScrollView *)cycleScrollView {
    if (!_cycleScrollView) {
        _cycleScrollView = [[SDCycleScrollView alloc] init];
        _cycleScrollView.delegate = self;
        _cycleScrollView.backgroundColor = UIColor.clearColor;
        _cycleScrollView.pageControlStyle = SDCycleScrollViewPageContolStyleClassic;
        _cycleScrollView.autoScroll = YES;
        _cycleScrollView.infiniteLoop = YES;
        _cycleScrollView.showPageControl = YES;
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
