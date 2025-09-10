//
//  EMOHomeRoomHeaderView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOHomeRoomHeaderView.h"
#import "NewPagedFlowView.h"

@interface EMOHomeRoomHeaderView ()<SDCycleScrollViewDelegate,NewPagedFlowViewDelegate, NewPagedFlowViewDataSource>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@property (weak, nonatomic) IBOutlet UIImageView *bannerView;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * banners;

/// <#statements#>
@property (nonatomic, strong) NewPagedFlowView   * pagedFlowView;

@end

@implementation EMOHomeRoomHeaderView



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
        _cycleScrollView.pageControlBottomOffset = 45;
        _cycleScrollView.currentPageDotColor = UIColor.whiteColor;
        _cycleScrollView.pageDotColor = [FCOLOR(@"#ffffff") colorWithAlphaComponent:0.5];
        _cycleScrollView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
        _cycleScrollView.yy_radius = 10;
    }
    return _cycleScrollView;
}

- (NewPagedFlowView *)pagedFlowView{
    if (!_pagedFlowView) {
        NewPagedFlowView *pageFlowView = [[NewPagedFlowView alloc] initWithFrame:CGRectMake(0, 20, KSCREEN_W, 230)];
        pageFlowView.delegate = self;
        pageFlowView.dataSource = self;
        pageFlowView.minimumPageAlpha = 0.1;
        pageFlowView.isCarousel = YES;
        pageFlowView.orientation = NewPagedFlowViewOrientationHorizontal;
        pageFlowView.isOpenAutoScroll = NO;
        pageFlowView.leftRightMargin = 15;
        pageFlowView.backgroundColor = UIColor.clearColor;
        _pagedFlowView = pageFlowView;
    }
    return _pagedFlowView;
}

- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    EMOBannerModel *model = self.banners[index];
    
    if ([model.url containsString:@"http://"]||[model.url containsString:@"https://"]) {
        
        [EMOAPPTool toWebController:model.title url:model.url navi:YES];
        
    }else{
        
    }

}


- (void)drawRect:(CGRect)rect{
    [super drawRect:rect];
    
    self.backgroundColor = UIColor.clearColor;
    self.bannerView.userInteractionEnabled = YES;
    
    [self addSubview:self.pagedFlowView];

    [self.bannerView addSubview:self.cycleScrollView];
    
    [self.pagedFlowView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(20);
        make.height.mas_equalTo(230);
    }];
    
    [self.cycleScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.bottom.left.top.right.mas_equalTo(0);
    }];
    
    
    [self requestHomeBanner];
    
}

#pragma mark NewPagedFlowView Delegate
- (CGSize)sizeForPageInFlowView:(NewPagedFlowView *)flowView {
    return CGSizeMake(175, 230);
}

- (void)didSelectCell:(UIView *)subView withSubViewIndex:(NSInteger)subIndex {
    
    NSLog(@"点击了第%ld张图",(long)subIndex + 1);
    
    EMOUserInfoModel *model = self.roomList[subIndex];
    EMOUserDetailController *vc = EMOUserDetailController.new;
    vc.user_id = model.user_id;
    vc.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
}

- (void)didScrollToPage:(NSInteger)pageNumber inFlowView:(NewPagedFlowView *)flowView {
    
    NSLog(@"ViewController 滚动到了第%ld页",pageNumber);
}

#pragma mark NewPagedFlowView Datasource
- (NSInteger)numberOfPagesInFlowView:(NewPagedFlowView *)flowView {
    
    return self.roomList.count;
    
}

- (PGIndexBannerSubiew *)flowView:(NewPagedFlowView *)flowView cellForPageAtIndex:(NSInteger)index{
    PGIndexBannerSubiew *bannerView = [flowView dequeueReusableCell];
    if (!bannerView) {
        bannerView = [[PGIndexBannerSubiew alloc] init];
        bannerView.tag = index;
        bannerView.layer.cornerRadius = 13;
        bannerView.layer.masksToBounds = YES;
    }

    EMOUserInfoModel *model = self.roomList[index];
    bannerView.model = model;
    
    [bannerView.mainImageView emo_AFImage:model.avatar placehoderImage:@" "];
    
    return bannerView;
}

- (void)setRoomList:(NSMutableArray *)roomList{
    
    _roomList = roomList;
    
    [self.pagedFlowView reloadData];
    
}

- (void)requestHomeBanner{
    
    WS(weakSelf);
    [EMONetWork emo_post:api_banner_list param:@{@"type":@"0",@"area":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
         
            weakSelf.banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            
            NSMutableArray *images = @[].mutableCopy;
            for (EMOBannerModel * model in weakSelf.banners) {
                [images addObject:model.cover];
            }

            if (images.count>0) {
                weakSelf.cycleScrollView.imageURLStringsGroup = images;
            }
            
        }
    }];
    
}


@end
