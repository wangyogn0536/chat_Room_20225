//
//  EMORoomPassWordView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMORoomPassWordView.h"
#import "CRBoxInputView.h"

@interface EMORoomPassWordView ()

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isEdit;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * pwdStr;

@end

@implementation EMORoomPassWordView

- (instancetype)initWithFrame:(CGRect)frame edit:(BOOL)isEdit
{
    self = [super initWithFrame:frame];
    if (self) {
        _isEdit = isEdit;
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.whiteColor;
        self.yy_radius = 15;
        
        UILabel *titleLab = [UILabel labelWithText:isEdit? @"设置房间密码" : @"输入房间密码" font:PFSCMedium(18) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
        [self addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(37);
        }];
        
        for (int i=0; i<2; i++) {
            UIButton *button = [UIButton creatNormalButton:i==0? FCOLOR(@"#959595"):FCOLOR(@"#ffffff") contentAlig:0 font:PFSCMedium(15) title:i==0?@"取消": isEdit? @"完成" : @"确定"];
            button.tag = i+1;
            button.backgroundColor = i==0? UIColor.whiteColor : FCOLOR(@"#8886FF");
            button.yy_radius = 22;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [self addSubview:button];
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                make.size.mas_equalTo(SIZE(120, 44));
                make.bottom.mas_equalTo(-15);
                if (i==0) {
                    make.left.mas_equalTo(20);
                }else{
                    make.right.mas_equalTo(-20);
                }
            }];
            
        }
        
        
        CRBoxInputCellProperty *cellProperty = [CRBoxInputCellProperty new];
        cellProperty.showLine = YES; //必需
        cellProperty.cellBorderColorNormal = UIColor.clearColor;
        cellProperty.cellBorderColorSelected = UIColor.clearColor;
        cellProperty.cellBorderColorFilled = UIColor.clearColor;
        cellProperty.cellCursorColor = FCOLOR(@"#8886FF");
        cellProperty.cellCursorHeight = 25;
        cellProperty.cellFont = PFSCRegular(21);
        cellProperty.cellTextColor = FCOLOR(@"#141414");
        
        cellProperty.customLineViewBlock = ^CRLineView * _Nonnull{
        CRLineView *lineView = [CRLineView new];
        lineView.underlineColorNormal = FCOLOR(@"#959595");
        lineView.underlineColorSelected = FCOLOR(@"#8886FF");
        lineView.underlineColorFilled = FCOLOR(@"#8886FF");
            
        [lineView.lineView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(2);
            make.left.right.bottom.offset(0);
        }];

        lineView.selectChangeBlock = ^(CRLineView * _Nonnull lineView, BOOL selected) {
            if (selected) {
                [lineView.lineView mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.height.mas_equalTo(2);
                }];
            } else {
                [lineView.lineView mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.height.mas_equalTo(2);
                }];
            }
        };
            
            return lineView;
        }; //可选

        CRBoxInputView *boxInputView = [[CRBoxInputView alloc] initWithCodeLength:4];
        boxInputView.customCellProperty = cellProperty;
        [boxInputView loadAndPrepareViewWithBeginEdit:YES];
        boxInputView.frame = FRAME(35, 60, 210, 50);
        [self addSubview:boxInputView];
        boxInputView.textDidChangeblock = ^(NSString * _Nullable text, BOOL isFinished) {
          
            if (isFinished) {
                NSLog(@"------------- %@",text);
                _pwdStr = text;
            }
            
        };
        
    }
    return self;
}

- (void)buttonAction:(UIButton *)sender{
    
    if (sender.tag == 1) {
        
        [self dismiss];
        
    }else{
        
        if (_pwdStr.length == 4) {
            [self dismiss];

            if (self.passwordCallBack) {
                self.passwordCallBack(_pwdStr);
            }
        }
        
    }
    
}

@end
