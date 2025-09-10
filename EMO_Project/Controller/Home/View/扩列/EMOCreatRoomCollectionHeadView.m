//
//  EMOCreatRoomCollectionHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/8.
//

#import "EMOCreatRoomCollectionHeadView.h"

@interface EMOCreatRoomCollectionHeadView ()

@property(nonatomic,strong)UIView * lineView;

@end

@implementation EMOCreatRoomCollectionHeadView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {

        [self addSubview:self.lineView];
        [self.lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(52);
            make.right.mas_equalTo(self).offset(-52);
            make.centerY.mas_equalTo(0);
            make.height.mas_equalTo(.5);
        }];
        
        [self addSubview:self.titleLab];
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self);
            make.centerX.mas_equalTo(self);
            make.size.mas_equalTo(CGSizeMake(50, 20));
        }];

    }
    return self;
}
- (void)setIsChoose:(BOOL)isChoose
{
    if (isChoose)
    {
        [self.lineView setHidden:YES];
        [self.titleLab setTextColor:FCOLOR(@"#333333")];
        self.titleLab.textAlignment=NSTextAlignmentLeft;
        [self.titleLab mas_updateConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self);
            make.left.mas_equalTo(15);
            make.size.mas_equalTo(CGSizeMake(50, 20));
        }];

    }else
    {
        [self.lineView setHidden:NO];
        self.titleLab.textAlignment=NSTextAlignmentCenter;
        [self.titleLab setTextColor:FCOLOR(@"#666666")];
        [self.titleLab mas_updateConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(self);
            make.centerX.mas_equalTo(self);
            make.size.mas_equalTo(CGSizeMake(50, 20));
        }];

    }
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentCenter];
        _titleLab.backgroundColor=WhiteColor;
    }
    return _titleLab;
}

- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView =[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#ECECEC");
    }
    return _lineView;
}
@end
