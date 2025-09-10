//
//  EMOYujianTextChooseView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOYujianTextChooseView.h"

@interface EMOYujianTextChooseView ()

@property (nonatomic, strong) UILabel * titleLab;

@property(nonatomic,strong)UIImageView * arrowImageView;

@property (nonatomic, strong) UILabel *contentLab;

@end
@implementation EMOYujianTextChooseView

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
    
    [self addSubview:self.titleLab];
    self.titleLab.sd_layout
    .leftSpaceToView(self, 18)
    .centerYEqualToView(self)
    .heightIs(20);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];
    
    [self addSubview:self.arrowImageView];
    self.arrowImageView.sd_layout
    .rightSpaceToView(self, 20)
    .centerYEqualToView(self)
    .widthIs(8)
    .heightIs(10);
    
    [self addSubview:self.contentLab];
    self.contentLab.sd_layout
    .rightSpaceToView(self.arrowImageView, 8)
    .centerYEqualToView(self)
    .heightIs(20);
    [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];

}
- (void)setTitleStr:(NSString *)titleStr
{
    [self.titleLab setText:titleStr];
}
- (void)setContentStr:(NSString *)contentStr
{
    self.contentLab.text=KIFISNULL(contentStr);
}
- (void)setHiddenArrow:(BOOL)hiddenArrow
{
    self.arrowImageView.sd_resetLayout
    .rightSpaceToView(self, hiddenArrow?12:20)
    .centerYEqualToView(self)
    .widthIs(hiddenArrow?0:8)
    .heightIs(10);

}

#pragma mark lazy

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCMedium(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UIImageView *)arrowImageView
{
    if (!_arrowImageView)
    {
        _arrowImageView =[UIImageView new];
        _arrowImageView.image=IMAGE(@"mine_arrow");
        _arrowImageView.contentMode=UIViewContentModeScaleAspectFit;
        _arrowImageView.clipsToBounds=YES;
    }
    return _arrowImageView;
}
- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#666666" textAlignment:NSTextAlignmentRight];
    }
    return _contentLab;
}

@end
