//
//  EMOPartyHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOPartyHeadView.h"

#import "EMOHomePPCollectCell.h"

@interface EMOPartyHeadView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@property(nonatomic,strong)UIView * listView;

@property (nonatomic, strong) NSMutableArray   * nomalArr;

@end

@implementation EMOPartyHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self addSubview:self.cycleScrollView];
        self.cycleScrollView.backgroundColor = [UIColor colorWithHexString:@"#F5F5F5"];
        [self.cycleScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.left.mas_equalTo(0);
            make.right.mas_equalTo(0);
            make.height.mas_equalTo(97);
        }];
        
        [self addSubview:self.listView];
        [self.listView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.equalTo(self.cycleScrollView.mas_bottom).offset(10);
            make.left.mas_equalTo(0);
            make.right.mas_equalTo(0);
            make.height.mas_equalTo(172);
        }];
        
        
        
        [self creatListSubViews];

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


-(void)creatListSubViews
{
    // 移除现有的所有子视图
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    
    // 图片数组
    NSArray * array = @[@"home_5", @"home_6", @"home_7", @"home_8"];
    NSMutableArray * views = [NSMutableArray array];
    
    WS(weakSelf);
    for (int a = 0; a < array.count; a++)
    {
        // 创建图片视图
        UIImageView * imageView = [[UIImageView alloc] initWithImage:IMAGE(array[a])];
        imageView.contentMode = UIViewContentModeScaleToFill;
        imageView.tag = a + 100;
        imageView.userInteractionEnabled = YES;
        
        // 为图片视图添加点击手势
        [imageView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf requestRandowHeadLabel];
        }];
        
        [self.listView addSubview:imageView];
        
        // 计算每个按钮的宽度和高度
        CGFloat itemWidth = (KSCREEN_W - 32 - 5) / 2; // 每列宽度
        CGFloat itemHeight = 81; // 每个图片的高
        [imageView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.width.mas_equalTo(itemWidth);
            make.height.mas_equalTo(itemHeight);
            if (a== 0 || a == 2) {
                make.left.mas_equalTo(0);
            }else{
                make.right.mas_equalTo(0);
            }
            if ( a == 0 || a == 1 ) {
                make.top.mas_equalTo(0);
            }else{
                make.top.mas_equalTo(itemHeight + 10);

            }

        }];
        // 将图片视图加入视图数组
        [views addObject:imageView];
    }
    
    // 设置自动布局
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:2 verticalMargin:10 horizontalMargin:5 verticalEdgeInset:0 horizontalEdgeInset:0];
}
- (void)requestRandowHeadLabel{
    
    WS(weakSelf);
    [EMONetWork emo_get:api_room_random_label param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            NSMutableArray *datas = [EMOGameModel mj_objectArrayWithKeyValuesArray:response.data];
            
            NSInteger select = arc4random() % datas.count;

            [weakSelf randomJoinRoom:select listArr:datas];
        }else
        {
            HUD(@"当前无房间");
        }
    }];
}

-(void)randomJoinRoom:(NSInteger)index listArr:(NSMutableArray *)array
{
    EMOGameModel * model =array [index];
    WS(weakSelf);
    [EMONetWork emo_post:api_room_random_label_room param:@{@"id":KIFISNULL(model.gameId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSString * roomIdStr =FORMAT(@"%@",response.data[@"room_id"]);
            
            if (EMOLiveManager.shared.roomIdStr.length >0)
            {
                if ([EMOLiveManager.shared.roomIdStr isEqualToString:roomIdStr]) { // 同一间房间
                    [[EMOLiveManager shared] bubblesAction];
                }else
                {
                    [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                        [EMOLiveManager.shared joinRoomAction:roomIdStr roomName:@"" pwd:@"" creat:NO];
                    }];
                }
            }else
            {
                [EMOLiveManager.shared joinRoomAction:roomIdStr roomName:@"" pwd:@"" creat:NO];
            }

        }
    }];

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

- (UIView *)listView
{
    if (!_listView) {
        _listView=[UIView new];
    }
    return _listView;
}

@end
