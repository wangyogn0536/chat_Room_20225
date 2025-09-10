//
//  EMOShopTitleHeadReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/4.
//

#import "EMOShopTitleHeadReusableView.h"


@implementation EMOShopTitleHeadReusableView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {

        [self addSubview:self.titleLab];
        self.titleLab.sd_layout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .bottomSpaceToView(self, 0)
        .heightIs(16);
        
        self.titleLab.text=@"热门推荐";

    }
    return self;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
@end
