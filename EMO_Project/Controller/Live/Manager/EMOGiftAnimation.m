//
//  EMOGiftAnimation.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/29.
//

#import "EMOGiftAnimation.h"

@implementation EMOGiftAnimation

+ (UIImageView*)animationGiftWithFromRect:(CGRect)from startPoint:(CGPoint)startPoint toRect:(CGRect)to giftBean:(EMOGiftModel *)gift micUser:(EMOUserInfo *)user superView:(nonnull UIView *)aView{
    if (to.size.width == 0) {
        return nil;
    }
    UIImageView * contentView = [UIImageView new];
    contentView.frame = from;
    [contentView emo_AFImage:gift.static_url placehoderImage:@" "];
    contentView.tag = user.user_id;
    
    CGPoint endPoitnt = CGPointMake(to.origin.x+ to.size.width/2, to.origin.y + to.size.height/2);
    
    CGFloat  height = startPoint.y - endPoitnt.y;
    CGFloat  width = startPoint.x - endPoitnt.x;

    CGPoint ceterPoint1 = CGPointMake(startPoint.x - width/2, startPoint.y - height /3);
    CGPoint ceterPoint2 = CGPointMake(startPoint.x - 2*width/3, startPoint.y - 2*height /3);
    
    
    UIBezierPath *path = [UIBezierPath bezierPath];
    [path moveToPoint:startPoint]; // 起点
    // 设置终点 和两个控制点（拐点）
    
    [path addCurveToPoint:endPoitnt controlPoint1:ceterPoint1 controlPoint2:ceterPoint2];
    
    //第二步：创建关键帧动画
    CAKeyframeAnimation *pathAnimation = [CAKeyframeAnimation animationWithKeyPath:@"position"];
    //pathAnimation.calculationMode = kCAAnimationPaced;// 我理解为节奏
    pathAnimation.fillMode = kCAFillModeForwards;
    pathAnimation.removedOnCompletion = NO;// 是否在动画完成后从 Layer 层上移除  回到最开始状态
    pathAnimation.duration = 1.0f;// 动画时间
    pathAnimation.delegate = (id)aView;
    pathAnimation.repeatCount = 1;// 动画重复次数```
    pathAnimation.path = path.CGPath;
    
    ///第三步：透明动画
    CABasicAnimation *opacityAnim = [CABasicAnimation animationWithKeyPath:@"opacity"];
    opacityAnim.fromValue = [NSNumber numberWithFloat:1.0];
    opacityAnim.toValue = [NSNumber numberWithFloat:0.0];
    opacityAnim.beginTime = 1.0;
    opacityAnim.duration = 2.0;
    opacityAnim.removedOnCompletion = NO;
    opacityAnim.fillMode = kCAFillModeForwards;
    
    //动画组
    CAAnimationGroup *animGroup = [CAAnimationGroup animation];
    animGroup.animations = [NSArray arrayWithObjects:pathAnimation, opacityAnim, nil];
    animGroup.duration = 3.0;
    animGroup.delegate = (id)aView;
    animGroup.fillMode = kCAFillModeForwards;
    animGroup.removedOnCompletion = NO;
    
    
    //第四步： 创建需要动画的篮球
    [contentView.layer addAnimation:animGroup forKey:[NSString stringWithFormat:@"myAnimation"]];// 添加动画
    [aView addSubview:contentView];
    
    return contentView;
}


@end
