//
//  EMOSkillStatusViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOSkillStatusViewController.h"

#import "EMOSkillAuthStatusView.h"

#import "EMOSKillCenterViewController.h"

#import "EMOUserSkillListViewController.h"

#import "EMOSkillModel.h"

@interface EMOSkillStatusViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)EMOSkillAuthStatusView * statusView;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIButton * leftBtn;

@property(nonatomic,strong)UIButton * rightBtn;

@property(nonatomic,strong)EMOSkillModel *model;

@end

@implementation EMOSkillStatusViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
    [self.view addGestureRecognizer:pan];
    [self initUI];
    [self requestSKillStatus];
}
- (void)backBtnClick
{
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:[EMOSKillCenterViewController class]]) {
           [self.navigationController popToViewController:controller animated:YES];
           return;
        }
        if ([controller isKindOfClass:[EMOUserSkillListViewController class]]) {
           [self.navigationController popToViewController:controller animated:YES];
           return;
        }
        
    }
    [self.navigationController popViewControllerAnimated:YES];
}

-(void)requestSKillStatus
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_post:api_verify_skill_status param:@{@"skill_id":KIFISNULL(self.skillid),@"skill_category_id":KIFISNULL(self.skillcategoryid)
} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        [weakSelf.scrollView.mj_header endRefreshing];
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            EMOSkillModel *statusModel = [EMOSkillModel mj_objectWithKeyValues:response.data];
            [weakSelf.statusView changeStatus:statusModel];

            if (statusModel)
            {
                weakSelf.model=statusModel;
            }else
            {
                weakSelf.model=[EMOSkillModel new];
            }
            if ([statusModel.status isEqualToString:@"1"])
            {
                weakSelf.tipImgView.image=IMAGE(@"技能审核pic-通过");
                weakSelf.contentLab.text=@"恭喜您已成功完成该技能认证";

                if (![weakSelf.titleStr isEqualToString:@"新人引导"])
                {
                    weakSelf.rightBtn.sd_resetLayout
                    .rightSpaceToView(weakSelf.scrollView, 35)
                    .topSpaceToView(weakSelf.contentLab, 20)
                    .widthIs((KSCREEN_W-95)/2)
                    .heightIs(36);


                    weakSelf.leftBtn.sd_resetLayout
                    .leftSpaceToView(weakSelf.scrollView, 35)
                    .topSpaceToView(weakSelf.contentLab, 20)
                    .widthIs((KSCREEN_W-95)/2)
                    .heightIs(36);
                    
                    [weakSelf.rightBtn setHidden:NO];
                    [weakSelf.leftBtn setHidden:NO];

                    [weakSelf.leftBtn setTitle:@"取消认证" forState:0];
                    [weakSelf.rightBtn setTitle:@"修改资料" forState:0];

                }else
                {

                    weakSelf.leftBtn.sd_resetLayout
                    .centerXEqualToView(weakSelf.view)
                    .topSpaceToView(weakSelf.contentLab, 20)
                    .widthIs((KSCREEN_W-95)/2)
                    .heightIs(36);
                    
                    [weakSelf.leftBtn setHidden:NO];
                    [weakSelf.rightBtn setHidden:YES];

                    [weakSelf.leftBtn setTitle:@"取消认证" forState:0];

                }

            }else if ([statusModel.status isEqualToString:@"2"])
            {
                weakSelf.tipImgView.image=IMAGE(@"技能审核pic-认证失败");
                weakSelf.contentLab.text=KIFISNULL(statusModel.reason);
                
                weakSelf.rightBtn.sd_resetLayout
                .centerXEqualToView(weakSelf.view)
                .topSpaceToView(weakSelf.contentLab, 20)
                .widthIs((KSCREEN_W-95)/2)
                .heightIs(36);


                weakSelf.leftBtn.sd_resetLayout
                .leftSpaceToView(weakSelf.scrollView, 35)
                .topSpaceToView(weakSelf.contentLab, 20)
                .widthIs((KSCREEN_W-95)/2)
                .heightIs(36);
                
                [weakSelf.rightBtn setHidden:NO];
                [weakSelf.leftBtn setHidden:YES];

                [weakSelf.rightBtn setTitle:@"重新认证" forState:0];

            }else
            {
                weakSelf.tipImgView.image=IMAGE(@"技能审核pic");
                if ([statusModel.cert_type isEqualToString:@"1"]) {
                    weakSelf.contentLab.text=@"您的技能认证已提交审核，技能认证会在48小时内完成审核，请耐心等待";
                }else
                {
                    weakSelf.contentLab.text=@"您的资料修改已提交审核，资料修改会在48小时内完成审核，请耐心等待审核期间原资料依旧有效";
                }
                [weakSelf.rightBtn setHidden:YES];
                [weakSelf.leftBtn setHidden:YES];
            }
        }
    }];
}
-(void)touchActionBtn:(NSString *)title
{
    WS(weakSelf);

    if ([title isEqualToString:@"取消认证"])
    {
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"取消技能认证后，将会关闭接单权限,是否确定取消该技能认证？" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{ } sureBlock:^{
            [weakSelf cancleSKillVer];
        }];

    }else if ([title isEqualToString:@"重新认证"])
    {
        if ([self.titleStr isEqualToString:@"新人引导"])
        {
            [self commitPeopleSkillVer];
            
        }else
        {
            [self pushWithName:@"EMOYuJianSkillViewController" params:@{@"model":self.model,@"titleStr":KIFISNULL(self.titleStr),@"isUpdate":@(1)}];
        }

//        if ([self.titleStr isEqualToString:@"新人引导"])
//        {
//            [self commitPeopleSkillVer];
//        }else
//        {
//            [self commitSkillVer];
//        }
    }else if ([title isEqualToString:@"修改资料"])
    {
        if ([self.titleStr isEqualToString:@"新人引导"])
        {
            [self pushWithName:@"EMOUserGuideViewController" params:@{@"model":self.model,@"isUpdate":@(1)}];
        }else
        {
            [self pushWithName:@"EMOYuJianSkillViewController" params:@{@"model":self.model,@"titleStr":KIFISNULL(self.titleStr),@"isUpdate":@(1)}];
        }
    }
}
-(void)commitPeopleSkillVer
{
    NSDictionary * dict=@{@"id":KIFISNULL(self.model.skillId),@"skill_id":KIFISNULL(self.model.skill_id),@"skill_category_id":KIFISNULL(self.model.skill_category_id)};
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);

    [EMONetWork emo_post:api_verify_skill_new_verify param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            HUD(@"提交成功");
            [weakSelf requestSKillStatus];
        }
    }];
    
}

-(void)commitSkillVer
{
    NSDictionary * dict =@{@"voice_id":KIFISNULL(self.model.voice_id),
                           @"notice":KIFISNULL(self.model.notice),
                           @"voice_url":KIFISNULL(self.model.voice_url),
                           @"id":KIFISNULL(self.model.skillId)
    };
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);

    [EMONetWork emo_post:api_verify_skill_edit param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            HUD(@"提交成功");
            
            [weakSelf requestSKillStatus];
        }
    }];
}

-(void)cancleSKillVer
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_verify_skill_cancel param:@{@"skill_id":KIFISNULL(self.model.skill_id),@"id":KIFISNULL(self.model.skillId)} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] show];

        if (response.isSucc)
        {
            HUD(@"已取消认证");
            dispatch_time_t time =dispatch_time(DISPATCH_TIME_NOW, 1.5);
            dispatch_after(time, dispatch_get_main_queue(), ^{
                [weakSelf backBtnClick];
            });
        }
    }];
}

-(void)initUI
{
    self.title=@"认证小助手";
    
    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));


    [self.scrollView addSubview:self.statusView];
    [self.scrollView addSubview:self.tipImgView];
    [self.scrollView addSubview:self.contentLab];
    [self.scrollView addSubview:self.leftBtn];
    [self.scrollView addSubview:self.rightBtn];

    self.statusView.sd_layout
    .topSpaceToView(self.scrollView, 0)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(90);
        
    self.tipImgView.sd_layout
    .topSpaceToView(self.statusView, 40)
    .leftSpaceToView(self.scrollView, 80)
    .rightSpaceToView(self.scrollView, 80)
    .heightIs((KSCREEN_W-160)*.846);
        
    self.contentLab.sd_layout
    .leftSpaceToView(self.scrollView, 18)
    .rightSpaceToView(self.scrollView, 18)
    .topSpaceToView(self.tipImgView, 20)
    .autoHeightRatio(0);
    
    [self.contentLab setMaxNumberOfLinesToShow:0];
    
    
    self.rightBtn.sd_layout
    .rightSpaceToView(self.scrollView, 35)
    .topSpaceToView(self.contentLab, 20)
    .widthIs((KSCREEN_W-95)/2)
    .heightIs(36);

    self.rightBtn.borderColor=FCOLOR(@"#9774FE");
    self.rightBtn.borderWidth=.5;
    self.rightBtn.circle=YES;

    self.leftBtn.sd_layout
    .leftSpaceToView(self.scrollView, 35)
    .topSpaceToView(self.contentLab, 20)
    .widthIs((KSCREEN_W-95)/2)
    .heightIs(36);
    self.leftBtn.borderColor=FCOLOR(@"#ACACAC");
    self.leftBtn.borderWidth=.5;
    self.leftBtn.circle=YES;
    self.rightBtn.hidden=YES;
    self.leftBtn.hidden=YES;

    
    [self.scrollView setupAutoContentSizeWithBottomView:self.leftBtn bottomMargin:10];

}

- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        
        WS(weakSelf);
        _scrollView.mj_header=[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf requestSKillStatus];
        }];
    }
    return _scrollView;
}

- (EMOSkillAuthStatusView *)statusView
{
    if (!_statusView)
    {
        _statusView=[EMOSkillAuthStatusView new];
    }
    return _statusView;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
    }
    return _contentLab;
}
- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        [_tipImgView setImage:IMAGE(@"pic")];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn=[UIButton buttonWithTitle:@"取消" titleColor:@"#999999" font:PFSCRegular(15)];
        [_leftBtn setBackgroundColor:FCOLOR(@"#FFFFFF")];
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf touchActionBtn:button.titleLabel.text];
        }];

    }
    return _leftBtn;
}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithTitle:@"修改资料" titleColor:@"#FFFFFF" font:PFSCRegular(15)];
        [_rightBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf touchActionBtn:button.titleLabel.text];
        }];
    }
    return _rightBtn;
}
@end
