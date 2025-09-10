//
//  EMOUserAuthPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOUserAuthPopView.h"

@interface EMOUserAuthPopView ()

@property(nonatomic,strong)UIImageView * bgImgView;

@property(nonatomic,strong)UIButton * chooseBtn;
@end
@implementation EMOUserAuthPopView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = KClearColor;

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(45);
            make.right.mas_equalTo(self).offset(-45);
            make.height.mas_equalTo((KSCREEN_W-90)*1.33);
//            make.center.mas_equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset((KSCREEN_W-90)*1.33);

        }];
        
        self.hiddenHeight=-(KSCREEN_H-((KSCREEN_W-90)*1.33))/2;
        [self.mainView addSubview:self.bgImgView];
        
        [self.bgImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(UIEdgeInsetsZero);
        }];
        
        CGFloat imgW =KSCREEN_W-90;
        CGFloat imgH =imgW*1.33;
    
        [self.mainView addSubview:self.chooseBtn];
        
        [self.chooseBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.bgImgView.mas_left).mas_offset(kScale_Width(60));
            make.bottom.mas_equalTo(self.mainView.mas_bottom).mas_offset(-imgH*.044);
            make.size.mas_equalTo(CGSizeMake(30, 30));
        }];
        
        [self layoutIfNeeded];
                
    }
    return self;
}
/**获取点击的点以及响应的视图*/
-(void) touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    [super touchesBegan:touches withEvent:event];
    UITouch *touch = [touches anyObject];
    /**点触位置的响应视图*/
    
    CGFloat imgW =KSCREEN_W-90;
    CGFloat imgH =(KSCREEN_W-90)*1.33;
    BOOL input =[self point:[touch locationInView:self.bgImgView] IsInFrame:CGRectMake(imgW*.077, imgH*.77, imgW-2*(imgW*.077), imgH*.105)];
    if (input)
    {
        if (!self.chooseBtn.selected)
        {
            HUD(@"请先阅读并同意《EMO用户协议》");
            return;
        }
        
        UIViewController *vc = [NSClassFromString(@"EMOAuthenticationVC") new];
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];

        [self closeView];
    }
    
    BOOL input1 =[self point:[touch locationInView:self.bgImgView] IsInFrame:CGRectMake(imgW*.315, imgH*.902, imgW*.441, imgH*.05)];
    if (input1)
    {
        [self setHidden:YES];
        [EMOAPPTool toRootWebController:@"EMO用户协议" url:EMO_Agreement navi:YES Success:^{
            dispatch_async(dispatch_get_main_queue(), ^{
                [self setHidden:NO];
            });
        }];
    }

    
}

//判断一个点是否在某个范围内
-(BOOL)point:(CGPoint)point IsInFrame:(CGRect)frame{
    
    CGMutablePathRef pathRef=CGPathCreateMutable();
    CGPathMoveToPoint(pathRef, NULL, frame.origin.x, frame.origin.y);
    CGPathAddLineToPoint(pathRef, NULL, frame.origin.x, frame.origin.y + frame.size.height);
    CGPathAddLineToPoint(pathRef, NULL, frame.origin.x + frame.size.width, frame.origin.y + frame.size.height);
    CGPathAddLineToPoint(pathRef, NULL, frame.origin.x + frame.size.width, frame.origin.y);
    CGPathAddLineToPoint(pathRef, NULL, frame.origin.x, frame.origin.y);
    CGPathCloseSubpath(pathRef);
    
    if (CGPathContainsPoint(pathRef, NULL, point, NO))
    {
        return YES;
    }
    return NO;
}

- (UIButton *)chooseBtn
{
    if (!_chooseBtn)
    {
        _chooseBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_chooseBtn setImage:IMAGE(@"EMO_room_btn_3") forState:UIControlStateNormal];
        [_chooseBtn setImage:IMAGE(@"EMO_room_btn_2") forState:UIControlStateSelected];
        [_chooseBtn addTouchHandler:^(UIButton * _Nonnull button) {
            button.selected=!button.selected;
        }];
    }
    return _chooseBtn;
}
- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[UIImageView new];
        _bgImgView.image=IMAGE(@"实名认证卡片");
        _bgImgView.userInteractionEnabled=YES;
        _bgImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _bgImgView;
}

@end
