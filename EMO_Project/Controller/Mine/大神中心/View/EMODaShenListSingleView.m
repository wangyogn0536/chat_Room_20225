//
//  EMODaShenListSingleView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMODaShenListSingleView.h"

@interface EMODaShenListSingleView ()

@property (nonatomic, strong) UILabel * titleLab;

@property (nonatomic, strong) UILabel *contentLab;

@property(nonatomic,strong)UIImageView * switchImageView;

@property (nonatomic, strong) UIButton * switchBtn;

@property (nonatomic, strong) UILabel *changeLab;


@end
@implementation EMODaShenListSingleView

-(instancetype)initWithIsSwitch:(BOOL)isSwitch
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self creatViewSubViews:isSwitch];
    }
    return self;
}
-(void)creatViewSubViews:(BOOL)isSwitch
{
    
    [self addSubview:self.titleLab];
    self.titleLab.sd_layout
    .leftSpaceToView(self, 18)
    .topSpaceToView(self, 5)
    .heightIs(24);
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/3];
    
    [self addSubview:self.contentLab];
    self.contentLab.sd_layout
    .topSpaceToView(self.titleLab, 0)
    .leftSpaceToView(self, 18)
    .heightIs(20);
    [self.contentLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W-100];

    [self addSubview:self.switchBtn];
    self.switchBtn.sd_layout
    .rightSpaceToView(self, 15)
    .centerYEqualToView(self)
    .widthIs(50)
    .heightIs(31);
    
    [self addSubview:self.changeLab];
    self.changeLab.sd_layout
    .rightSpaceToView(self, 15)
    .centerYEqualToView(self)
    .widthIs(50)
    .heightIs(31);

    self.changeLab.circle=YES;
    self.changeLab.borderColor=FCOLOR(@"#916BFE");
    self.changeLab.borderWidth=.5;

    
    [self.changeLab setHidden:isSwitch];
    [self.switchBtn setHidden:!isSwitch];

}
- (void)setTitleStr:(NSString *)titleStr
{
    [self.titleLab setText:titleStr];
}
- (void)setContentStr:(NSString *)contentStr
{
    self.contentLab.text=KIFISNULL(contentStr);
}
- (void)setIsOpen:(BOOL)isOpen
{
    self.switchBtn.selected=isOpen;
}

#pragma mark lazy

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)changeLab
{
    if (!_changeLab)
    {
        _changeLab=[UILabel labelWithFont:PFSCRegular(15) textColor:@"#916BFE" textAlignment:NSTextAlignmentCenter];
        _changeLab.text=@"修改";
        WS(weakSelf);

        [_changeLab addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock();
            }
        }];
    }
    return _changeLab;
}


- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(11) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
        
    }
    return _contentLab;
}
- (UIButton *)switchBtn
{
    if (!_switchBtn)
    {
        _switchBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_switchBtn setImage:IMAGE(@"dashen_switch_close") forState:UIControlStateNormal];
        [_switchBtn setImage:IMAGE(@"dashen_switch_open") forState:UIControlStateSelected];
        WS(weakSelf);
        
        [_switchBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [UIView animateWithDuration:.5 animations:^{
                button.selected=!button.selected;
            }];
            if (weakSelf.switchBlock)
            {
                weakSelf.switchBlock(button.selected);
            }
            if (weakSelf.switchTagBlock)
            {
                weakSelf.switchTagBlock(weakSelf.tag,button.selected);
            }
        }];
    }
    return _switchBtn;
}

@end
