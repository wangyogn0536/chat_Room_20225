//
//  EMONewTJCollectionViewCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMONewTJCollectionViewCell.h"

#import "EMOUserView.h"

@interface EMONewTJCollectionViewCell ()

@property(nonatomic,strong)EMOUserView * userView;


@end
@implementation EMONewTJCollectionViewCell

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
    .heightIs(85);
}
- (void)setDataModel:(EMOBaseModel *)dataModel
{
    self.userView.dataModel=dataModel;
}
- (EMOUserView *)userView
{
    if (!_userView)
    {
        _userView=[EMOUserView new];
    }
    return _userView;
}

@end
