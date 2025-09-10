//
//  EMOYuJianHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/10.
//

#import "EMOYuJianHeadView.h"

@interface EMOYuJianHeadView ()

@property(nonatomic,strong)UILabel * ruleLab;

@property(nonatomic,strong)UIImageView * segmentView;
@property(nonatomic,strong)UIButton * leftBtn;
@property(nonatomic,strong)UIButton * rightBtn;

@property(nonatomic,strong)UIButton * sexBtn;

@end

@implementation EMOYuJianHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.backgroundColor=KClearColor;
        [self addSubview:self.leftBtn];
        [self addSubview:self.segmentView];
//        [self.segmentView addSubview:self.leftBtn];
//        [self.segmentView addSubview:self.rightBtn];
        [self addSubview:self.sexBtn];

//        self.ruleLab.sd_layout
//        .leftSpaceToView(self, 15)
//        .centerYEqualToView(self)
//        .heightIs(20);
//        [self.ruleLab setSingleLineAutoResizeWithMaxWidth:100];
        
        self.leftBtn.sd_layout
            .leftSpaceToView(self, 15)
            .centerYEqualToView(self)
            .heightIs(44)
            .widthIs(60);

        self.segmentView.sd_layout
        .centerYEqualToView(self)
        .centerXEqualToView(self)
        .widthIs(166)
        .heightIs(48);
//
//        self.leftBtn.sd_layout
//        .leftSpaceToView(self.segmentView, 0)
//        .centerXEqualToView(self.segmentView)
//        .widthIs(100)
//        .heightIs(33);
//
//        self.rightBtn.sd_layout
//        .leftSpaceToView(self.leftBtn, 0)
//        .centerXEqualToView(self.segmentView)
//        .widthIs(100)
//        .heightIs(33);
//

        self.sexBtn.sd_layout
        .rightSpaceToView(self, 15)
        .centerYEqualToView(self)
        .heightIs(44)
        .widthIs(44);

    }
    return self;
}

- (UILabel *)ruleLab
{
    if (!_ruleLab)
    {
        _ruleLab =[UILabel labelWithFont:PFSCRegular(13) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _ruleLab.text =@"规则";
    }
    return _ruleLab;
}

-(void)changeSementStatus:(NSInteger)status
{
    dispatch_async(dispatch_get_main_queue(), ^{
        [UIView transitionWithView:self.segmentView duration:.5 options:UIViewAnimationOptionCurveLinear animations:^{
            [self.segmentView setImage:IMAGE(status==1?@"select_zhiai":@"select_xindong")];
        } completion:^(BOOL finished) {
            
        }];
    });
}
- (UIButton *)leftBtn
{
    if (!_leftBtn)
    {
        _leftBtn = [UIButton buttonWithImage:@"mycallnavback"];

        _leftBtn.tag=1001;
        WS(weakSelf);
        [_leftBtn addTouchHandler:^(UIButton * _Nonnull button) {
//            [weakSelf changeSementStatus:0];

            if (weakSelf.loveChangeBlock)
            {
                weakSelf.loveChangeBlock(0);
            }

        }];
    }
    return _leftBtn;
}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        _rightBtn.tag=1002;
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf changeSementStatus:1];

            if (weakSelf.loveChangeBlock)
            {
                weakSelf.loveChangeBlock(1);
            }
        }];
    }
    return _rightBtn;
}

- (UIImageView *)segmentView
{
    if (!_segmentView)
    {
        _segmentView =[UIImageView new];
        _segmentView.userInteractionEnabled=YES;
        
        [_segmentView setImage:IMAGE(@"myxdmym")];
//        [_segmentBtn setImage:IMAGE(@"select_zhiai") forState:UIControlStateSelected];
    }
    return _segmentView;
}
- (UIButton *)sexBtn
{
    if (!_sexBtn)
    {
        _sexBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        [_sexBtn setImage:IMAGE(@"mycpshaixuan") forState:UIControlStateNormal];
        [_sexBtn setImage:IMAGE(@"mycpshaixuan") forState:UIControlStateSelected];
        WS(weakSelf);
        [_sexBtn addTouchHandler:^(UIButton * _Nonnull button) {
            dispatch_async(dispatch_get_main_queue(), ^{
                [UIView transitionWithView:button duration:.5 options:UIViewAnimationOptionCurveLinear animations:^{
                    button.selected=!button.selected;

                } completion:^(BOOL finished) {
                    if (weakSelf.sexChangeBlock)
                    {
                        weakSelf.sexChangeBlock(button.selected?1:0);
                    }
                }];
            });
        }];

    }
    return _sexBtn;
}

@end
