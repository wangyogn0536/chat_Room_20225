//
//  EMOMangHeAlertView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOMangHeAlertView.h"

@interface EMOMangHeAlertView ()

//468
/** <#statements#>  */
@property (nonatomic, strong) UITextView   * textView;

@end

@implementation EMOMangHeAlertView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.clearColor;
        
        UIView *view = UIView.new;
        view.backgroundColor = UIColor.whiteColor;
        view.yy_radius = 24;
        [self addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(18);
            make.bottom.mas_equalTo(-50);
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_93")];
        [self addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
        
        NSString *titleStr = [USERDEFAULTS objectForKey:EMO_MangHe_Rule];
//        UILabel *titleLab = [UILabel labelWithText:titleStr font:PFSCRegular(13) textColor:@"#141414" textAlignment:0];
//        titleLab.numberOfLines = 0;
//        [view addSubview:titleLab];

        UITextView *textView = UITextView.new;
        textView.text = titleStr;
        textView.font = PFSCRegular(13);
        textView.textColor = FCOLOR(@"#141414");
        [textView setEditable:NO];
        [view addSubview:textView];
        
        [textView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.top.mas_equalTo(38);
            make.bottom.mas_equalTo(-10);
        }];
        _textView = textView;
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_view_close-1"];
        [closeBtn addTarget:self action:@selector(closeClickAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.bottom.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
        
    }
    return self;
}


- (void)closeClickAction{
    
    [self dismiss];
    
}

@end
