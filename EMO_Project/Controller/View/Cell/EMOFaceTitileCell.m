//
//  EMOFaceTitileCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/23.
//

#import "EMOFaceTitileCell.h"

@implementation EMOFaceTitileCell

- (instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.faceLab=[UILabel new];
        [self.faceLab setTextAlignment:NSTextAlignmentCenter];
        [self addSubview:self.faceLab];
        [self.faceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(UIEdgeInsetsMake(0, 0, 0, 0));
        }];
    }
    return self;
}
@end
