//
//  EMOEmoStatesView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOEmoStatesView.h"

@interface EMOEmoStatesView ()

@property(nonatomic,strong)UIImageView * firstImgView;

@property(nonatomic,strong)UIImageView * secondImgView;
@end

@implementation EMOEmoStatesView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(0);
            make.right.mas_equalTo(self).offset(0);
            make.height.mas_equalTo(290+kTabBarHeight);
            make.bottom.equalTo(self.mas_bottom).offset(290+kTabBarHeight);

        }];
        self.mainView.cornerDirection=CornerDirectionLeftTop|CornerDirectionRightTop;
        self.mainView.cornerRadius=8;
        UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
        titleLab.text=@"选择当前情绪";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(20);
            make.top.mas_equalTo(self.mainView).offset(20);
        }];

        CGFloat imgW =(KSCREEN_W-60)/2;

        [self.mainView addSubview:self.firstImgView];
        [self.mainView addSubview:self.secondImgView];

        [self.firstImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mainView.mas_left).offset(20);
            make.height.width.mas_equalTo(imgW);
            make.top.equalTo(titleLab.mas_bottom).offset(30);
        }];
        [self.secondImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView.mas_right).offset(-20);
            make.height.width.mas_equalTo(imgW);
            make.top.equalTo(titleLab.mas_bottom).offset(30);
        }];

        if (USER.info.emoReceverStatus)
        {
            [self.firstImgView setImage:IMAGE(@"聊聊天-选中状态")];
            [self.secondImgView setImage:IMAGE(@"想静静-未选中")];
        }else
        {
            [self.firstImgView setImage:IMAGE(@"聊聊天-未选中")];
            [self.secondImgView setImage:IMAGE(@"想静静-选中")];
        }

        [self layoutIfNeeded];
                
    }
    return self;
}

-(void)tapAction:(NSInteger)tag
{
    if (tag==1)
    {
        [self.firstImgView setImage:IMAGE(@"聊聊天-选中状态")];
        [self.secondImgView setImage:IMAGE(@"想静静-未选中")];
        USER.info.emoReceverStatus = YES;
        
        [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];

    }else
    {
        [self.firstImgView setImage:IMAGE(@"聊聊天-未选中")];
        [self.secondImgView setImage:IMAGE(@"想静静-选中")];
        USER.info.emoReceverStatus = NO;
        [EMOAccountModel saveUerInfo: [USER.info mj_keyValues]];

    }
    if (self.selectBlock) {
        self.selectBlock(tag);
    }
    [self closeView];
}
- (UIImageView *)firstImgView
{
    if (!_firstImgView)
    {
        _firstImgView=[UIImageView new];
        _firstImgView.userInteractionEnabled=YES;
        _firstImgView.contentMode=UIViewContentModeScaleAspectFill;
        _firstImgView.clipsToBounds=YES;
        WS(weakSelf);
        _firstImgView.tag=1;
        [_firstImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];
    }
    return _firstImgView;
}
- (UIImageView *)secondImgView
{
    if (!_secondImgView)
    {
        _secondImgView=[UIImageView new];
        _secondImgView.userInteractionEnabled=YES;
        _secondImgView.contentMode=UIViewContentModeScaleAspectFill;
        _secondImgView.clipsToBounds=YES;
        WS(weakSelf);
        _secondImgView.tag=2;
        [_secondImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag];
        }];
    }
    return _secondImgView;
}


@end
