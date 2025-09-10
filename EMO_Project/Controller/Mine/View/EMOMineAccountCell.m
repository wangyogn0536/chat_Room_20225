//
//  EMOMineAccountCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/16.
//

#import "EMOMineAccountCell.h"

@interface UserAccountSingleView : UIView

@property(nonatomic,strong)UIImageView * iconImageView;

@property (nonatomic, strong) UILabel *numberLabel;

@property(nonatomic,strong)UILabel * titleLab;

@end

@implementation UserAccountSingleView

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
    self.iconImageView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    
    [self addSubview:self.numberLabel];
    self.numberLabel.sd_layout
    .bottomSpaceToView(self , 10)
    .leftSpaceToView(self, 15)
    .heightIs(20);
    [self.numberLabel setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

//    [self addSubview:self.titleLab];
//    self.titleLab.sd_layout
//    .leftSpaceToView(self.iconImageView, 10)
//    .topSpaceToView(self.numberLabel, 0)
//    .rightSpaceToView(self, 10)
//    .heightIs(17);

}
#pragma mark lazy
- (UIImageView *)iconImageView
{
    if (!_iconImageView)
    {
        _iconImageView =[UIImageView new];
        _iconImageView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImageView.clipsToBounds=YES;
    }
    return _iconImageView;
}
- (UILabel *)numberLabel
{
    if (!_numberLabel)
    {
        _numberLabel=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
        _numberLabel.text=@"0";
    }
    return _numberLabel;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

@end

@interface EMOMineAccountCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIImageView * arrowImgView;

@property(nonatomic,strong)UIView * listView;

@end

@implementation EMOMineAccountCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.listView];
    
//    self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(10, 15, 0, 15));
//    self.bgView.cornerRadius=15;

//    [self.bgView addSubview:self.titleLab];
//
//    self.titleLab.sd_resetLayout
//    .leftSpaceToView(self.bgView, 20)
//    .topSpaceToView(self.bgView, 15)
//    .heightIs(18);
//
//    [self.titleLab setSingleLineAutoResizeWithMaxWidth:150];
    
//    [self.bgView addSubview:self.arrowImgView];
//
//    self.arrowImgView.sd_resetLayout
//    .rightSpaceToView(self.bgView, 20)
//    .centerYEqualToView(self.titleLab)
//    .widthIs(8)
//    .heightIs(10);
    
//    [self.bgView addSubview:self.listView];
    
    self.listView.sd_resetLayout
    .rightSpaceToView(self.contentView, 15)
    .leftSpaceToView(self.contentView, 15)
    .topSpaceToView(self.contentView, 0)
    .bottomSpaceToView(self.contentView, 0);
    

    [self creatListSubViews];

    
}

- (void)setJbString:(NSString *)jbString
{
    UserAccountSingleView * view =(UserAccountSingleView *)[self.listView viewWithTag:100];
    if ([view isKindOfClass:[UserAccountSingleView class]])
    {
        view.numberLabel.text=KIFISNULL(jbString);
    }
}
- (void)setSyString:(NSString *)syString
{
    UserAccountSingleView * view =(UserAccountSingleView *)[self.listView viewWithTag:101];
    if ([view isKindOfClass:[UserAccountSingleView class]])
    {
        view.numberLabel.text=KIFISNULL(syString);
    }

}
-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    NSArray * array =@[@"lyshouyi",@"lywodejinbi"];
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<array.count; a++)
    {
        UserAccountSingleView * view =[UserAccountSingleView new];
        view.iconImageView.image=IMAGE(array[a]);
        view.tag=100+a;
        WS(weakSelf);
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];

        [self.listView addSubview:view];

        view.sd_layout.heightIs(74);
        [views addObject:view];
        
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:2 verticalMargin:0 horizontalMargin:15 verticalEdgeInset:0 horizontalEdgeInset:0];

}
-(void)tapAction:(NSInteger)index
{
    EMOBaseController *vc ;

    if (index == 101) {
        
        vc = [NSClassFromString(@"EMOMainWalletVC") new];

    }else if (index == 100){
        ///魅力
        vc = [NSClassFromString(@"EMOCharmCalueVC") new];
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
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}

- (UIImageView *)arrowImgView
{
    if (!_arrowImgView)
    {
        _arrowImgView =[UIImageView new];
        [_arrowImgView setImage:IMAGE(@"mine_arrow")];
        _arrowImgView.contentMode=UIViewContentModeScaleAspectFit;
        _arrowImgView.clipsToBounds=YES;
    }
    return _arrowImgView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"我的账户";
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

@end
