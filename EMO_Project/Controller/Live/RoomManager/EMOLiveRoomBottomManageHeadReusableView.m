//
//  EMOLiveRoomBottomManageHeadReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomBottomManageHeadReusableView.h"


@implementation EMOLiveRoomBottomManageHeadReusableView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self addSubview:self.titleLab];
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(15);
            make.top.mas_equalTo(self).offset(5);
            make.size.mas_equalTo(CGSizeMake(100, 23));
        }];

    }
    return self;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}


@end
