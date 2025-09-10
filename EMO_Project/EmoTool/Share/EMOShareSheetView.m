//
//  EMOShareSheetView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import "EMOShareSheetView.h"
#import "EMOShareItemCell.h"
#import "EMOReportController.h"

#import "EMOUserDetailController.h"


@interface EMOShareSheetView ()

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    type;

@end

@implementation EMOShareSheetView

- (instancetype)initWithFrame:(CGRect)frame type:(NSInteger)type
{
    self = [super initWithFrame:frame];
    if (self) {
        _type = type;
        
        self.dataArr = @[
        
            @{
                @"title":@"微信",
                @"image":@"EMO_share_1"
            },
            @{
                @"title":@"朋友圈",
                @"image":@"EMO_share_2"
            },
            @{
                @"title":@"QQ",
                @"image":@"EMO_share_3"
            },
            @{
                @"title":@"QQ空间",
                @"image":@"EMO_share_4"
            },
            

            
        ].mutableCopy;
        
        if (type != 3) {
            NSDictionary *dict = @{
                @"title":@"举报",
                @"image":@"EMO_share_5"
            };

            [self.dataArr addObject:dict];
        }
        
        //别人
        if (type == 2) {
            
            NSDictionary *dict = @{
                @"title":@"拉黑",
                @"image":@"EMO_share_6"
            };
            
            [self.dataArr addObject:dict];
        }
        
        // 自己
        if (type == 3) {
            
            NSDictionary *dict = @{
                @"title":@"删除",
                @"image":@"EMO_share_7"
            };
            
            [self.dataArr addObject:dict];
        }
        
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.5];
        self.mainView.backgroundColor = UIColor.clearColor;
        
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(297 + kTabBottomHeight);
            make.height.mas_equalTo(297 + kTabBottomHeight);
        }];
        
        UIView *view = [UIView new];
        view.yy_radius = 16;
        view.backgroundColor = UIColor.whiteColor;
        [self.mainView addSubview:view];
        
        UILabel *titleLab = [UILabel labelWithText:@"操作选项" font:PFSCMedium(12) textColor:@"#929292" textAlignment:NSTextAlignmentCenter];
        [view addSubview:titleLab];
        
        UIButton *button = [UIButton creatNormalButton:FCOLOR(@"#141414") contentAlig:0 font:PFSCMedium(16) title:@"取消"];
        [button addTarget:self action:@selector(cancelAction) forControlEvents:UIControlEventTouchUpInside];
        button.yy_radius = 16;
        button.backgroundColor = UIColor.whiteColor;
        [self.mainView addSubview:button];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.left.mas_equalTo(8);
            make.right.mas_equalTo(-8);
            make.height.mas_equalTo(225);
        }];

        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.mas_equalTo(0);
            make.height.mas_equalTo(37);
        }];
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(8);
            make.right.mas_equalTo(-8);
            make.top.mas_equalTo(view.mas_bottom).offset(8);
            make.height.mas_equalTo(54);
        }];
        
        //图片的宽高
        CGFloat width  = (KSCREEN_W-30) / 4;
        CGFloat height = 80;
        
        for (int i=0; i<self.dataArr.count; i++) {
            NSDictionary *dict = self.dataArr[i];
            
            UIButton *item = [UIButton creatNormalButton:FCOLOR(@"#141414") contentAlig:0 font:PFSCMedium(12) title:dict[@"title"]];
            [item setImage:IMAGE(dict[@"image"]) forState:0];
            [item addTarget:self action:@selector(shareAction:) forControlEvents:UIControlEventTouchUpInside];
            [view addSubview:item];
            
            NSInteger col = i % 4;//第几列
            NSInteger row = i / 4;//第几行
            
            CGFloat x = 7 + col * (width);
            CGFloat y =  37 + row * (height + 20);
            
            item.frame = FRAME(x, y, width, height);
            
            [item layoutButtonWithEdgeInsetsStyle:MKButtonEdgeInsetsStyleTop imageTitleSpace:5];
        }
        
        [self layoutIfNeeded];
        
        
    }
    return self;
}

- (void)cancelAction{
    
    [self closeView];
}


- (void)shareAction:(UIButton *)sender{
    
    [self closeView];
    
    NSString *titleStr = sender.titleLabel.text;
    
    if ([titleStr isEqualToString:@"微信"]) {
        
        [self shareActionPlatform:SSDKPlatformTypeWechat];
        
    }else if ([titleStr isEqualToString:@"朋友圈"]){
        
        [self shareActionPlatform:SSDKPlatformSubTypeWechatTimeline];
        
    }else if ([titleStr isEqualToString:@"QQ"]){
        
        [self shareActionPlatform:SSDKPlatformSubTypeQQFriend];
        
    }else if ([titleStr isEqualToString:@"QQ空间"]){
        
        [self shareActionPlatform:SSDKPlatformSubTypeQZone];
        
    }else if ([titleStr isEqualToString:@"举报"]){
                
        EMOReportController *vc = EMOReportController.new;
        vc.titleStr = @"举报";
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
//        EMO_NOTIFICATION_OBJ(EMOCommenMethods.currentVC.class, EMOActionEventDynamicDetailRepor, @{});
        
    }else if ([titleStr isEqualToString:@"拉黑"]){
        
        [self joinBlackRequest];
        
    }else if ([titleStr isEqualToString:@"删除"]){
        
        WeakSelf
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"确定删除该条动态吗？" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
            [weakSelf deleteDynamicRequest];
        }];
        
        
    }
    
}


- (void)shareActionPlatform:(SSDKPlatformType)platformType{
    
    //创建分享参数
    NSMutableDictionary *shareParams = [NSMutableDictionary dictionary];
    NSString *url = @"http://www.yingling88.cn/#/home";
//    url = [url stringByAddingPercentEscapesUsingEncoding:NSUTF8StringEncoding];
    
    [shareParams SSDKSetupShareParamsByText:@"深夜的暖心港湾，用声音触碰你内心最柔软的地方！快来深入了解一下叭~" images:IMAGE(@"EMO_logo_1") url:URL(url) title:@"EMOAPP" type:SSDKContentTypeWebPage];

    [ShareSDK share:platformType parameters:shareParams onStateChanged:^(SSDKResponseState state, NSDictionary *userData, SSDKContentEntity *contentEntity, NSError *error) {
        if(error == nil) NSLog(@"分享成功...");
    }];
}

- (void)joinBlackRequest{
        
    [EMONetWork emo_post:api_user_black_add param:@{@"To_Account":@(self.ID)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            HUD(@"操作成功");
        }
    }];
    
}

- (void)deleteDynamicRequest{
        
    [EMONetWork emo_post:api_del_dynamic param:@{@"dynamic_id":@(self.ID)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            HUD(@"操作成功");
            EMO_NOTIFICATION_OBJ(EMOUserDetailController.class, EMOActionEventDeleteDaynmic, @{});
            
            [EMOCommenMethods.currentVC.navigationController popViewControllerAnimated:YES];
        }
    }];
    
}

@end
