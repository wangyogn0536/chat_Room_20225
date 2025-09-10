//
//  EMOScanAlertView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOScanAlertView.h"

@interface EMOScanAlertView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * imgView;
/** <#statements#>  */
@property (nonatomic, assign) BOOL    is_buy;
/** <#statements#>  */
@property (nonatomic, strong) UIButton   * saveBtn;
@property (nonatomic, strong) UILabel   * titleLab;
@property (nonatomic, strong) UILabel   * detailLab;

@property (nonatomic, strong) UILabel   * label;


@end

@implementation EMOScanAlertView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        self.backgroundColor = UIColor.clearColor;
        
        UIView *view = UIView.new;
        view.backgroundColor = UIColor.whiteColor;
        view.yy_radius = 15;
        [self addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(25);
        }];
        
        
        UILabel *titleLab = [UILabel labelWithText:@"（请点击保存到手机相册）" font:PFSCBold(15) textColor:@"#3E321C" textAlignment:NSTextAlignmentCenter];
        [view addSubview:titleLab];
        _titleLab = titleLab;
        
        UILabel *detailLab = [UILabel labelWithText:@"保存或截图后打开微信扫码进群" font:PFSCBold(15) textColor:@"#3E321C" textAlignment:NSTextAlignmentCenter];
        [view addSubview:detailLab];
        _detailLab = detailLab;
        
        UILabel *label = [UILabel labelWithText:@"申请加入群聊" font:PFSCBold(15) textColor:@"#141414" textAlignment:NSTextAlignmentCenter];
        label.hidden = YES;
        [view addSubview:label];
        _label = label;
        
        UIButton *saveBtn = [UIButton creatNormalButton:FCOLOR(@"#ffffff") contentAlig:0 font:PFSCRegular(15) title:@"全麦赠送（1234金币）"];
        [saveBtn addTarget:self action:@selector(saveClickAction) forControlEvents:UIControlEventTouchUpInside];
        saveBtn.yy_radius = 20;
        saveBtn.backgroundColor = FCOLOR(@"#ffffff");
        [view addSubview:saveBtn];
        [saveBtn az_backgroundWithHorizontalColors:@[FCOLOR(@"#8B94FF"),FCOLOR(@"#E5A1FF")]];
        _saveBtn = saveBtn;
        
        [saveBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(240, 40));
            make.bottom.mas_equalTo(-15);
            make.centerX.mas_equalTo(0);
        }];

        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(12);
            make.centerX.mas_equalTo(0);
        }];
        
        [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(saveBtn.mas_top).offset(-16);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(19);
        }];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(saveBtn.mas_top).offset(-44);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(19);
        }];
        
        _imgView = [[UIImageView alloc]init];
        [self addSubview:_imgView];
        
        [_imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(147, 165));
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(0);
        }];
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_room_img_104"];
        [closeBtn addTarget:self action:@selector(closeClickAction) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:closeBtn];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.top.mas_equalTo(5);
            make.right.mas_equalTo(-5);
        }];
        
    }
    return self;
}

- (void)closeClickAction{
    
    [self dismiss];
    
}

- (void)alertResult:(NSDictionary *)dict{
    
    BOOL is_buy = [dict[@"is_buy"] boolValue];
    NSDictionary *info = dict[@"info"];
    
    _is_buy = is_buy;
    
    if (is_buy) {
        
        [_imgView emo_AFImage:info[@"img_url"] placehoderImage:@" "];
        [_saveBtn setTitle:@"保存并打开微信" forState:UIControlStateNormal];
        
    }else{
        
        [_imgView emo_AFImage:info[@"icon"] placehoderImage:@" "];
        
        [_imgView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(70);
            make.size.mas_equalTo(SIZE(100, 100));
            make.centerX.mas_equalTo(0);
        }];
        
        NSInteger price = [info[@"price"] integerValue];
        NSInteger count = [info[@"num"] integerValue];
        [_saveBtn setTitle:FORMAT(@"全麦赠送(%zd金币)",price*count) forState:0];

        _titleLab.text = @"全麦送礼后";
        _detailLab.text = @"即可查看群二维码";
        _label.hidden = NO;
    }
    
}

- (void)saveClickAction{
    
    if (!_is_buy) {
        
        NSDictionary *dict = @{
            @"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),
            @"eid":@(self.eid)
        };
        
        [EMOHUDManager.shareInstance show];
        
        [EMONetWork emo_post:api_room_ewm_send param:dict succ:^(EMOResponse * _Nonnull response) {
            
            [EMOHUDManager.shareInstance hide];
            
            if (response.isSucc) {
                
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomHOpenActivity, response.data);
                
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomActivity, @{});

                HUD(@"操作成功");
            }
        }];
        
        [self dismiss];
        return;
    }
    
    UIImageWriteToSavedPhotosAlbum(_imgView.image, self, @selector(image:didFinishSavingWithError:contextInfo:), (__bridge void *)self);

    
}

- (void)image:(UIImage *)image didFinishSavingWithError:(NSError *)error contextInfo:(void *)contextInfo
{
    
    NSLog(@"image = %@, error = %@, contextInfo = %@", image, error, contextInfo);
    
    if (!error) {
        HUD(@"操作成功");
        [WXApi openWXApp];
        
    }
    
    [self dismiss];
}

@end
