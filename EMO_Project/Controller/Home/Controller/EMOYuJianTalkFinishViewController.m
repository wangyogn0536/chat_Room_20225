//
//  EMOYuJianTalkFinishViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOYuJianTalkFinishViewController.h"

#import "EMOHomeController.h"
#import "EMOReportController.h"

#import "EMOYuJianViewController.h"

@interface EMOYuJianTalkFinishViewController ()

@property (nonatomic, strong) UIScrollView * scrollView;

@property(nonatomic,strong)UIImageView * iconImgView;

@property(nonatomic,strong)UILabel *titleLab;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel *nameLab;

@property(nonatomic,strong)UILabel *tipLab;

@property(nonatomic,strong)UILabel *statusLab;

@property(nonatomic,strong)UIButton *leftBtn;

@property(nonatomic,strong)UIButton *rightBtn;

@property (nonatomic, assign) BOOL    is_follow;

/** 是否被拉黑  */
@property (nonatomic, assign) BOOL    is_black;

@end

@implementation EMOYuJianTalkFinishViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
    [self.view addGestureRecognizer:pan];

    self.fd_prefersNavigationBarHidden = NO;

    self.title=self.currentTypeStr;
    self.view.backgroundColor = FCOLOR(@"#f0f0f0");

    [self hbdbarShadowHidden];
    [self initUI];
    
    [self.userImgView emo_AFImage:self.isBoss?self.orderModel.play_avatar:self.orderModel.avatar placehoderImage:DEFAULT_USERHEAD];

    [self.nameLab setText:self.isBoss?self.orderModel.play_nickname:self.orderModel.nickname];
    
    [self.leftBtn setTitle:self.isBoss?@"聊一聊":@"关注" forState:0];
    [self.rightBtn setTitle:self.isBoss?@"再打给TA":@"聊一聊" forState:0];

    if (!self.isBoss) {
        [self getUserDetailRequest:self.orderModel.user_id];
    }
    
}
- (void)backBtnClick
{
    for (UIViewController *controller in self.navigationController.viewControllers) {
        if ([controller isKindOfClass:[EMOYuJianViewController class]]) {
           [self.navigationController popToViewController:controller animated:YES];
           return;
        }
        
    }
    [self.navigationController popToRootViewControllerAnimated:YES];
}

-(void)initUI
{
    [self.view addSubview:self.scrollView];

    [self.scrollView addSubview:self.iconImgView];

    [self.scrollView addSubview:self.titleLab];

    [self.scrollView addSubview:self.userImgView];

    [self.scrollView addSubview:self.nameLab];

    [self.scrollView addSubview:self.tipLab];

    [self.scrollView addSubview:self.statusLab];

    [self.scrollView addSubview:self.leftBtn];
    [self.scrollView addSubview:self.rightBtn];
    
    
    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    
    self.iconImgView.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .topSpaceToView(self.scrollView, 20)
    .widthIs(17)
    .heightIs(15);
    
    self.titleLab.sd_layout
    .leftSpaceToView(self.iconImgView, 5)
    .centerYEqualToView(self.iconImgView)
    .heightIs(23);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];
    
    self.userImgView.sd_layout
    .centerXEqualToView(self.scrollView)
    .topSpaceToView(self.scrollView, 70)
    .widthIs(96)
    .heightIs(96);
    self.userImgView.circle=YES;
    
    self.nameLab.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .rightSpaceToView(self.scrollView, 15)
    .topSpaceToView(self.userImgView, 10)
    .autoHeightRatio(0);

    
    self.tipLab.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .rightSpaceToView(self.scrollView, 15)
    .topSpaceToView(self.nameLab, 49)
    .autoHeightRatio(0);


    
    self.statusLab.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .rightSpaceToView(self.scrollView, 15)
    .topSpaceToView(self.tipLab, 25)
    .autoHeightRatio(0);

    self.leftBtn.sd_layout
    .leftSpaceToView(self.scrollView, (KSCREEN_W-208-15)/2)
    .topSpaceToView(self.statusLab, 15)
    .widthIs(104)
    .heightIs(48);
    
    self.rightBtn.sd_layout
    .leftSpaceToView(self.leftBtn, 15)
    .centerYEqualToView(self.leftBtn)
    .widthIs(104)
    .heightIs(48);

    self.leftBtn.cornerRadius=15;
    [self.leftBtn setBackgroundColor:FCOLOR(@"#F4F7FB")];

    self.rightBtn.cornerRadius=15;
    [self.rightBtn setBackgroundColor:FCOLOR(@"#916BFE")];

    [self.scrollView setupAutoContentSizeWithBottomView:self.leftBtn bottomMargin:10];

}
-(void)buttonActionWithTitle:(NSString *)titleStr
{
    if ([titleStr isEqualToString:@"再打给TA"])
    {
        EMOSkillModel * skillModel =[EMOSkillModel new];
        skillModel.name=self.orderModel.order_title;
        skillModel.unit=self.orderModel.unit;
        skillModel.skill_id=self.orderModel.skill_id;
        skillModel.set_price=self.orderModel.certification_skill_price;

        [self pushWithName:@"EMOGoOrderViewController" params:@{@"model":skillModel,@"userIdStr":self.orderModel.play_user_id,@"IsNeedToTalk":@(1)}];

    }else if ([titleStr isEqualToString:@"聊一聊"])
    {
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id=[EMOAPPTool chatUserID:self.isBoss?self.orderModel.play_user_id.integerValue:self.orderModel.user_id.integerValue];
        singleChatVC.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:singleChatVC animated:YES];

    }else if ([titleStr containsString:@"关注"])
    {
        WS(weakSelf);
        [EMONetWork emo_post:api_follower_operate param:@{@"user_id":self.orderModel.user_id} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc&&!CheckDictNull(response.data)){
                BOOL is_follow = [response.data[@"is_follow"] boolValue];
                [weakSelf.leftBtn setTitle:is_follow?@"取消关注":@"关注" forState:0];
            }
        }];
    }
}
- (void)getUserDetailRequest:(NSString *)userIdStr
{
    WS(weakSelf);

    [EMONetWork emo_get:api_user_is_follow param:@{@"user_id":KIFISNULL(userIdStr)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            weakSelf.is_follow = [response.data[@"is_follow"] boolValue];

            NSString * rcUserIdStr =[EMOAPPTool chatUserID:userIdStr.integerValue];
            [[RCCoreClient sharedCoreClient] getBlacklistStatus:rcUserIdStr success:^(int bizStatus) {
                
                if (bizStatus==0)
                {
                    weakSelf.is_black=1;
                }else
                {
                    weakSelf.is_black=0;
                }
            } error:^(RCErrorCode status) {
                
            }];
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.leftBtn setTitle:weakSelf.is_follow?@"取消关注":@"关注" forState:0];
            });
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

- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView=[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
        _iconImgView.userInteractionEnabled=YES;

        [_iconImgView setImage:IMAGE(@"警告icon")];
    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#C43449" textAlignment:NSTextAlignmentCenter];
        _titleLab.text=@"若对方骚扰,点这里举报TA！";
        
        WS(weakSelf);
        [_titleLab addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            EMOReportController *vc = EMOReportController.new;
            vc.titleStr = @"举报";
            [weakSelf.navigationController pushViewController:vc animated:YES];

        }];
    }
    return _titleLab;
}

- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView=[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFit;
        _userImgView.userInteractionEnabled=YES;

    }
    return _userImgView;
}
- (UILabel *)nameLab
{
    if (!_nameLab)
    {
        _nameLab =[UILabel labelWithFont:PFSCRegular(16) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    }
    return _nameLab;
}

- (UILabel *)tipLab
{
    if (!_tipLab)
    {
        _tipLab =[UILabel labelWithFont:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentCenter];
        _tipLab.text=@"如果对方骚扰你,可以点击左上角举报嗷~";
    }
    return _tipLab;
}

- (UILabel *)statusLab
{
    if (!_statusLab)
    {
        _statusLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
        _statusLab.text=@"连麦已结束";

    }
    return _statusLab;
}

- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn =[UIButton buttonWithTitle:@"聊一聊" titleColor:@"#999999" font:PFSCRegular(14)];
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf buttonActionWithTitle:button.titleLabel.text];

        }];
    }
    return _leftBtn;
}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn =[UIButton buttonWithTitle:@"再打给TA" titleColor:@"#FFFFFF" font:PFSCRegular(13)];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf buttonActionWithTitle:button.titleLabel.text];
        }];
    }
    return _rightBtn;
}

@end
