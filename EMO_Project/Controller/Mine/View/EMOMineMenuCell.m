//
//  EMOMineMenuCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/16.
//

#import "EMOMineMenuCell.h"
#import "EMOMobileBindController.h"
#import "EMOMineRoomViewController.h"
#import "EMOAuthenticationSuccessVC.h"
#import "EMOAuthenticationFailedVC.h"
#import "EMOPasswordManagerVC.h"


@interface UserMenuSingleView : UIView

@property(nonatomic,strong)UIImageView * iconImageView;

@property(nonatomic,strong)UILabel * titleLab;

@end

@implementation UserMenuSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self creatViewSubViews];
    }
    return self;
}
-(void)creatViewSubViews
{
    [self addSubview:self.iconImageView];
    self.iconImageView.sd_layout
    .topSpaceToView(self, 15)
    .centerXEqualToView(self)
    .widthIs(25)
    .heightEqualToWidth();
    
    [self addSubview:self.titleLab];
    self.titleLab.sd_layout
    .leftSpaceToView(self, 10)
    .topSpaceToView(self.iconImageView, 5)
    .rightSpaceToView(self, 10)
    .heightIs(20);

}
#pragma mark lazy
- (UIImageView *)iconImageView
{
    if (!_iconImageView)
    {
        _iconImageView =[UIImageView new];
        _iconImageView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _iconImageView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}

@end

@interface EMOMineMenuCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIView * listView;

@property(nonatomic,strong)UIView * bgView1;

@property(nonatomic,strong)UILabel * titleLab1;

@property(nonatomic,strong)UIView * listView1;


@property(nonatomic,strong)UIButton * backimgView;

@end

@implementation EMOMineMenuCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self setupViews];
        [self creatListSubViews];
        [self creatListSubViews1];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.bgView];
    
    self.bgView.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .rightSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 10)
    .heightIs(85);
    
//    UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymenucell2")];
//    imgView.contentMode = UIViewContentModeScaleAspectFill;
//    self.bgView.backgroundColor = UIColor.redColor;
//    [self.bgView addSubview:imgView];

//    imgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);

    [self.bgView addSubview:self.listView];
    // 假设你的 UIImageView 名字是 coverImageView
    self.listView.layer.cornerRadius = 12;
    self.listView.layer.masksToBounds = YES; // 必须设置
    self.listView.layer.borderWidth = 1;
    self.listView.layer.borderColor = [UIColor whiteColor].CGColor;
    self.listView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);


    [self.contentView addSubview:self.bgView1];
    
    self.bgView1.sd_resetLayout
    .leftSpaceToView(self.contentView, 15)
    .rightSpaceToView(self.contentView, 15)
    .topSpaceToView(self.bgView, 10)
    .heightIs(140);

//    UIImageView *imgView1 = [[UIImageView alloc]initWithImage:IMAGE(@"mymenucell3")];
//    imgView1.contentMode = UIViewContentModeScaleToFill;
//    [self.bgView1 addSubview:imgView1];
//
//    imgView1.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);
    [self.bgView1 addSubview:self.listView1];
    self.listView1.layer.cornerRadius = 12;
    self.listView1.layer.masksToBounds = YES; // 必须设置
    self.listView1.layer.borderWidth = 1;
    self.listView1.layer.borderColor = [UIColor whiteColor].CGColor;
    self.listView1.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);

}
-(void)tapAction:(NSInteger)index
{
    EMOBaseController *vc;
    
//    vc = [NSClassFromString(@"EMOShopMainViewController") new];
//    vc = [NSClassFromString(@"EMOMemberCenterVC") new];
//    vc = [NSClassFromString(@"EMOFamilySquareVC") new];
//    vc = [NSClassFromString(@"EMOGiftDetailController") new];
//    vc = [NSClassFromString(@"EMOMainWalletVC") new];
//    vc = [NSClassFromString(@"EMORedPakgDetailVC") new];
    //        [EMOAPPTool toWebController:@"帮助中心" url:EMO_Help navi:YES];

    if (index == 10) {
        
        vc = [NSClassFromString(@"EMOMainWalletVC") new];


    }else if (index == 11){
        vc = [NSClassFromString(@"EMOCharmCalueVC") new];

    }else if (index == 12){
        
        vc = [NSClassFromString(@"EMOShopMainViewController") new];
    }else if (index == 13){
        vc = [NSClassFromString(@"EMOMemberCenterVC") new];
    }
    else if (index == 20){
        
        vc = [NSClassFromString(@"EMOGiftDetailController") new];
        
    }else if (index == 21){
        
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            EMOMineRoomViewController *vc = [[EMOMineRoomViewController alloc]init];
            vc.defaultIndex=1;
            vc.hidesBottomBarWhenPushed = YES;
            [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        }
        return;
    }else if (index == 22){
        
        vc = [NSClassFromString(@"EMOFamilySquareVC") new];
    }else if (index == 23){
        
        vc = [NSClassFromString(@"EMOSettingController") new];

    }else if (index == 24){
        
        vc = [NSClassFromString(@"EMOOrderViewController") new];
    }

    if (vc) {
        
        vc.hidesBottomBarWhenPushed = YES;
        [[EMOCommenMethods currentVC].navigationController pushViewController:vc animated:YES];

    }
//    else if ([titleStr isEqualToString:@"退出账号"]){
//
//        NSString *titleStr = @"您确定要退出登录吗?";
//
//        [EMOCommenMethods showAlertTitle:@"提 示" message:titleStr cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
//            [AppDelegate loginOutAction];
//        }];
//
//    }
}
- (void)openWeChat:(NSString *)url
{
     [[UIApplication sharedApplication]openURL:URL(url) options:@{}completionHandler:^(BOOL  success) { }];
}

-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);

//    NSArray * array =@[@"订单中心",@"个性商城",@"会员中心 ",@"礼物明细",@"红包记录",@"我的公会",@"收藏房间"];
    NSArray * array =@[@"金币账户",@"我的收益",@"个性商城",@"会员中心"];
    NSArray * imgArr =@[@"myjbzh",@"mywdsy",@"mygxsc",@"myhyzx"];
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<array.count; a++)
    {
        UserMenuSingleView * view =[UserMenuSingleView new];
        view.iconImageView.image=IMAGE(imgArr[a]);
        view.titleLab.text=FORMAT(@"%@",array[a]);
        view.tag=10+a;
        
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];

        [self.listView addSubview:view];

        view.sd_layout.heightIs(85);
        [views addObject:view];
        
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:4 verticalMargin:0 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];

}
-(void)creatListSubViews1
{
    for (UIView * view in self.listView1.subviews)
    {
        [view removeFromSuperview];
    }
    NSArray * array =@[@"礼物明细",@"我的房间",@"我的公会",@"设置",@"订单中心"];
    NSArray * imgArr =@[@"mylwmx",@"mywdfj",@"mywdgh",@"mysz",@"myddzx"];
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<array.count; a++)
    {
        UserMenuSingleView * view =[UserMenuSingleView new];
        view.iconImageView.image=IMAGE(imgArr[a]);
        view.titleLab.text=FORMAT(@"%@",array[a]);
        view.tag=20+a;
        [self.listView1 addSubview:view];
        WS(weakSelf);
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];

        view.sd_layout.heightIs(70);
        [views addObject:view];
        
    }
    [self.listView1 setupAutoWidthFlowItems:views withPerRowItemsCount:4 verticalMargin:0 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];

}

- (UIView *)bgView1
{
    if (!_bgView1)
    {
        _bgView1=[UIView new];
        _bgView1.backgroundColor=KClearColor;

    }
    return _bgView1;
}


- (UILabel *)titleLab1
{
    if (!_titleLab1)
    {
        _titleLab1=[UILabel labelWithFont:PFSCBold(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _titleLab1.text=@"更多服务";
    }
    return _titleLab1;
}

- (UIView *)listView1
{
    if (!_listView1)
    {
        _listView1=[UIView new];

    }
    return _listView1;
}



- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=KClearColor;

    }
    return _bgView;
}


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCBold(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"常用功能";
    }
    return _titleLab;
}

- (UIView *)listView
{
    if (!_listView)
    {
        _listView=[UIView new];
        _listView.backgroundColor=KClearColor;
    }
    return _listView;
}
- (UIButton *)backimgView
{
    if (!_backimgView)
    {
        _backimgView =[UIButton buttonWithTitle:@"切换账号" titleColor:@"#FFFFFF" font:PFSCRegular(16)];
        [_backimgView setBackgroundImage:IMAGE(@"lyqhzh") forState:0];
        [_backimgView addTouchHandler:^(UIButton * _Nonnull button) {
            NSString *titleStr = @"您确定要退出登录吗?";

            [EMOCommenMethods showAlertTitle:@"提 示" message:titleStr cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
                [AppDelegate loginOutAction];
            }];

        }];
    }
    return _backimgView;
}

@end
