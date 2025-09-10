//
//  EMOEmoAlertPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOEmoAlertPopView.h"

@interface EMOEmoAlertPopView ()

@property (nonatomic, strong) UIImageView   * iconImgView;

@property (nonatomic, strong) UILabel   * contentLab;


@property (nonatomic, strong) UIButton   * cancleBtn;

@property (nonatomic, strong) UIButton   * sureBtn;

@end

@implementation EMOEmoAlertPopView

-(instancetype)initWithFrame:(CGRect)frame withStatesType:(EMOEmoAlertPopViewType)type
{
    if (self=[super initWithFrame:frame])
    {
        self.touchNoRespod=YES;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(30);
            make.right.mas_equalTo(self).offset(-30);
            make.height.mas_equalTo(208);
            make.bottom.equalTo(self.mas_bottom).offset(208);

        }];
        self.mainView.layer.cornerRadius=10;
        self.hiddenHeight=-(KSCREEN_H-248)/2;

        [self.mainView addSubview:self.iconImgView];
        [self.iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView.mas_centerX);
            make.top.mas_equalTo(self.mainView.mas_top).offset(-40);
            make.size.mas_equalTo(CGSizeMake(90, 90));
        }];

        
        [self.mainView addSubview:self.contentLab];
        
        [self.contentLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView.mas_right).offset(-10);
            make.left.mas_equalTo(self.mainView.mas_left).offset(10);
            make.top.mas_equalTo(self.iconImgView.mas_bottom).offset(20);
        }];
        [self.mainView addSubview:self.cancleBtn];
        
        [self.cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mainView.mas_left).offset(20);
            make.height.mas_equalTo(50);
            make.width.mas_equalTo((KSCREEN_W-115)/2);
            make.bottom.equalTo(self.mainView.mas_bottom).offset(-20);
        }];

        self.cancleBtn.cornerRadius=25;
        [self.mainView addSubview:self.sureBtn];
        
        [self.sureBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.cancleBtn.mas_right).offset(15);
            make.height.mas_equalTo(50);
            make.width.mas_equalTo((KSCREEN_W-115)/2);
            make.bottom.equalTo(self.mainView.mas_bottom).offset(-20);
        }];
        
        switch (type) {
            case EMOEmoAlertPopViewType_Receive:
                ///用户收到回复
                [self.iconImgView setImage:IMAGE(@"回复开聊弹窗表情")];
                [self.contentLab setText:@"EMO已经有回复啦\n选一个开聊吧~"];
                [self.cancleBtn setTitle:@"算了" forState:UIControlStateNormal];
                [self.sureBtn setTitle:@"去看看" forState:UIControlStateNormal];
                break;
                
            case EMOEmoAlertPopViewType_Cancle:
                ///回复时被销毁
                [self.iconImgView setImage:IMAGE(@"emo哭泣")];
                [self.contentLab setText:@"该EMO已被销毁"];
                [self.cancleBtn setTitle:@"不瞧了" forState:UIControlStateNormal];
                [self.sureBtn setTitle:@"去发一个" forState:UIControlStateNormal];

                break;
            case EMOEmoAlertPopViewType_Back:
                ///用户发出后退出提示
                [self.iconImgView setImage:IMAGE(@"查看弹窗表情icon")];
                [self.contentLab setText:@"EMO已经被很多人查看了\n要不再等等~"];
                [self.cancleBtn setTitle:@"算了" forState:UIControlStateNormal];
                [self.sureBtn setTitle:@"再等等" forState:UIControlStateNormal];

                break;
            case EMOEmoAlertPopViewType_Fail:
                ///回复已有聊天对象
                [self.iconImgView setImage:IMAGE(@"找到解药icon")];
                [self.contentLab setText:@"很遗憾，EMO主人已经找到了解药"];
                [self.cancleBtn setTitle:@"不瞧了" forState:UIControlStateNormal];
                [self.sureBtn setTitle:@"去发一个" forState:UIControlStateNormal];
                
                break;
            case EMOEmoAlertPopViewType_TimeOut:
                ///回复已有聊天对象
                [self.iconImgView setImage:IMAGE(@"emo哭泣")];
                [self.contentLab setText:@"抱歉，您的纸条没有引起 大家兴趣哦~"];
                [self.cancleBtn setTitle:@"算了" forState:UIControlStateNormal];
                [self.sureBtn setTitle:@"去发一个" forState:UIControlStateNormal];
                
                break;

                
            default:
                break;
        }
        
    }
    return self;
}
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView =[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
        _contentLab.numberOfLines=0;
    }
    return _contentLab;
}

- (UIButton *)cancleBtn
{
    if (!_cancleBtn)
    {
        _cancleBtn=[UIButton buttonWithTitle:@"" titleColor:@"#999999" font:PFSCRegular(14)];
        [_cancleBtn setBackgroundColor:FCOLOR(@"#F4F7FC")];
        WS(weakSelf);
        [_cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(0);
            }
            [weakSelf closeView];
        }];
    }
    return _cancleBtn;
}
- (UIButton *)sureBtn
{
    if (!_sureBtn)
    {
        _sureBtn=[UIButton buttonWithTitle:@"" titleColor:@"#FFFFFF" font:PFSCRegular(14)];
        [_sureBtn setBackgroundImage:IMAGE(@"emo_sure") forState:UIControlStateNormal];
        WS(weakSelf);
        [_sureBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(1);
            }
            [weakSelf closeView];

        }];

    }
    return _sureBtn;
}


//
@end
