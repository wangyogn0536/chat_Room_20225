//
//  EMOVersionUpdateView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOVersionUpdateView.h"

@interface EMOVersionUpdateView ()

/** <#statements#>  */
@property (nonatomic, strong) UITextView   * textView;
/** <#statements#>  */
@property (nonatomic, strong) UIButton   * closeBtn;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * downloadUrl;

@end

@implementation EMOVersionUpdateView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.clearColor;
        
        UIView *view = UIView.new;
        view.backgroundColor = UIColor.whiteColor;
        view.yy_radius = 20;
        [self addSubview:view];
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(57);
            make.bottom.mas_equalTo(-60);
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_version_update")];
        [self addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
        
        UILabel *titleLab = [UILabel labelWithText:@"更新内容" font:PFSCMedium(18) textColor:@"#000000" textAlignment:0];
        [view addSubview:titleLab];
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.top.mas_equalTo(170);
            make.height.mas_equalTo(18);
        }];


        _textView = [[UITextView alloc]init];
        _textView.font = PFSCRegular(15);
        _textView.textColor = FCOLOR(@"#A5A5A5");
        [_textView setEditable:NO];
        [view addSubview:_textView];
        
        [_textView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(20);
            make.right.mas_equalTo(-20);
            make.top.mas_equalTo(titleLab.mas_bottom).offset(5);
            make.bottom.mas_equalTo(-85);
        }];

        UIButton *updateBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCMedium(22) title:@"马上更新"];
        [updateBtn addTarget:self action:@selector(updateClickAction) forControlEvents:UIControlEventTouchUpInside];
        updateBtn.yy_radius = 25;
        updateBtn.backgroundColor = FCOLOR(@"#8A94FF");
        [view addSubview:updateBtn];
        
        [updateBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(250, 50));
            make.bottom.mas_equalTo(-25);
            make.centerX.mas_equalTo(0);
        }];
                
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_view_close-1"];
        [closeBtn addTarget:self action:@selector(closeClickAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];
        _closeBtn = closeBtn;
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.bottom.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
        
    }
    return self;
}

- (void)updateDetail:(NSString *)detailStr url:(NSString *)downloadUrl status:(BOOL)status{
    
    _textView.text = detailStr;
    _downloadUrl = downloadUrl;
    
    _closeBtn.hidden = status;
    
}

- (void)closeClickAction{
    
    [self dismiss];
}

- (void)updateClickAction{
    
    [self dismiss];
    
    [[UIApplication sharedApplication] openURL:URL(_downloadUrl)];

}

@end
