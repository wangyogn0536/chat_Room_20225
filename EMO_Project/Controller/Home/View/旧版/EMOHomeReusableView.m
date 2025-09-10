//
//  EMOHomeReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOHomeReusableView.h"

@interface EMOHomeReusableView ()

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * titleBtn;

@end

@implementation EMOHomeReusableView

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        self.backgroundColor = UIColor.whiteColor;
        
        _titleBtn = [UIButton creatNormalButton:FCOLOR(@"#151C42") contentAlig:0 font:PFSCMedium(16) title:@"热门"];
        [_titleBtn setBackgroundImage:IMAGE(@"EMO_home_30") forState:0];
        [self addSubview:_titleBtn];
        
        [_titleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.centerY.mas_equalTo(0);
        }];
    }
    return self;
}

- (void)setTitleStr:(NSString *)titleStr{
    
    [_titleBtn setTitle:titleStr forState:0];
    
}

@end
