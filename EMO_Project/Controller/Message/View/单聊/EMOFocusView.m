//
//  EMOFocusView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/17.
//

#import "EMOFocusView.h"

@interface EMOFocusView ()

@property(nonatomic,strong)UILabel * titleLab;
@property(nonatomic,strong)UILabel * subTitleLab;
@property(nonatomic,strong)UIButton * closeBtn;
@property(nonatomic,strong)UIButton * focusBtn;
@end
@implementation EMOFocusView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.backgroundColor=UIColor.whiteColor;
        
        [self addSubview:self.titleLab];
        [self addSubview:self.subTitleLab];
        [self addSubview:self.closeBtn];
        [self addSubview:self.focusBtn];
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.top.equalTo(self).offset(10);

        }];
        
        [self.subTitleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self).offset(20);
            make.bottom.equalTo(self).offset(-10);

        }];
        
        [self.closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(self).offset(-10);
            make.size.mas_equalTo(CGSizeMake(35, 35));
        }];
        [self.focusBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.equalTo(self);
            make.right.equalTo(self.closeBtn.mas_left).offset(-10);
            make.size.mas_equalTo(CGSizeMake(55, 29));
        }];
    }
    return self;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[[UILabel alloc]init];
        _titleLab.font=PFSCBold(15);
        _titleLab.text=@"是否关注对方？";
        _titleLab.textColor=[UIColor blackColor];
    }
    return _titleLab;
}
- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab =[[UILabel alloc]init];
        _subTitleLab.font=PFSCMedium(12);
        _subTitleLab.text=@"陌生人消息只能发送10条哦~";
        _subTitleLab.textColor=[UIColor lightGrayColor];
    }
    return _subTitleLab;
}

- (UIButton *)focusBtn
{
    if (!_focusBtn)
    {
        _focusBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        [_focusBtn setImage:IMAGE(@"EMO_mess_10") forState:UIControlStateNormal];
        [_focusBtn addTarget:self action:@selector(foucus)];
    }
    return _focusBtn;
}

-(void)foucus
{
    if (self.focusBlock) {
        self.focusBlock();
    }
}

- (UIButton *)closeBtn
{
    if (!_closeBtn)
    {
        _closeBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        [_closeBtn setImage:IMAGE(@"EMO_mess_9") forState:UIControlStateNormal];
        [_closeBtn addTarget:self action:@selector(close)];
    }
    return _closeBtn;
}
-(void)close
{
    if (self.closeBlock) {
        self.closeBlock();
    }
}

@end
