//
//  EMOShopMenuHeadReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/4.
//

#import "EMOShopMenuHeadReusableView.h"

@interface EMOShopSingleMenuView : UIView

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel * hotLab;


@end

@implementation EMOShopSingleMenuView

- (instancetype)init
{
    if (self = [super init])
    {
        self.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self addSubview:self.iconImgView];

    self.iconImgView.sd_resetLayout
    .topSpaceToView(self, 5)
    .centerXEqualToView(self)
    .widthIs(36)
    .heightIs(36);

    [self addSubview:self.hotLab];

    self.hotLab.sd_resetLayout
    .leftSpaceToView(self, 5)
    .rightSpaceToView(self, 0)
    .topSpaceToView(self.iconImgView, 0)
    .heightIs(21);

}

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}

- (UILabel *)hotLab
{
    if (!_hotLab)
    {
        _hotLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _hotLab;
}

@end


@interface EMOShopMenuHeadReusableView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@property(nonatomic,strong)UIView * listView;

@property(nonatomic,strong)NSMutableArray * bannerData;

@property(nonatomic,strong)UILabel *titleLab;

@end

@implementation EMOShopMenuHeadReusableView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self addSubview:self.cycleScrollView];
        
        self.cycleScrollView.sd_layout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self,10)
        .heightIs(69);

        self.cycleScrollView.cornerRadius=15;
        
        [self addSubview:self.listView];
        self.listView.sd_layout
        .leftSpaceToView(self, 0)
        .rightSpaceToView(self, 0)
        .topSpaceToView(self.cycleScrollView,10);
        
        [self creatListSubViews];
        
        
        [self addSubview:self.titleLab];
        self.titleLab.sd_layout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.listView,20)
        .heightIs(20);
        self.titleLab.text=@"新品推荐";

    }
    return self;
}
- (void)setListArr:(NSArray *)listArr{
        
    _listArr=listArr;
    NSArray * dataArr = [EMOBannerModel mj_objectArrayWithKeyValuesArray:listArr];
    
    NSMutableArray *images = @[].mutableCopy;
    for (EMOBannerModel * model in dataArr) {
        [images addObject:model.cover_url];
    }
    if (images.count>0) {
        self.cycleScrollView.imageURLStringsGroup = images;
    }
}

-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
//    NSArray * array =@[@"麦位框",@"进场秀",@"座驾",@"消息气泡",@"靓号",@"聊天背景",@"麦位音浪",@"聊天室气泡",@"房间卡片"];
    NSArray * array =@[@"麦位框",@"进场秀",@"座驾"];
    WS(weakSelf);
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<array.count; a++)
    {
        EMOShopSingleMenuView * menuView =[EMOShopSingleMenuView new];
        
        menuView.hotLab.text=array[a];
        [menuView.iconImgView setImage:IMAGE(array[a])];
        
        menuView.tag=a+10;
        
        [menuView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.selectActionBlock)
            {
                weakSelf.selectActionBlock(gesture.view.tag-10);
            }
        }];
        [self.listView addSubview:menuView];
        CGFloat imgH =56;

        menuView.sd_layout.heightIs(imgH);
        [views addObject:menuView];
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:5 verticalMargin:20 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];

}


- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
    EMOBannerModel *model = self.listArr[index];
    if ([model.jump_address containsString:@"http"]){

        [EMOAPPTool toWebController:model.title url:model.jump_address navi:YES];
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
        _cycleScrollView.pageControlBottomOffset = 0;
        _cycleScrollView.currentPageDotColor = UIColor.whiteColor;
        _cycleScrollView.pageDotColor = [FCOLOR(@"#ffffff") colorWithAlphaComponent:0.5];
        _cycleScrollView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    }
    return _cycleScrollView;
}
- (UIView *)listView
{
    if (!_listView) {
        _listView=[UIView new];
    }
    return _listView;
}
- (NSMutableArray *)bannerData
{
    if (!_bannerData)
    {
        _bannerData =[NSMutableArray array];
    }
    return _bannerData;
}


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

@end
