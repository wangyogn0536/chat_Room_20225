//
//  UITabBar+EMOBadge.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "UITabBar+EMOBadge.h"

#define TabbarItemNums  5.0    //tabbar的数量 如果是5个设置为5

@implementation UITabBar (EMOBadge)


//显示小红点
- (void)showBadgeOnItemIndex:(NSInteger)index count:(NSInteger)count
{
    //移除之前的小红点
    [self removeBadgeOnItemIndex:index];
    
    //新建小红点
    UIView *badgeView = [[UIView alloc]init];
    badgeView.tag = 888 + index;
    badgeView.layer.cornerRadius = 5.0;//圆形
    badgeView.backgroundColor = [UIColor redColor];//颜色：红色
    CGRect tabFrame = self.frame;
    
    //确定小红点的位置
    CGFloat percentX = (index + 0.6) / TabbarItemNums;
    CGFloat x = ceilf(percentX * tabFrame.size.width);
    CGFloat y = ceilf(0.1 * tabFrame.size.height);
    badgeView.frame = CGRectMake(x, y, 10.0, 10.0);//圆形大小为10
    badgeView.clipsToBounds = YES;
    
    
    UILabel * label =[UILabel new];
    label.font=PFSCRegular(10);
    label.textColor=UIColor.whiteColor;
    
    if (count>0)
    {
        label.text=FORMAT(@"%ld",count);
        [badgeView addSubview:label];
        [label mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(badgeView);
        }];
    }
    
    [self addSubview:badgeView];
}
 
//隐藏小红点
- (void)hideBadgeOnItemIndex:(NSInteger)index{
    //移除小红点
    [self removeBadgeOnItemIndex:index];
}
 
//移除小红点
- (void)removeBadgeOnItemIndex:(NSInteger)index{
    //按照tag值进行移除
    for (UIView *subView in self.subviews) {
        if (subView.tag == 888+index) {
            [subView removeFromSuperview];
        }
    }
}


@end
