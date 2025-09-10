//
//  EMORecreationHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/14.
//

#import "EMORecreationHeadView.h"

@interface EMORecreationHeadView ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@property(nonatomic,strong)UIView * contentView;

@property(nonatomic,strong)UIView * listView;

@end

@implementation EMORecreationHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self addSubview:self.listView];        
    }
    return self;
}
- (void)setListArr:(NSArray *)listArr{
        
    _listArr=listArr;
    
    if (CheckArrayNull(listArr))
    {
        self.listView.sd_resetLayout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self,0)
        .heightIs(CGFLOAT_MIN);
    }else
    {
        self.listView.sd_resetLayout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self,10);
        [self creatListSubViews];
    }
}

-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<self.listArr.count; a++)
    {
        EMOGameModel * model =self.listArr[a];
        UIImageView * imageView =[[UIImageView alloc] init];
        [imageView emo_AFImage:model.icon_url placehoderImage:@" "];
        imageView.contentMode=UIViewContentModeScaleAspectFill;
        imageView.clipsToBounds=YES;
        imageView.userInteractionEnabled=YES;
        imageView.tag=a+100;
        [imageView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf randomJoinRoom:gesture.view.tag-100];
        }];
        [self.listView addSubview:imageView];
        CGFloat imgW =(KSCREEN_W-50)/3;
        CGFloat imgH =imgW*.573;

        imageView.sd_layout.heightIs(imgH);
        [views addObject:imageView];
        
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:3 verticalMargin:10 horizontalMargin:10 verticalEdgeInset:0 horizontalEdgeInset:10];
    
    [self layoutIfNeeded];
    NSLog(@"self.listView-----%.2f",self.listView.height_sd);

    if (self.refreshViewBlock) {
        self.refreshViewBlock(self.listView.height_sd+20);
    }

}

-(void)randomJoinRoom:(NSInteger)index
{
    EMOGameModel * model =self.listArr[index];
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
#pragma mark -- LazyLoad
- (UIView *)listView
{
    if (!_listView) {
        _listView=[UIView new];
    }
    return _listView;
}
@end
