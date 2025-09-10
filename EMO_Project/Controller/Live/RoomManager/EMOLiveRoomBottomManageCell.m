//
//  EMOLiveRoomBottomManageCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomBottomManageCell.h"

#import "EMOLiveMenuSingleView.h"

@interface EMOLiveRoomBottomManageCell ()

@property(nonatomic,strong)EMOLiveMenuSingleView * menuView;

@end

@implementation EMOLiveRoomBottomManageCell

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        [self addSubview:self.menuView];
        [self.menuView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.bottom.mas_equalTo(self);
        }];
    }
    return self;
}
- (void)setContentStr:(NSString *)contentStr
{
    _contentStr=contentStr;
    self.menuView.contentStr=contentStr;
}
-(void)setTagHidden:(BOOL)isHidden
{
    [self.menuView setTagHidden:isHidden];
}

- (EMOLiveMenuSingleView *)menuView
{
    if (!_menuView)
    {
        _menuView =[EMOLiveMenuSingleView new];
    }
    return _menuView;
}
@end
