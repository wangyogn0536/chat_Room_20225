//
//  EMOUserGuideViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOUserGuideViewController.h"

@interface EMOUserGuideViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UIButton * chooseBtn;

@property(nonatomic,strong)UIButton * commitBtn;

@end

@implementation EMOUserGuideViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
}

-(void)initUI
{
    self.title=@"新人引导";
    
    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];
    [self.view addSubview:self.commitBtn];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace+44+40+40, 0));

    self.commitBtn.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.view, 15)
    .bottomSpaceToView(self.view, kSafeBottomSpace+40)
    .heightIs(44);
    
    self.commitBtn.circle=YES;

    YYLabel * protocolLab = [[YYLabel alloc]init];
    protocolLab.textAlignment = NSTextAlignmentCenter;
    protocolLab.text = @"阅读并同意《EMO陪玩协议》";
    protocolLab.font = PFSCRegular(10);
    NSDictionary *attributes = @{NSForegroundColorAttributeName: FCOLOR(@"#999999")};
    NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc] initWithString:protocolLab.text attributes:attributes];
//    [self.view addSubview:protocolLab];
//    protocolLab.sd_layout
//    .bottomSpaceToView(self.commitBtn, 13)
//    .centerXEqualToView(self.view)
//    .heightIs(20)
//    .widthIs(160);
    [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《EMO陪玩协议》"] color:FCOLOR(@"#333333") backgroundColor:[UIColor clearColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
    {
        [EMOAPPTool toWebController:@"EMO陪玩协议" url:EMO_SKILL navi:YES];
    }];
    
//    [self.view addSubview:self.chooseBtn];
//    self.chooseBtn.sd_layout
//    .centerYEqualToView(protocolLab)
//    .rightSpaceToView(protocolLab, 0)
//    .heightIs(30)
//    .widthEqualToHeight();
//
//    protocolLab.attributedText = attribute;



    [self.scrollView addSubview:self.tipImgView];
    [self.scrollView addSubview:self.titleLab];
    [self.scrollView addSubview:self.contentLab];

    
    UIImage * image =IMAGE(@"pic");

    CGFloat scale =image.size.height/image.size.width;
    
    self.tipImgView.sd_layout
    .topSpaceToView(self.scrollView, 20)
    .leftSpaceToView(self.scrollView, 60)
    .rightSpaceToView(self.scrollView, 60)
    .heightIs((KSCREEN_W-120)*scale);
    
    self.titleLab.sd_layout
    .leftSpaceToView(self.scrollView, 18)
    .rightSpaceToView(self.scrollView, 18)
    .topSpaceToView(self.tipImgView, 20)
    .heightIs(20);
    
    self.contentLab.sd_layout
    .leftSpaceToView(self.scrollView, 18)
    .rightSpaceToView(self.scrollView, 18)
    .topSpaceToView(self.titleLab, 10)
    .autoHeightRatio(0);
    
    [self.contentLab setMaxNumberOfLinesToShow:0];
    [self.scrollView setupAutoContentSizeWithBottomView:self.contentLab bottomMargin:10];

    self.titleLab.text=@"新人引导的工作内容：";

    self.contentLab.text=@"1.接待新注册用户，引导用户更好的使用APP\n2.解答用户的各种问题";

}
-(void)commitSkillVer
{
    NSDictionary * dict;
    if (self.isUpdate)
    {
        dict =@{@"id":KIFISNULL(self.model.skillId),@"skill_id":KIFISNULL(self.model.skill_id),@"skill_category_id":KIFISNULL(self.model.skill_category_id)};
    }else
    {
        dict =@{@"id":@"0",@"skill_id":KIFISNULL(self.model.skillId),@"skill_category_id":KIFISNULL(self.model.skill_category_id)};
    }
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);

    [EMONetWork emo_post:api_verify_skill_new_verify param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            HUD(@"提交成功");
            [weakSelf pushWithName:@"EMOSkillStatusViewController" params:@{@"skillid":KIFISNULL(weakSelf.model.skillId),@"skillcategoryid":KIFISNULL(weakSelf.model.skill_category_id),@"titleStr":@"新人引导"}];
        }
    }];
    
}

- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
    }
    return _scrollView;
}


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}
- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"pic")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFit;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (UIButton *)commitBtn
{
    if (!_commitBtn)
    {
        _commitBtn=[UIButton buttonWithTitle:@"提交申请" titleColor:@"#FFFFFF" font:PFSCRegular(16)];
        [_commitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_commitBtn addTouchHandler:^(UIButton * _Nonnull button) {
//            if (!weakSelf.chooseBtn.selected)
//            {
//                HUD(@"请阅读并勾选同意《EMO开播协议》");
//                return;
//
//            }
            [weakSelf commitSkillVer];
        }];

    }
    return _commitBtn;
}

- (UIButton *)chooseBtn
{
    if (!_chooseBtn)
    {
        _chooseBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_chooseBtn setImage:IMAGE(@"EMO_room_btn_3") forState:UIControlStateNormal];
        [_chooseBtn setImage:IMAGE(@"EMO_room_btn_2") forState:UIControlStateSelected];
        WS(weakSelf);
        [_chooseBtn addTouchHandler:^(UIButton * _Nonnull button) {
            weakSelf.chooseBtn.selected=!weakSelf.chooseBtn.selected;
        }];
    }
    return _chooseBtn;
}

@end
