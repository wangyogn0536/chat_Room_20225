//
//  EMOFamilyCreatVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOFamilyCreatVC.h"
#import "EMOBindUserInfoVC.h"
#import "EMOAgreementOneView.h"

#import "EMOImageVerificationView.h"

@interface EMOFamilyCreatVC ()

@property (nonatomic, strong) UIImageView   * avatarView;

@property (nonatomic, copy) NSString   * avatar;

@property (nonatomic, strong) UITextField   * nameTF;

/* 手机号 **/
@property (nonatomic, strong) UITextField   * mobileTF;

@property (nonatomic, strong) UIButton   * subBtn;


@end

@implementation EMOFamilyCreatVC


- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
        
    self.fd_prefersNavigationBarHidden = NO;
    
    self.navigationItem.title = @"公会入驻";
    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"myghbk")];
    imgView.contentMode = 2;
    [self.view addSubview:imgView];
    
    UIView *contentView = [UIView new];
    contentView.backgroundColor = FCOLOR(@"#FFFFFF");
    contentView.yy_radius = 20;
    [self.view addSubview:contentView];
    
    
    [contentView addSubview:self.avatarView];
    UILabel * tiplab =[UILabel labelWithFont:PFSCRegular(12) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    tiplab.text=@"点此设置公会头像";
    [contentView addSubview:tiplab];

    UIView *nameView = [UIView new];
    nameView.backgroundColor = FCOLOR(@"#F6F7F9");
    [contentView addSubview:nameView];
    
    
    UITextField *nTF = [[UITextField alloc]init];
    nTF.attributedPlaceholder = [NSString attributed:@"请输入公会名称" color:FCOLOR(@"#BAC4DC") font:PFSCRegular(16)];
    nTF.font = PFSCMedium(16);
    nTF.textColor = FCOLOR(@"#333333");
    [nameView addSubview:nTF];
    _nameTF = nTF;

    
    UIView *mobileView = [UIView new];
    mobileView.backgroundColor = FCOLOR(@"#F6F7F9");
    [contentView addSubview:mobileView];
    
        
    UITextField *mTF = [[UITextField alloc]init];
    mTF.attributedPlaceholder = [NSString attributed:@"请输入手机号码" color:FCOLOR(@"#BAC4DC") font:PFSCRegular(16)];
    mTF.font = PFSCMedium(16);
    mTF.keyboardType = UIKeyboardTypeNumberPad;
    mTF.textColor = FCOLOR(@"#333333");

    [mobileView addSubview:mTF];
    _mobileTF = mTF;
    
    UIButton *submitBtn = [UIButton buttonWithImage:@"myghbtns"];
    [submitBtn setImage:IMAGE(@"myghbtns") forState:UIControlStateSelected];
    

    [submitBtn addTarget:self action:@selector(submitAction) forControlEvents:UIControlEventTouchUpInside];
    [contentView addSubview:submitBtn];
    _subBtn=submitBtn;
    [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
    [contentView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(223);
        make.left.mas_equalTo(36);
        make.right.mas_equalTo(-36);
        make.bottom.mas_equalTo(-41);
    }];

    [self.avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(30);
        make.centerX.mas_equalTo(0);
        make.width.height.mas_equalTo(80);
    }];
    self.avatarView.circle=YES;
    [tiplab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.avatarView.mas_bottom).offset(10);
        make.centerX.mas_equalTo(0);
        make.height.mas_equalTo(20);
    }];

    [nameView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(tiplab.mas_bottom).offset(17);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(43);
    }];
    [nTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.mas_equalTo(0);
        make.left.mas_equalTo(27);
        make.right.mas_equalTo(-27);
    }];

    [mobileView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(nameView.mas_bottom).offset(20);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(43);
    }];
    [mTF mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.bottom.mas_equalTo(0);
        make.left.mas_equalTo(27);
        make.right.mas_equalTo(-27);
    }];

    
    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(mobileView.mas_bottom).offset(40);
        make.left.mas_equalTo(42);
        make.right.mas_equalTo(-42);
        make.height.mas_equalTo(43);
    }];
}
// 登录
- (void)submitAction{
    [self.view endEditing:YES];

    if (KStringIsNull(_nameTF.text)) {
        HUD(@"请输入公会名称");
        return;
    }
    if (KStringIsNull(self.avatar)) {
        HUD(@"请设置公会图标");
        return;
    }
    
    if (_mobileTF.text.length != 11) {
        HUD(@"请输入正确的手机号码");
        return;
    }
    
    NSDictionary *dict = @{
        
        @"name":_nameTF.text,
        @"mobile":self.mobileTF.text,
        @"img_url":self.avatar,
        @"wx":self.mobileTF.text
        
    };
    
    [EMOHUDManager.shareInstance show];
    WS(weakSelf);
    [EMONetWork emo_post:api_creat_guild param:dict succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc) {
            HUD(@"操作成功");
            [weakSelf.navigationController popViewControllerAnimated:YES];
        }
    }];

}


- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
}
- (void)uploadImage:(UIImage *)image{
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"avatar"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            weakSelf.avatar = response.data[@"file"];
        }
    }];
    
}

- (void)choosePhotoAction{
    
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

    [EMOCommenMethods.currentVC presentViewController:vc animated:YES completion:nil];
    
    WS(weakSelf);
    [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

        UIImage *image = photos[0];
        weakSelf.avatarView.image = image;
        [weakSelf uploadImage:image];
    }];
    

}
- (UIImageView *)avatarView
{
    if (!_avatarView)
    {
        _avatarView=[[UIImageView alloc] initWithImage:IMAGE(@"myavatarbk")];
        WS(weakSelf);
        [_avatarView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf choosePhotoAction];
        }];
    }
    return _avatarView;
}

@end
