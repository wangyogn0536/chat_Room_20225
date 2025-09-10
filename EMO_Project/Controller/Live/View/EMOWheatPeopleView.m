//
//  EMOWheatPeopleView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMOWheatPeopleView.h"

@interface EMOWheatPeopleView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * buttonBtn;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * numLab;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * titleLab;

@end

@implementation EMOWheatPeopleView

- (instancetype)init
{
    self = [super init];
    if (self) {
        _buttonBtn=[[UIImageView alloc]initWithImage:IMAGE(@"room_requeSeat")];
        _buttonBtn.contentMode=UIViewContentModeScaleAspectFill;
        _buttonBtn.userInteractionEnabled=YES;
        [self addSubview:_buttonBtn];
        
        _titleLab = [UILabel labelWithText:@"申请列表" font:PFSCRegular(10) textColor:@"#FEFEFE" textAlignment:0];
        [self addSubview:_titleLab];
        
        _numLab = [UILabel labelWithText:@"10人排麦" font:PFSCRegular(8) textColor:@"#FEFEFE" textAlignment:0];
        [self addSubview:_numLab];
        
        [_buttonBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(28, 28));
            make.top.left.mas_equalTo(0);
        }];
        
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(1);
            make.left.mas_equalTo(30);
        }];
        
        [_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(33);
            make.top.mas_equalTo(16);
        }];
        
    }
    return self;
}

@end
