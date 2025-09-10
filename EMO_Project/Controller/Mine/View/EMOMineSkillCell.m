//
//  EMOMineSkillCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/16.
//

#import "EMOMineSkillCell.h"

#import "EMOUserAuthPopView.h"

@interface UserSkillSingleView : UIView

@property(nonatomic,strong)UIImageView * iconImageView;

@property (nonatomic, strong) UILabel * titleLab;

@property(nonatomic,strong)UIImageView * arrowImageView;

@property (nonatomic, strong) UILabel *contentLab;

@end

@implementation UserSkillSingleView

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
    .leftSpaceToView(self, 15)
    .centerYEqualToView(self)
    .widthIs(25)
    .heightIs(25);
    
    [self addSubview:self.titleLab];
    self.titleLab.sd_layout
    .leftSpaceToView(self.iconImageView, 10)
    .centerYEqualToView(self)
    .heightIs(20);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];
    
    [self addSubview:self.arrowImageView];
    self.arrowImageView.sd_layout
    .rightSpaceToView(self, 11)
    .centerYEqualToView(self)
    .widthIs(12)
    .heightIs(16);
    
    [self addSubview:self.contentLab];
    self.contentLab.sd_layout
    .rightSpaceToView(self.arrowImageView, 2)
    .centerYEqualToView(self)
    .heightIs(20);
    [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

}
#pragma mark lazy

- (UIImageView *)iconImageView
{
    if (!_iconImageView)
    {
        _iconImageView =[UIImageView new];
        _iconImageView.image=IMAGE(@"mine_renzheng");
        _iconImageView.contentMode=UIViewContentModeScaleAspectFill;

    }
    return _iconImageView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"认证才艺";
    }
    return _titleLab;
}
- (UIImageView *)arrowImageView
{
    if (!_arrowImageView)
    {
        _arrowImageView =[UIImageView new];
        _arrowImageView.image=IMAGE(@"myminemore");
        _arrowImageView.contentMode=UIViewContentModeScaleAspectFit;
        _arrowImageView.clipsToBounds=YES;
    }
    return _arrowImageView;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentRight];
    }
    return _contentLab;
}

@end

@interface EMOMineSkillCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UserSkillSingleView * rzView;

@end

@implementation EMOMineSkillCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self.contentView addSubview:self.bgView];
        
        self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 16, 0, 16));

        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"mymenucell1")];
//        imgView.contentMode = UIViewContentModeScaleToFill;
        [self.contentView addSubview:imgView];

        imgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 16, 0, 16));
        // 假设你的 UIImageView 名字是 coverImageView
        imgView.layer.cornerRadius = 12;
        imgView.layer.masksToBounds = YES; // 必须设置
        imgView.layer.borderWidth = 1;
        imgView.layer.borderColor = [UIColor whiteColor].CGColor;
        [self.bgView addSubview:self.rzView];

        self.rzView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);

//        self.bgView.cornerRadius=15;
        [self creatListSubViews:NO];

    }
    return self;
}
- (void)setIsSkillAuth:(BOOL)isSkillAuth
{
    _isSkillAuth=isSkillAuth;
    
    [self creatListSubViews:isSkillAuth];
}

-(void)creatListSubViews:(BOOL)isAuth
{
    for (UIView * view in self.bgView.subviews)
    {
        [view removeFromSuperview];
    }
    NSArray * array =@[@"myrenzheng"];
    if (self.isSkillAuth)
    {
        array =@[@"myrenzheng",@"myrenzheng"];
    }
    NSMutableArray * views =[NSMutableArray array];
    WS(weakSelf);
    for (int a=0; a<array.count; a++)
    {
        UserSkillSingleView * view =[UserSkillSingleView new];
        view.iconImageView.image=IMAGE(array[a]);
        if (a==1)
        {
            view.contentLab.text=@"大神中心";
            view.titleLab.text=@"我的才艺";
        }else
        {
            view.contentLab.text=@"认证小助手";
            view.titleLab.text=@"认证才艺";

        }
        
        view.tag=10+a;
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];
        [self.bgView addSubview:view];

        view.sd_layout.heightIs(45);
        [views addObject:view];
    }
    [self.bgView setupAutoWidthFlowItems:views withPerRowItemsCount:1 verticalMargin:5 horizontalMargin:0 verticalEdgeInset:5 horizontalEdgeInset:0];
}
- (UserSkillSingleView *)rzView{
    if (!_rzView)
    {
        _rzView=[UserSkillSingleView new];
        _rzView.iconImageView.image=IMAGE(@"myrenzheng");
        _rzView.contentLab.text=@"认证小助手";
        WS(weakSelf);
        [_rzView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];
    }
    return _rzView;
}
-(void)tapAction:(NSInteger)index
{
    EMOBaseController *vc;
    
    if (index==11) {
        vc = [NSClassFromString(@"EMODaShenViewController") new];
    }else{
        vc= [NSClassFromString(@"EMOSKillCenterViewController") new];
    }
    if (vc) {
        vc.hidesBottomBarWhenPushed = YES;
        [[EMOCommenMethods currentVC].navigationController pushViewController:vc animated:YES];
    }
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

@end
