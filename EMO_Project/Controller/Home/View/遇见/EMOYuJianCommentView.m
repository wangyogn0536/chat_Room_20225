//
//  EMOYuJianCommentView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOYuJianCommentView.h"

@interface SingleCommentView : UIView

@property(nonatomic,strong)UIImageView *iconImgView;

@property(nonatomic,strong)UILabel *titleLab;

@end

@implementation SingleCommentView

-(instancetype)init
{
    if (self=[super init])
    {
        
        [self addSubview:self.iconImgView];

        [self addSubview:self.titleLab];

        self.iconImgView.sd_layout
        .topSpaceToView(self, 0)
        .centerXEqualToView(self)
        .widthIs(54)
        .heightIs(58);
        
        self.titleLab.sd_layout
        .leftSpaceToView(self, 10)
        .rightSpaceToView(self, 10)
        .topSpaceToView(self.iconImgView, 5)
        .heightIs(27);

    }
    return self;
}


- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView=[UIImageView new];
        _iconImgView.contentMode=UIViewContentModeScaleAspectFit;
        _iconImgView.userInteractionEnabled=YES;

    }
    return _iconImgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(15) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}



@end

@interface EMOYuJianCommentView ()

@property (nonatomic, strong) UIScrollView * scrollView;

@end

@implementation EMOYuJianCommentView



- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.touchNoRespod=YES;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(217);
            make.height.mas_equalTo(217);
        }];
        
        UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
        titleLab.text=@"给对方评个价";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(25);
            make.top.mas_equalTo(self.mainView).offset(20);
        }];
        
        UIImageView * closeImgView =[UIImageView new];
        closeImgView.image=IMAGE(@"close");
        closeImgView.userInteractionEnabled=YES;
        closeImgView.contentMode=UIViewContentModeCenter;
        [self.mainView addSubview:closeImgView];
        
        [closeImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView).offset(-5);
            make.centerY.mas_equalTo(titleLab);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
        WS(weakSelf);
        [closeImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf closeView];
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock();
            }

        }];
        
        [self.mainView addSubview:self.scrollView];

        [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.top.mas_equalTo(titleLab.mas_bottom).offset(20);
            make.height.mas_equalTo(90);
        }];
        [self creatSubView];



        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
    }
    return self;
}
-(void)creatSubView
{
    for (UIView * view in self.scrollView.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);
    NSArray * array =@[@"不满意",@"一般",@"心动"];
    SingleCommentView * tempView;
    for (int a=0; a<array.count; a++)
    {
        SingleCommentView * priceView =[SingleCommentView new];
        priceView.titleLab.text=array[a];
        priceView.iconImgView.image=IMAGE(array[a]);
        priceView.tag=100+a;
        
        [self.scrollView addSubview:priceView];
        [priceView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf closeView];
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock();
            }
        }];
        
        if (tempView)
        {
            priceView.sd_layout
            .leftSpaceToView(tempView, 0)
            .centerYEqualToView(self.scrollView)
            .widthIs((KSCREEN_W-60)/3)
            .heightIs(90);
        }else
        {
            priceView.sd_layout
            .leftSpaceToView(self.scrollView, 0)
            .centerYEqualToView(self.scrollView)
            .widthIs((KSCREEN_W-60)/3)
            .heightIs(90);
        }
        tempView=priceView;
    }
    [self.scrollView setupAutoContentSizeWithRightView:tempView rightMargin:0];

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
@end
