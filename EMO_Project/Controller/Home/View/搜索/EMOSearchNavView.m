//
//  EMOSearchNavView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/25.
//

#import "EMOSearchNavView.h"

@interface EMOSearchNavView ()<UITextFieldDelegate>

@property (nonatomic, strong) UIView *bgView;


/** 搜索框*/
@property (nonatomic, strong) UITextField *seachTextField;

@property(nonatomic,strong)UIButton * searchBtn;

/** 返回 首页不需要*/
 @property (nonatomic, strong) UIButton *backButton;


@end
@implementation EMOSearchNavView

-(instancetype)init
{
    if (self=[super init])
    {
        [self initUI];
        [self setBackgroundColor:WhiteColor];
        [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];

    }
    return self;
}
-(void)initUI
{
    [self addSubview:self.backButton];
    
    self.backButton.sd_layout
    .leftSpaceToView(self, 10)
    .bottomSpaceToView(self, 5)
    .widthIs(36)
    .heightEqualToWidth();
    
    [self addSubview:self.searchBtn];
    self.searchBtn.sd_layout
    .rightSpaceToView(self, 10)
    .bottomSpaceToView(self, 5)
    .widthIs(36)
    .heightIs(36);


    [self addSubview:self.bgView];
    [self.bgView addSubview:self.seachTextField];

    self.bgView.sd_layout
    .leftSpaceToView(self.backButton, 10)
    .rightSpaceToView(self.searchBtn, 10)
    .bottomSpaceToView(self, 5)
    .heightIs(36);
    self.seachTextField.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    self.bgView.circle=YES;
    self.bgView.backgroundColor=FCOLOR(@"#E1E1E1");

}
-(void)becomeFirstResponder
{
    [self.seachTextField becomeFirstResponder];
}
-(void)resignFirstResponder
{
    [self.seachTextField resignFirstResponder];
}
- (void)setTextStr:(NSString *)textStr
{
    _textStr=textStr;
    
    self.seachTextField.text=KIFISNULL(textStr);
}
- (UIButton *)backButton
{
    if (!_backButton)
    {
        _backButton =[UIButton buttonWithType:UIButtonTypeCustom];
        [_backButton setImage:IMAGE(@"EMO_nav_back") forState:UIControlStateNormal];
        WS(weakSelf);
        [_backButton addTouchHandler:^(UIButton *button) {
            [weakSelf.seachTextField resignFirstResponder];

            [weakSelf backAction];
        }];
    }
    return _backButton;
}
- (void)backAction{
    [EMOCommenMethods.currentVC.navigationController popViewControllerAnimated:YES];
}

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
    }
    return _bgView;
}
- (UITextField *)seachTextField
{
    if (!_seachTextField)
    {
        _seachTextField=[[UITextField alloc]init];
        _seachTextField.delegate = self;
        NSMutableAttributedString *attrString = [[NSMutableAttributedString alloc] initWithString:@"搜索用户昵称/ID/房间" attributes:
             @{NSForegroundColorAttributeName:FCOLOR(@"#999999"),
               NSFontAttributeName:PFSCRegular(14)}
             ];
        _seachTextField.attributedPlaceholder = attrString;
        _seachTextField.clearButtonMode = UITextFieldViewModeWhileEditing;
        _seachTextField.textAlignment = NSTextAlignmentLeft;
        _seachTextField.textColor =KBlackColorDarkBit;
        _seachTextField.font=PFSCRegular(15);
        _seachTextField.backgroundColor=KClearColor;
        _seachTextField.leftViewMode = UITextFieldViewModeAlways;
         _seachTextField.enablesReturnKeyAutomatically = YES;
        _seachTextField.returnKeyType = UIReturnKeySearch;
        UIImageView *seach = [[UIImageView alloc]initWithImage:IMAGE(@"home_search")];
        UIView *lv = [[UIView alloc]initWithFrame:CGRectMake(0,0,40,20)];
        seach.center = lv.center;
        [lv addSubview:seach];
        _seachTextField.leftView = lv;

    }
    return _seachTextField;
}
- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
//写你要实现的：页面跳转的相关代码
        
    return YES;
}
-(BOOL)textFieldShouldReturn:(UITextField *)textField
{
    if (!KStringIsNull(textField.text))
    {
        if (self.searchActionBlock) {
            [self.seachTextField resignFirstResponder];
            self.searchActionBlock(textField.text);
        }
    }else
    {
        HUD(@"请输入搜索内容");
    }
    
    return YES;
}
- (void)textFieldDidEndEditing:(UITextField *)textField
{
    if (KStringIsNull(textField.text))
    {
        if (self.clearActionBlock)
        {
            self.clearActionBlock();
        }
    }
}

-(void)textEditChanged:(NSNotification *)notification{
    
    UITextField *textField = (UITextField *)notification.object;
    NSString *toBeString = textField.text;
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage]; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { //简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        //没有高亮选择的字，则对已输入的文字进行字数统计和限制
        if (!position) {
            if(toBeString.length > 20) {
                textField.text = [toBeString substringToIndex:20];
                HUD(@"不能超过20个字符");
            }

        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 20) {
            textField.text= [toBeString substringToIndex:20];
            HUD(@"不能超过20个字符");
        }
    }
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];

}

- (UIButton *)searchBtn
{
    if (!_searchBtn)
    {
        _searchBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        _searchBtn.titleLabel.font=PFSCRegular(14);
        [_searchBtn setTitleColor:FCOLOR(@"#333333") forState:UIControlStateNormal];
        [_searchBtn setTitle:@"搜索" forState:UIControlStateNormal];
        
        WS(weakSelf);
        [_searchBtn addTouchHandler:^(UIButton *button) {
            if (KStringIsNull(weakSelf.seachTextField.text)) {
                HUD(@"请输入搜索内容");
                return;
            }
            if (weakSelf.searchActionBlock) {
                [weakSelf.seachTextField resignFirstResponder];
                weakSelf.searchActionBlock(weakSelf.seachTextField.text);
            }
        }];
    }
    return _searchBtn;
}
- (void)dealloc{
    
    [NOTIFICATIONCENTER removeObserver:self];
}


@end
