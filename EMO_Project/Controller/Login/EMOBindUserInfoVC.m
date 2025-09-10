//
//  EMOBindUserInfoVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOBindUserInfoVC.h"
#import "AppDelegate+EMOMethod.h"

@interface EMOBindUserInfoVC ()

/* 头像 **/
@property (nonatomic, strong) UIImageView   * avatarView;
/** <#statements#>  */
@property (nonatomic, strong) UITextField   * nameTF;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    sex;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * avatarUrl;
/** <#statements#>  */
@property (nonatomic, strong) TZImagePickerController   * imagePickerVC;
@end

@implementation EMOBindUserInfoVC

- (void)viewDidLoad {
    [super viewDidLoad];
    
//    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_login_btn_5")];
//    imgView.contentMode = 2;
//    [self.view addSubview:imgView];
    
    UIImageView *avatarView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_logo_1")];
//    avatarView.backgroundColor = FCOLOR(@"#8886FF");
    avatarView.yy_radius = 50;
    avatarView.userInteractionEnabled = YES;
    [avatarView addTarget:self action:@selector(avatarChooseAction)];
    [self.view addSubview:avatarView];
    _avatarView = avatarView;

    UIButton *lab = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(12) title:@"自定义"];
    [lab setBackgroundImage:IMAGE(@"EMO_login_btn_8") forState:0];
    [self.view addSubview:lab];
    
    UITextField *nameTF = [[UITextField alloc]init];
    nameTF.textColor = FCOLOR(@"#141414");
    nameTF.font = PFSCRegular(15);
    nameTF.placeholder = @"请输入您的昵称";
    [self.view addSubview:nameTF];
    _nameTF = nameTF;
    
    UIView *lineView = [UIView new];
    lineView.backgroundColor = FCOLOR(@"#F7F8FB");
    [self.view addSubview:lineView];
    
    UIButton *tiaoBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(11) title:@"跳过"];
    tiaoBtn.yy_radius = 13;
    tiaoBtn.backgroundColor = RGBS(0x141414, 0.14);
    [tiaoBtn addTarget:self action:@selector(tiaoAction) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:tiaoBtn];
    
    UILabel *detailLab = [UILabel labelWithText:@"*确定性别后不可更改" font:PFSCRegular(12) textColor:@"#9CA5B5" textAlignment:NSTextAlignmentCenter];
    [self.view addSubview:detailLab];
    
    UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(16) title:@"完成"];
    submitBtn.backgroundColor = FCOLOR(@"#8A94FF");
    [submitBtn addTarget:self action:@selector(submitAction) forControlEvents:UIControlEventTouchUpInside];
    submitBtn.yy_radius = 30;
    [self.view addSubview:submitBtn];
    
//    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.top.right.mas_equalTo(0);
//    }];
    
    [avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kNavHeight + 27);
        make.size.mas_equalTo(SIZE(100, 100));
        make.centerX.mas_equalTo(0);
    }];
    
    [lab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.size.mas_equalTo(SIZE(60, 30));
        make.bottom.mas_equalTo(avatarView.mas_bottom);
        make.centerX.mas_equalTo(avatarView.mas_centerX);
    }];

    
    [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(52);
        make.right.mas_equalTo(-52);
        make.top.mas_equalTo(avatarView.mas_bottom).offset(97);
        make.height.mas_equalTo(1);
    }];
    
    [nameTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(67);
        make.right.mas_equalTo(-67);
        make.bottom.mas_equalTo(lineView.mas_top);
        make.height.mas_equalTo(40);
    }];

    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(lineView.mas_bottom).offset(128);
        make.left.mas_equalTo(40);
        make.right.mas_equalTo(-40);
        make.height.mas_equalTo(60);
    }];
    
    [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.height.mas_equalTo(14);
        make.bottom.mas_equalTo(submitBtn.mas_top).offset(-36);
        make.centerX.mas_equalTo(0);
    }];
    
    [tiaoBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(kStatusBarHeight + 10);
        make.size.mas_equalTo(SIZE(55, 25));
        make.right.mas_equalTo(-15);
    }];
    
    NSArray *arr = @[
        @{
            @"title":@"     男生",
            @"gender":@"EMO_boy_img",
        },
        @{
            @"title":@"     女生",
            @"gender":@"EMO_girl_img",
        },
    
    ];
    
    self.sex = _model.sex;
    
    
    for (int i=1; i<3; i++) {
        
        NSDictionary *dict = arr[i-1];
        UIButton *button = [UIButton creatNormalButton:FCOLOR(@"#141414") contentAlig:0 font:PFSCRegular(15) title:dict[@"title"]];
        [button setImage:IMAGE(@"EMO_login_btn_6") forState:UIControlStateNormal];
        [button setImage:IMAGE(@"EMO_login_btn_7") forState:UIControlStateSelected];
        button.tag = 1000+i;
        [button addTarget:self action:@selector(selectGenderAction:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:button];

        if (_model.sex == 1 && i==1) {
            button.selected = YES;
        }
        
        if (_model.sex == 2 && i==2) {
            button.selected = YES;
        }
        
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(85, 28));
            if (i==1) {
                make.left.mas_equalTo(72);
            }else{
                make.right.mas_equalTo(-70);
            }
            make.bottom.mas_equalTo(submitBtn.mas_top).offset(-66);
        }];
        
        UIImageView *genderImg = [[UIImageView alloc]initWithImage:IMAGE(dict[@"gender"])];
        genderImg.userInteractionEnabled = YES;
        [button addSubview:genderImg];
        
        [genderImg mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(0);
            make.left.mas_equalTo(37);
        }];
    }
    
    [self.avatarView sd_setImageWithURL:URL(self.model.avatar) placeholderImage:DEFAULT_USER_HEADIMG];
    self.avatarUrl = self.model.avatar;
    nameTF.text = self.model.nickname;
    
    [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];

}

-(void)textEditChanged:(NSNotification *)notification{
    
    UITextField *textField = (UITextField *)notification.object;
    NSString *toBeString = textField.text;
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage]; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { //简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        //没有高亮选择的字，则对已输入的文字进行字数统计和限制
        if (!position) {
            if(toBeString.length > 10) {
                textField.text = [toBeString substringToIndex:10];
                HUD(@"不能超过10个字符");
            }

        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 10) {
            textField.text= [toBeString substringToIndex:10];
            HUD(@"不能超过10个字符");
        }
    }
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];

}

- (void)viewDidAppear:(BOOL)animated {
    [super viewDidAppear:animated];
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = NO;
    }

        
}

- (void)viewDidDisappear:(BOOL)animated{
    [super viewDidDisappear:animated];
    
    if([self.navigationController respondsToSelector:@selector(interactivePopGestureRecognizer)]) {
        self.navigationController.interactivePopGestureRecognizer.enabled = YES;
    }
    
    
}

- (TZImagePickerController *)imagePickerVC{
    if (!_imagePickerVC) {
        TZImagePickerController *vc = [[TZImagePickerController alloc]init];
        vc.maxImagesCount = 1;
        vc.alwaysEnableDoneBtn = NO;
        vc.allowPickingVideo = NO;
        vc.allowPickingGif = YES;
        vc.showSelectBtn = NO;
        vc.allowCrop = YES;
        vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
        vc.scaleAspectFillCrop = YES;
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        vc.allowTakePicture = YES;
        vc.allowCameraLocation = NO;
         
        _imagePickerVC = vc;
    }
    return _imagePickerVC;
}

- (void)avatarChooseAction{
    
    [self presentViewController:self.imagePickerVC animated:YES completion:nil];
    WeakSelf;
    [self.imagePickerVC setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {
        UIImage *image = photos[0];
        weakSelf.avatarView.image = image;
       
        [weakSelf uploadImage:image];
    }];
    
}

- (void)uploadImage:(UIImage *)image{
    
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"avatar"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            weakSelf.avatarUrl = response.data[@"file"];
            HUD(@"操作成功");
        }else{
            HUD(@"操作失败");
        }
        
    }];
    
}


// 跳过
- (void)tiaoAction{
    
    [AppDelegate switchRootViewController:@"EMOTabbarController"];
    
}


// 提交
- (void)submitAction{
    
    [self.view endEditing:YES];
    
    if (_nameTF.text.length == 0) {
        HUD(@"请输入你的昵称");
        return;
    }
    
    NSDictionary *dict = @{
        @"nickname":self.nameTF.text,
        @"sex":@(self.sex),
        @"avatar":KIFISNULL(self.avatarUrl),
    };
    
    WS(weakSelf);
    [EMONetWork emo_post:api_update_user_info param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            USER.info.avatar = weakSelf.avatarUrl;
            USER.info.sex = weakSelf.sex;
            USER.info.nickname = weakSelf.nameTF.text;
            
            [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];
    
            [AppDelegate switchRootViewController:@"EMOTabbarController"];
                
        }
    }];
    
}


- (void)selectGenderAction:(UIButton *)sender{
    for (int i=1; i<3; i++) {
        UIButton *button = [self.view viewWithTag:1000+i];
        button.selected = NO;
    }
    sender.selected = YES;
    
    self.sex = sender.tag - 1000;
}

@end
