//
//  EMORoundPanIntroduceView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundPanIntroduceView.h"

@interface EMORoundPanIntroduceView ()

/** <#statements#>  */
@property (nonatomic, strong) UITextView   * detailLab;

@end

@implementation EMORoundPanIntroduceView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        
        CGFloat h = 505 + kTabBottomHeight;
        
        self.frame = FRAME((KSCREEN_W-337)/2, KSCREEN_H - h + 60, 337, 335);

        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_chou_pan_17")];
        [self addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
        }];

        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_room_img_77"];
        [closeBtn addTarget:self action:@selector(closeAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.top.mas_equalTo(16);
        }];
        
        _detailLab = [[UITextView alloc]init];
        _detailLab.font = PFSCRegular(12);
        _detailLab.backgroundColor = UIColor.clearColor;
        _detailLab.textColor = FCOLOR(@"#141414");
        _detailLab.editable = NO;// 不需要编辑
        [self addSubview:_detailLab];

        [_detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(50);
            make.left.mas_equalTo(30);
            make.right.mas_equalTo(-30);
            make.bottom.mas_equalTo(-15);
        }];
        
    }
    return self;
}

- (void)setRule:(NSString *)rule{
    
    self.detailLab.text = rule;
    
}

- (void)closeAction{
    [self dismiss];
}

@end
