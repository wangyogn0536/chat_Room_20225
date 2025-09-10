//
//  EMOHomePipeiCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOHomePPCollectCell.h"

#import "EMOPPSingleView.h"

@interface EMOHomePPCollectCell ()

@property(nonatomic,strong)EMOPPSingleView * userView;


@end
@implementation EMOHomePPCollectCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{    
    [self.contentView addSubview:self.userView];
    
    self.userView.sd_resetLayout
    .leftSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 0)
    .rightSpaceToView(self.contentView, 0)
    .heightIs((KSCREEN_W-40)/2);
}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    self.userView.dataModel=dataModel;
}
- (EMOPPSingleView *)userView
{
    if (!_userView)
    {
        _userView=[EMOPPSingleView new];
    }
    return _userView;
}

@end
