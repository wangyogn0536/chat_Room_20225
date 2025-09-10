//
//  EMOChatImageCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOChatImageCell.h"

@implementation EMOChatImageCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        self.view.backgroundColor = UIColor.whiteColor;
        
        [self.imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
            make.width.mas_equalTo(125);
            make.height.mas_equalTo(167);
        }];
        
        [self.unRedLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.view.mas_right).offset(0);
            make.bottom.mas_equalTo(0);
            make.top.mas_equalTo(self.view.mas_bottom);
        }];
        
        [self.activityIndicator mas_makeConstraints:^(MASConstraintMaker *make) {
            make.center.mas_equalTo(self.imgView);
        }];
        
        [self.imgView addTarget:self action:@selector(selectImageAction)];
        
    }
    return self;
}

- (void)selectImageAction{
    RCImageMessage * content =(RCImageMessage *)self.message.content;

    NSMutableArray *photos = [NSMutableArray array];
    GKPhoto *photo = [GKPhoto new];
    photo.sourceImageView = self.imgView;
//    photo.url=content.imageUrl;
    [photos addObject:photo];
    
    GKPhotoBrowser *browser = [GKPhotoBrowser photoBrowserWithPhotos:photos currentIndex:0];
    browser.showStyle = GKPhotoBrowserShowStyleNone;
    browser.loadStyle = GKPhotoBrowserLoadStyleDeterminate;
    browser.hideStyle = GKPhotoBrowserHideStyleZoomScale;   // 缩放隐藏
    browser.loadStyle = GKPhotoBrowserLoadStyleIndeterminateMask; // 不明确的加载方式带阴影
    browser.maxZoomScale = 20.0f;
    browser.doubleZoomScale = 2.0f;
    [browser showFromVC:[EMOCommenMethods currentVC]];
}
- (void)onUserInfoUpdate:(NSNotification *)notification
{
    NSDictionary *userInfoDic = notification.object;

    NSLog(@"_获取到用户信息1__%@",userInfoDic);

    if (self.message.messageDirection==MessageDirection_RECEIVE)
    {
        if ([self.message.senderUserId isEqualToString:userInfoDic[@"userId"]])
        {
            [self updateUserInfoUI:userInfoDic[@"userInfo"]];
        }
    }
}
- (void)updateUserInfoUI:(RCUserInfo *)userInfo {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if (userInfo.portraitUri.length > 0) {
            [weakSelf.avatarView setImageURL:[NSURL URLWithString:userInfo.portraitUri]];
        }
    });
}


- (void)cellDataObj:(EMOChatModel *)model{
    
    self.message = model.msg;
    RCMessage *msg = model.msg;

    RCImageMessage * content =(RCImageMessage *)msg.content;
    [self.imgView sd_setImageWithURL:[NSURL URLWithString:content.imageUrl] placeholderImage:content.thumbnailImage];

    
    if (msg.messageDirection==MessageDirection_SEND)
    {

        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:YES];
        self.userID = USER.info.user_id;

    }else
    {
        RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:model.msg.targetId];

        [self.avatarView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:NO];
        self.userID=[[EMOAPPTool chatToUserID:model.msg.targetId] integerValue];
    }

    // 等比例计算尺寸
    CGFloat height;
    CGFloat width;

    UIImage *image = content.thumbnailImage;
    
    if (image != nil) {
        height = image.size.height;
        width = image.size.width;
    }

    CGSize size = [self sizeWidth:width height:height];
    
    //添加约束
    [self.imgView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
        make.width.mas_equalTo(size.width);
        make.height.mas_equalTo(size.height);
    }];
    
    
    self.unRedLab.text = msg.sentStatus==SentStatus_READ?@"已读":@"未读";
    if (self.time != 0) {

        time_t currentDate = msg.sentTime;

        if (self.time >= currentDate) {
            self.unRedLab.text = FORMAT(@"已读");
        }
    }

    if (msg.sentStatus == SentStatus_FAILED || model.type == 1) {
        self.unRedLab.text = @"发送失败";
    }
    
    if ([self.unRedLab.text isEqualToString:@"已读"]) {
        self.unRedLab.textColor = FCOLOR(@"#929292");
    }else{
        self.unRedLab.textColor = FCOLOR(@"#8886FF");
    }
}

- (CGSize)sizeWidth:(CGFloat)width height:(CGFloat)height{
    
    if (width < 1 && height < 1) {
        return SIZE(1, 1);
    }
    
    if (width > height) {
        if (width < (KSCREEN_W - 60)/2) {
            return SIZE(width, height);
        }
        
        CGFloat pWidth = (KSCREEN_W - 60)/2;
        CGFloat pHeight = height * pWidth / width;
        
        return SIZE(pWidth, pHeight);
        
    }else if (width < height){
        
        if (height < 250) {
            return SIZE(width, height);
        }
        
        CGFloat pHeight = 250;
        CGFloat pWidth = width * pHeight / height;
        
        return SIZE(pWidth, pHeight);
        
    }else{
        
        if (width < (KSCREEN_W - 60)/2) {
            return SIZE(width, height);
        }
        return SIZE((KSCREEN_W - 60)/2, (KSCREEN_W - 60)/2);
        
    }
    
}

- (void)makeConstraints:(BOOL)isSelf{
    
    
    if (isSelf) {
        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        self.unRedLab.hidden = NO;
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-60);
            make.bottom.mas_equalTo(-20);
        }];

        
    }else{
        
//        [V2TIMManager.sharedInstance markC2CMessageAsRead:self.message.userID succ:nil fail:nil];

        self.unRedLab.hidden = YES;
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.bottom.mas_equalTo(-10);
        }];

        
    }
    
}
@end
