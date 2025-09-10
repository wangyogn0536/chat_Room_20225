//
//  EMOLiveMenuSingleView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveMenuSingleView.h"

@interface EMOLiveMenuSingleView ()
/** icon  */
@property (nonatomic, strong) UIImageView   * iconImgView;

/** tag  */
@property (nonatomic, strong) UILabel   * tagLab;

@property (nonatomic, strong) UILabel   * titleLab;

@end
@implementation EMOLiveMenuSingleView


-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.iconImgView];
        [self addSubview:self.tagLab];
        [self addSubview:self.titleLab];
        
        [self.iconImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self);
            make.top.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(48, 48));
        }];
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(self);
            make.top.mas_equalTo(self.iconImgView.mas_bottom).offset(5);
            make.height.mas_equalTo(18);
        }];

        [self.tagLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self);
            make.left.mas_equalTo(self.iconImgView).offset(-16);

            make.size.mas_equalTo(SIZE(33, 12));
        }];

        self.tagLab.circle=YES;
    }
    return self;
}
- (void)setContentStr:(NSString *)contentStr
{
    _contentStr=contentStr;
    [self.iconImgView setImage:IMAGE(contentStr)];
    [self.titleLab setText:contentStr];
    if ([contentStr isEqualToString:@"房间上锁"])
    {
        [self.tagLab setText:@"已上锁"];
    }else
    {
        [self.tagLab setText:@"已开"];
    }
}
-(void)setTagHidden:(BOOL)isHidden
{
    [self.tagLab setHidden:isHidden];
}
- (UIImageView *)iconImgView
{
    if (!_iconImgView)
    {
        _iconImgView = [UIImageView new];
        _iconImgView.contentMode = UIViewContentModeScaleAspectFill;
        _iconImgView.clipsToBounds=YES;
    }
    return _iconImgView;

}
- (UILabel *)tagLab
{
    if (!_tagLab)
    {
        _tagLab = [UILabel labelWithText:@"已开" font:PFSCRegular(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        _tagLab.backgroundColor=FCOLOR(@"#916BFE");
    }
    return _tagLab;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab = [UILabel labelWithText:@"" font:PFSCRegular(12) textColor:@"#999999" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}

@end
