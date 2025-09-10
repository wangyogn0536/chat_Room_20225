//
//  EMOUserDetailHeaderView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserDetailHeaderView.h"
#import "EMOUserInfoView.h"

@interface EMOUserDetailHeaderView ()

@property (nonatomic, strong) EMOUserInfoView   * infoView;

@end

@implementation EMOUserDetailHeaderView

- (EMOUserInfoView *)infoView{
    if (!_infoView) {
        _infoView = [[EMOUserInfoView alloc]init];
        [self addSubview:_infoView];
    }
    return _infoView;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = UIColor.whiteColor;
                
        [self.infoView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.bottom.mas_equalTo(0);
        }];
        
    }
    return self;
}

- (void)setInfoModel:(EMOUserInfoModel *)infoModel
{
        self.infoView.infoModel = infoModel;
    
}

@end
