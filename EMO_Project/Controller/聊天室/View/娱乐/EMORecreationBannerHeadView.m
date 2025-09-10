//
//  EMORecreationBannerHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/1.
//

#import "EMORecreationBannerHeadView.h"

@interface EMORecreationBannerHeadView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@end

@implementation EMORecreationBannerHeadView

-(instancetype)init
{
    if (self=[super init])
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

            self.cycleScrollView.imageURLStringsGroup = images;
        }
    }
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    EMOBannerModel * bannerModel =self.bannerArr[index];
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
