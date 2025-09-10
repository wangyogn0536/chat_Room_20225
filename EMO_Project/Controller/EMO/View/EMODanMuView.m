//
//  EMODanMuView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMODanMuView.h"

@interface EMODanMuView ()

@property (nonatomic, strong) UILabel   * dmLab;

@end
@implementation EMODanMuView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.backgroundColor=KClearColor;
        [self addSubview:self.dmLab];
        self.dmLab.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        self.dmLab.circle=YES;
    }
    return self;
}
- (void)setDmTextStr:(NSString *)dmTextStr
{
    _dmTextStr=dmTextStr;
    self.dmLab.text=dmTextStr;
}
- (UILabel *)dmLab
{
    if (!_dmLab)
    {
        _dmLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
        _dmLab.backgroundColor=WhiteColor;
    }
    return _dmLab;
}

@end
