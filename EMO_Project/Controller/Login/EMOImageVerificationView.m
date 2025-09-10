//
//  EMOImageVerificationView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/14.
//

#import "EMOImageVerificationView.h"

#import "MF_Base64Additions.h"

#import "IQKeyboardManager.h"

@interface EMOImageVerificationView ()

@property (nonatomic,strong)UIView * bgView;

@property (nonatomic,strong)UIView * contentView;

@property (nonatomic, strong) UIImageView   * codeImgV;
@property (nonatomic, strong) UIButton   * changeBtn;

/* 验证码 **/
@property (nonatomic, strong) UITextField   * codeTF;
/* 验证码按钮 **/
@property (nonatomic, strong) UIButton   * codeBtn;

@property (nonatomic, strong) NSString   * img_code;

@property (nonatomic, strong) NSString   * codeUUid;

@end

@implementation EMOImageVerificationView

-(instancetype)init
{
    if (self=[super init])
    {

        self.frame = [UIScreen mainScreen].bounds;
        self.backgroundColor=KClearColor;

        [self addSubview:self.bgView];
        self.bgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);

        [self creatSubViewsLayout];
        [self getVerificationImage];

    }
    return self;
}

-(void)creatSubViewsLayout
{

    [self addSubview:self.contentView];
    self.contentView.sd_resetLayout
    .centerXEqualToView(self)
    .centerYEqualToView(self)
    .widthIs(272)
    .heightIs(149);
    self.contentView.cornerRadius=10;
    
    UILabel * titleLab =[UILabel labelWithText:@"图片验证" font:PFSCRegular(16) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    [self.contentView addSubview:titleLab];

    titleLab.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 10)
    .rightSpaceToView(self.contentView, 15)
    .heightIs(20);

    UIView *codeView =[UIView new];
    [self.contentView addSubview:codeView];
    [codeView addSubview:self.codeTF];

    codeView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(titleLab, 13)
    .widthIs(148)
    .heightIs(34);

    codeView.borderColor=FCOLOR(@"#999999");
    codeView.borderWidth=.5;
    codeView.cornerRadius=5;

    self.codeTF.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 10, 0, 10));

    [self.contentView addSubview:self.codeImgV];
    
    self.codeImgV.sd_resetLayout
    .leftSpaceToView(codeView, 9)
    .centerYEqualToView(codeView)
    .widthIs(80)
    .heightIs(30);

    [self.contentView addSubview:self.changeBtn];
    
    self.changeBtn.sd_resetLayout
    .topSpaceToView(self.codeImgV, 0)
    .centerXEqualToView(self.codeImgV)
    .widthIs(80)
    .heightIs(20);

    
    UIView *lineView =[UIView new];
    lineView.backgroundColor=FCOLOR(@"#999999");
    [self.contentView addSubview:lineView];
    lineView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.changeBtn, 0)
    .rightSpaceToView(self.contentView, 0)
    .heightIs(.5);

    
    UIView *lineView1 =[UIView new];
    lineView1.backgroundColor=FCOLOR(@"#999999");
    [self.contentView addSubview:lineView1];
    lineView1.sd_resetLayout
    .topSpaceToView(lineView, 0)
    .bottomSpaceToView(self.contentView, 0)
    .centerXEqualToView(self.contentView)
    .widthIs(.5);

    
    UIButton *cancleBtn=[UIButton creatNormalButton:FCOLOR(@"#999999") contentAlig:0 font:PFSCRegular(14) title:@"取消"];
    WS(weakSelf);
    [cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
        [weakSelf hidden];
    }];

    [self.contentView addSubview:cancleBtn];

    cancleBtn.sd_layout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(lineView, 0)
    .rightSpaceToView(lineView1, 0)
    .bottomSpaceToView(self.contentView, 0);
    

    [self.contentView addSubview:self.codeBtn];


    self.codeBtn.sd_layout
    .leftSpaceToView(lineView1, 0)
    .topSpaceToView(lineView, 0)
    .rightSpaceToView(self.contentView, 0)
    .bottomSpaceToView(self.contentView, 0);
}

-(void)getVerificationImage
{
    WS(weakSelf);
    [EMONetWork emo_get:api_system_verification param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSString * base64String=response.data[@"base64img"];
            weakSelf.img_code=response.data[@"img_code"];
            weakSelf.codeUUid=response.data[@"uuid"];
        
            base64String=[base64String stringByReplacingOccurrencesOfString:@"data:image/png;base64,"withString:@""];
            // 将base64字符串转为NSData
            NSData *decodeData = [NSData dataWithBase64String:base64String];
            // 将NSData转为UIImage
            UIImage *decodedImage = [UIImage imageWithData:decodeData];
            [weakSelf.codeImgV setImage:decodedImage];
            
        }
    }];
}
-(void)changeAction
{
    [self.codeTF resignFirstResponder];
    [self getVerificationImage];
}
-(void)commitAction
{
    [self.codeTF resignFirstResponder];

    if (self.codeTF.text.length == 0) {
        HUD(@"请输入图形码");
        return;
    }
//    NSString * tfCodeStr =[self.codeTF.text lowercaseString];
//    NSString * imgCodeStr =[self.img_code lowercaseString];

//    if (![tfCodeStr isEqualToString:imgCodeStr])
//    {
//        HUD(@"请输入正确的图形码");
//        return;
//    }

    [self hidden];
    if (self.finishBlock) {
        self.finishBlock(self.codeTF.text,self.codeUUid);
    }
}

- (void)hidden{
    [self endEditing:YES];
    [UIView animateWithDuration:0.3 animations:^{
        [self removeFromSuperview];
    }];
}
- (void)show{
    [[UIApplication sharedApplication].keyWindow addSubview:self];
    
    self.alpha = 0;
    [UIView animateWithDuration:0.5 delay:0.1 usingSpringWithDamping:0.5 initialSpringVelocity:10 options:UIViewAnimationOptionCurveLinear animations:^{
        self.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:.4f];
        self.alpha = 1;
    } completion:^(BOOL finished) {
        
    }];
}

#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
        [_bgView setBackgroundColor:KClearColor];
    }
    return _bgView;
}
- (UIView *)contentView
{
    if (!_contentView)
    {
        _contentView =[UIView new];
        _contentView.backgroundColor=WhiteColor;
    }
    return _contentView;
}

- (UITextField *)codeTF
{
    if (!_codeTF)
    {
        _codeTF=[[UITextField alloc]init];
        _codeTF.attributedPlaceholder = [NSString attributed:@"请填写图中图形码" color:FCOLOR(@"#9CA5B5") font:PFSCRegular(13)];
        _codeTF.font = PFSCRegular(13);
        _codeTF.textColor = FCOLOR(@"#141414");
    }
    return _codeTF;
}
- (UIButton *)codeBtn
{
    if (!_codeBtn)
    {
        _codeBtn=[UIButton creatNormalButton:FCOLOR(@"#0078FF") contentAlig:0 font:PFSCRegular(14) title:@"确认"];
        [_codeBtn addTarget:self action:@selector(commitAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _codeBtn;
}
- (UIButton *)changeBtn
{
    if (!_changeBtn)
    {
        _changeBtn=[UIButton creatNormalButton:FCOLOR(@"#999999") contentAlig:0 font:PFSCRegular(10) title:@"看不清？换一张"];
        [_changeBtn addTarget:self action:@selector(changeAction) forControlEvents:UIControlEventTouchUpInside];
    }
    return _changeBtn;
}



- (UIImageView *)codeImgV
{
    if (!_codeImgV)
    {
        _codeImgV =[UIImageView new];
        _codeImgV.contentMode=UIViewContentModeScaleAspectFill;
        _codeImgV.clipsToBounds=YES;
    }
    return _codeImgV;
}

@end
