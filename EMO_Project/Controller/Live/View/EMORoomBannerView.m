//
//  EMORoomBannerView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/13.
//

#import "EMORoomBannerView.h"

@interface EMORoomBannerView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;



@end

@implementation EMORoomBannerView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        [self addSubview:self.cycleScrollView];
        
        [self.cycleScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.mas_equalTo(0);
            make.height.mas_equalTo(70);
        }];
        
    }
    return self;
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
    EMOBannerModel *model = self.dataArr[index];
    NSDictionary *dict = @{
        @"index":@(index),
        @"title":KIFISNULL(model.title),
        @"model":model
    };
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomBannerAction, dict);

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

- (void)setListArr:(NSArray *)listArr{
    
    self.hidden = NO;
    
    self.dataArr = [EMOBannerModel mj_objectArrayWithKeyValuesArray:listArr];
    
    NSMutableArray *images = @[].mutableCopy;
    for (EMOBannerModel * model in self.dataArr) {
        [images addObject:model.cover_url];
    }

    if (images.count>0) {
        self.cycleScrollView.imageURLStringsGroup = images;
    }else{
        self.hidden = YES;
    }
    [USERDEFAULTS setObject:listArr forKey:EMO_Banner_Data];
    [USERDEFAULTS synchronize];
    
}








@end
