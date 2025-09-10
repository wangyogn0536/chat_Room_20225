//
//  EMORoomMicsView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORoomMicsView.h"

@interface EMORoomMicsView ()

/** 房主  */
@property (nonatomic, strong) EMORoomUserMicView   * managerMicView;
/** 房主旁边位置  仅试用于10人房和2人房。需要单独处理 */
@property (nonatomic, strong) EMORoomUserMicView   * othrMicView;

@end

@implementation EMORoomMicsView

- (void)showAllMicWithTemplate:(EMORoomTemplateType)roomTemplate
{
    CGFloat hostAvatarW =0;
    CGFloat nomalAvatarW =0;
    
    CGFloat bottomHeight =36;
    
    CGFloat hostSpacing =0;
    CGFloat spacing =0;

    BOOL isDeault =NO;
    if (roomTemplate==EMORoomTemplateDefault)
    {
        isDeault=YES;
        CGFloat itemW =(KSCREEN_W-14)/4;
        spacing=20;
        nomalAvatarW =itemW-spacing*2;
        hostAvatarW =nomalAvatarW;
        hostSpacing=spacing;
        
    }else if (roomTemplate==EMORoomTemplateBoss)
    {
        CGFloat itemW =(KSCREEN_W-14)/4;
        
        spacing=20;
        nomalAvatarW =itemW-spacing*2;
        hostAvatarW=nomalAvatarW;
        hostSpacing=20;

    }else if (roomTemplate==EMORoomTemplateBossEmpty)
    {
        CGFloat itemW =(KSCREEN_W-14)/4;
        spacing=20;
        nomalAvatarW =itemW-spacing*2;
        hostAvatarW=nomalAvatarW;
        hostSpacing=20;

    }else if (roomTemplate==EMORoomTemplateTwoTalk)
    {
        CGFloat itemW =110;
        spacing=10;
        nomalAvatarW =itemW-spacing*2;
        hostAvatarW =nomalAvatarW;
        hostSpacing=spacing;
    }
    
    _managerMicView =[[EMORoomUserMicView alloc]initWithAvatarWidth:hostAvatarW Spacing:hostSpacing wheat:0];
    _managerMicView.isHost=YES;
    [self addSubview:_managerMicView];
    [self.dataArr addObject:_managerMicView];
    
    if (roomTemplate==EMORoomTemplateTwoTalk)
    {
        UIImageView *axImgV =[[UIImageView alloc] initWithImage:IMAGE(@"room_talk_aixin")];
        [self addSubview:axImgV];
        [axImgV mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(self);
            make.size.mas_equalTo(SIZE(49, 46));
        }];
        _othrMicView =[[EMORoomUserMicView alloc]initWithAvatarWidth:hostAvatarW Spacing:hostSpacing wheat:1];
        [self addSubview:_othrMicView];
        [self.dataArr addObject:_othrMicView];

        [_managerMicView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(axImgV);
            make.right.mas_equalTo(axImgV.mas_left).offset(-10);
            make.size.mas_equalTo(SIZE(110, hostAvatarW+bottomHeight+spacing));
        }];
        [_othrMicView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(axImgV);
            make.left.mas_equalTo(axImgV.mas_right).offset(10);
            make.size.mas_equalTo(SIZE(110, hostAvatarW+bottomHeight+spacing));
        }];
        
    }else if (roomTemplate==EMORoomTemplateDefault)
    {
        _othrMicView =[[EMORoomUserMicView alloc]initWithAvatarWidth:hostAvatarW Spacing:hostSpacing wheat:1];
        _othrMicView.isManager=YES;
        [self addSubview:_othrMicView];
        [self.dataArr addObject:_othrMicView];

//        [_managerMicView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(6);
//            make.left.mas_equalTo(0);
//            make.size.mas_equalTo(SIZE(KSCREEN_W/2, hostAvatarW+bottomHeight));
//        }];
//        [_othrMicView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(6);
//            make.right.mas_equalTo(0);
//            make.size.mas_equalTo(SIZE(KSCREEN_W/2, hostAvatarW+bottomHeight));
//        }];

//
        [_managerMicView setFrame:CGRectMake(0, 0, KSCREEN_W/2, hostAvatarW+bottomHeight+spacing*2)];
        
        [_othrMicView setFrame:CGRectMake(KSCREEN_W/2, 0, KSCREEN_W/2, hostAvatarW+bottomHeight+spacing*2)];

//        [_managerMicView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(16);
//            make.left.mas_equalTo(0);
//            make.size.mas_equalTo(SIZE(KSCREEN_W/2, hostAvatarW+bottomHeight));
//        }];
//
//        [_othrMicView mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.top.mas_equalTo(16);
//            make.left.mas_equalTo(_managerMicView.mas_right).offset(0);
//            make.size.mas_equalTo(SIZE(KSCREEN_W/2, hostAvatarW+bottomHeight));
//        }];
        
        [self setupNomalSeatWithOriginX:hostAvatarW+bottomHeight+spacing*2 AvatarWidth:nomalAvatarW BottomHeight:bottomHeight Spacing:spacing HaveBoss:YES Count:8 IndexNum:2 isDefault:isDeault];

    }else
    {
        [_managerMicView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(6);
            make.size.mas_equalTo(SIZE(hostAvatarW, hostAvatarW+bottomHeight+hostSpacing));
        }];

        [self setupNomalSeatWithOriginX:hostAvatarW+bottomHeight+hostSpacing AvatarWidth:nomalAvatarW BottomHeight:bottomHeight Spacing:spacing HaveBoss:roomTemplate==EMORoomTemplateBoss?YES:NO Count:4 IndexNum:1 isDefault:isDeault];
    }
    
}

-(void)setupNomalSeatWithOriginX:(CGFloat)originX AvatarWidth:(CGFloat)avatarW BottomHeight:(CGFloat)bottomH Spacing:(CGFloat)space HaveBoss:(BOOL)haveBoss Count:(NSInteger)sourceNumber IndexNum:(NSInteger)indexN isDefault:(BOOL)isDefault
{
    // 九宫格
    CGFloat margin_X       = 0; // 水平间距
    CGFloat margin_Y       = 0; // 竖直间距
    CGFloat itemWidth      = avatarW+space*2; // 宽
    CGFloat itemHeight     = avatarW+bottomH+space*2; // 高
    int totalColumns       = 4; // 每行最大列数（影响到底几个换行）
    for(int index = 0; index < sourceNumber; index++) {

        EMORoomUserMicView *micView = [[EMORoomUserMicView alloc]initWithAvatarWidth:avatarW Spacing:space wheat:index + indexN];
        micView.isDefault=isDefault;
        [self addSubview:micView];
        [self.dataArr addObject:micView];

        int row = index / totalColumns;
        int col = index % totalColumns;
        CGFloat cellX =  col * (itemWidth + margin_X);
        CGFloat cellY = row * (itemHeight + margin_Y);
        micView.frame = FRAME(cellX + margin_X+7, cellY + originX, itemWidth, itemHeight);

        if (haveBoss&&index == sourceNumber-1) {
            micView.isBoos = YES;

        }
    }
}

- (void)hostUserLeave:(BOOL)state{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        self.managerMicView.leaveView.hidden = state;
    });
    
}

//绑定房主信息
- (void)bindRoomHostUserDetail:(EMOUserInfo *)userInfo{
    
    [_managerMicView  bindRoomHostUserDetail:userInfo];
}

// GIF 图展示
- (void)mikeGifShowAction:(NSDictionary *)resultDic{
    [_managerMicView mikeGifShowAction:resultDic];
}

// 说话
- (void)playSpeakShowSVGAAction{
    
    [_managerMicView playSpeakShowSVGAAction];

}
// 更新魅力值
- (void)changeWheatCharm:(NSString *)value{
    
    [_managerMicView changeWheatCharm:value];

}
// 清除魅力值
- (void)cleanCharmAction{
    
    [_managerMicView cleanCharmAction];

}


- (void)bindMicsUserDetail:(NSMutableArray *)micArr{
    
    for (int i=0; i<self.dataArr.count; i++) {
        
        if (i<micArr.count)
        {
            RCVoiceSeatInfo * seatInfo =micArr[i];
            EMOWheatList *micModel =[EMOWheatList new];
            if (!KStringIsNull(seatInfo.extra)) {
                micModel =[EMOWheatList mj_objectWithKeyValues:[seatInfo.extra mj_JSONData]];
            }
            micModel.wheat=i;
            seatInfo.extra=[micModel mj_JSONString];

            EMORoomUserMicView *view = self.dataArr[i];

            EMOUserInfo * user=nil;
            if (seatInfo.status==RCSeatStatusUsing&&!CheckArrayNull(self.wheatUserArray))
            {
                user =[self getUserInfoWhit:seatInfo.userId];
            }
            
            [view bindMicData:seatInfo UserDetail:user isBoos:view.isBoos];
        }
    }
}

-(EMOUserInfo *)getUserInfoWhit:(NSString *)userId
{
    EMOUserInfo * userM =nil;
    NSString * userIdStr =[EMOAPPTool chatToUserID:userId];
    for (EMOUserInfo *userInfo in self.wheatUserArray)
    {
        if (userInfo.user_id==userIdStr.integerValue)
        {
            userM=userInfo;
        }
    }
    return userM;
}


- (void)bindMicsSingleUserDetail:(RCVoiceSeatInfo *)seatInfo wheat:(NSInteger)wheat
{
    if (!CheckArrayNull(self.dataArr)&&wheat<self.dataArr.count) {
        EMORoomUserMicView *view = self.dataArr[wheat];

        EMOUserInfo * user=nil;
        if (seatInfo.status==RCSeatStatusUsing&&!CheckArrayNull(self.wheatUserArray))
        {
            user =[self getUserInfoWhit:seatInfo.userId];
        }
        [view bindMicData:seatInfo UserDetail:user isBoos:view.isBoos];

    }
}




// 魅力值操作
- (void)charmChange:(BOOL)isOpen{
    
    [_managerMicView charmOneChange:isOpen];

}

- (void)charmChange:(BOOL)isOpen wheat:(NSInteger)wheat{
    
    if (wheat > 0 ) {
        EMORoomUserMicView *view = self.dataArr[wheat];
        
        [view charmOneChange:isOpen];
        
        return;
    }
    
    
    // wheat = 9
    for (EMORoomUserMicView *view in self.dataArr) {
                
        [view charmOneChange:isOpen];
        
    }
    
    
}

// 清除魅力值
- (void)cleanCharmAction:(NSInteger)wheat{
    
    if (wheat > 0) {
        EMORoomUserMicView *view = self.dataArr[wheat];
        
        [view cleanCharmAction];
    }
}

- (void)changeWheatCharm:(NSString *)value wheat:(NSInteger)wheat{
    
    if (wheat > 0 ) {

        EMORoomUserMicView *view = self.dataArr[wheat];
        
        [view changeWheatCharm:value];
    }
    
}

//  麦克风操作
- (void)mikeOpenOrCloseAction:(EMOWheatList *)list{
    
//    EMORoomUserMicView *view = self.dataArr[list.wheat];
//
//    view.micModel.is_wheat_fashen = list.is_wheat_fashen;
//
//    [view mikeOpenOrCloseAction:list.is_wheat_fashen];
    
}
-(void)showHostManagerSeat:(BOOL)isShow
{
    
    CGFloat bottomHeight =36;
    

    CGFloat itemW =(KSCREEN_W-14)/4;
    CGFloat spacing=20;
    CGFloat nomalAvatarW =itemW-spacing*2;
    CGFloat hostAvatarW =nomalAvatarW;
    [_managerMicView setHidden:isShow];

    if (!isShow)
    {

        [_managerMicView setFrame:CGRectMake(0, 0, KSCREEN_W/2, hostAvatarW+bottomHeight+spacing*2)];
        
        [_othrMicView setFrame:CGRectMake(KSCREEN_W/2, 0, KSCREEN_W/2, hostAvatarW+bottomHeight+spacing*2)];

    }else
    {
        [_managerMicView setFrame:CGRectMake(0, 0, 0, hostAvatarW+bottomHeight+spacing*2)];
        
        [_othrMicView setFrame:CGRectMake(0, 0, KSCREEN_W, hostAvatarW+bottomHeight+spacing*2)];
    }
    [self layoutIfNeeded];
}

- (void)downSecondAction:(NSInteger)wheat second:(NSInteger)second{
    
    EMORoomUserMicView *view = self.dataArr[wheat];

    [view downSecondAction:second];
}

- (void)cancelSecondAction:(NSInteger)wheat{
    
    EMORoomUserMicView *view = self.dataArr[wheat];

    [view cancelSecondAction];
}

- (void)mikeGifShowAction:(EMOUserInfo *)userInfo result:(NSDictionary *)resultDic{
    
    EMORoomUserMicView *view = self.dataArr[userInfo.wheat];
    
    [view mikeGifShowAction:resultDic];
    
}
///  user_id  融云更改为 座位号
- (void)playSpeakShowSVGAAction:(NSInteger)user_id{
    
    EMORoomUserMicView *view = self.dataArr[user_id];

    [view playSpeakShowSVGAAction];
}

//- (void)playSpeakShowSVGAAction:(NSInteger)user_id{
//
//    for (EMORoomUserMicView *view in self.dataArr) {
//
//        if (view.micModel.is_user && view.micModel.user_info.user_id == user_id) {
//
//            [view playSpeakShowSVGAAction];
//
//        }
//
//    }
//
//}

- (void)updateMicMessage:(EMOUserInfo *)userInfo wheat:(NSInteger)wheat{
    
    EMORoomUserMicView *view = self.dataArr[wheat];

    view.userModel = userInfo;
    
    [view updateMicMessage];
}
@end
