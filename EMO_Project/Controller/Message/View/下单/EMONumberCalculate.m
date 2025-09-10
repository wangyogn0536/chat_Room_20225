//
//  EMONumberCalculate.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMONumberCalculate.h"

@interface EMONumberCalculate()<UITextFieldDelegate>

/** 数值框 */
@property (nonatomic, strong) UITextField *numberText;
/** 记录数值 */
@property (nonatomic, copy) NSString *recordNum;

@end

#define numborderWidth 1
#define defaultMax 99999

@implementation EMONumberCalculate

- (instancetype)initWithFrame:(CGRect)frame{
    self=[super initWithFrame:frame];
    if (self){
        [self setupUI];
    }
    return self;
}

- (instancetype)init{
    if (self = [super init]){
        [self setupUI];
    }
    return self;
}

- (void)awakeFromNib{
    [super awakeFromNib];
    [self setupUI];
}

#pragma mark - Action
- (void)reduceNumberClick{
    [_numberText resignFirstResponder];
    
    if ([_numberText.text integerValue]<= _minNum){
        [self shakeAnimation];
        return;
    }
    
    _numberText.text=[NSString stringWithFormat:@"%ld",(long)[_numberText.text integerValue]-_multipleNum];
    
    [self callBackResultNumber:_numberText.text];
}

/** 加 */
- (void)addNumberClick{
    [_numberText resignFirstResponder];
    
    if (_numberText.text.integerValue < _maxNum) {
        _numberText.text=[NSString stringWithFormat:@"%ld",(long)[_numberText.text integerValue]+_multipleNum];
    }else{
        [self shakeAnimation];
    }
    
    [self callBackResultNumber:_numberText.text];
}

/** 数值变化 */
- (void)textNumberChange:(UITextField *)textField{
    if (textField.text.integerValue < _minNum) {
        [self alertMessage:@"您输入的数量小于最小值，请重新输入"];
        textField.text=@"1";
    }
    
    if (textField.text.integerValue > _maxNum) {
        [self alertMessage:@"您输入的数量大于最大值，请重新输入"];
        textField.text = @"1";
        return;
    }
}

/** 提示 */
- (void)alertMessage:(NSString *)message
{
    UIAlertView *alertView=[[UIAlertView alloc]initWithTitle:@"提示" message:message delegate:nil cancelButtonTitle:@"确定" otherButtonTitles:nil];
    [alertView show];
}

#pragma mark - Delegate
-(void)textFieldDidBeginEditing:(UITextField *)textField{
    _recordNum = textField.text;
    textField.text = @"";
}

-(void)textFieldDidEndEditing:(UITextField *)textField{
    
    if (textField.text.length == 0) {
        textField.text = _recordNum;
    }
    
    if (textField.text.integerValue/_multipleNum == 0) {//输入小于基本倍数值 更改为倍数数值/若想在minNum为0的情况下输入小于倍数值的时候 更改为0 增加为0时的else内判断即可（如 倍数值为3，键入1 需求更改为0数值的情况下）
        textField.text=[NSString stringWithFormat:@"%ld",_multipleNum];
    }else{
        textField.text=[NSString stringWithFormat:@"%ld",(long)(textField.text.integerValue/_multipleNum)*_multipleNum];
    }
    
    [self callBackResultNumber:textField.text];
}

- (void)callBackResultNumber:(NSString *)number{
    if (self.resultNumber) {
        self.resultNumber(number);
    }
    
    if ([self.delegate respondsToSelector:@selector(resultNumber:)]) {
        [self.delegate resultNumber:number];
    }
}


/** 限制输入数字 */
- (BOOL)textField:(UITextField *)textField shouldChangeCharactersInRange:(NSRange)range replacementString:(NSString *)string {
    return [self validateNumber:string];
}

- (BOOL)validateNumber:(NSString*)number {
    BOOL res = YES;
    NSCharacterSet* tmpSet = [NSCharacterSet characterSetWithCharactersInString:@"0123456789"];
    int i = 0;
    while (i < number.length) {
        NSString * string = [number substringWithRange:NSMakeRange(i, 1)];
        NSRange range = [string rangeOfCharacterFromSet:tmpSet];
        if (range.length == 0) {
            res = NO;
            break;
        }
        i++;
    }
    return res;
}

#pragma mark - PrivateMethod
- (void)shakeAnimation
{
    if (_isShake) {
        CAKeyframeAnimation *animation = [CAKeyframeAnimation animationWithKeyPath:@"position.x"];
        //获取当前View的position坐标
        CGFloat positionX = self.layer.position.x;
        //设置抖动的范围
        animation.values = @[@(positionX-4),@(positionX),@(positionX+4)];
        //动画重复的次数
        animation.repeatCount = 3;
        //动画时间
        animation.duration = 0.07;
        //设置自动反转
        animation.autoreverses = YES;
        [self.layer addAnimation:animation forKey:nil];
    }
}

#pragma mark - Setter && Getter
- (void)setCanText:(BOOL)canText{
    _canText = canText;
    self.numberText.userInteractionEnabled = canText;
}

- (void)setHidBorder:(BOOL)hidBorder{
    _hidBorder = hidBorder;
    [self configViewBoder:hidBorder];
}

- (void)setNumborderColor:(UIColor *)numborderColor{
    _numborderColor = numborderColor;
    [self configViewBoderColor:numborderColor];
}

- (void)setButtonColor:(UIColor *)buttonColor{
    _buttonColor = buttonColor;
    [self configBtnColor:buttonColor];
}

- (void)setMinNum:(NSInteger)minNum{
    if (minNum<0) {
        minNum=0;
    }
    _minNum = minNum;
}
-(void)setBaseNum:(NSString *)baseNum
{
    _baseNum = baseNum;
    _numberText.text = baseNum;
}
- (UIButton *)addBtn {
    if (!_addBtn) {
        _addBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_addBtn setImage:[UIImage imageNamed:@"btn_num_add"] forState:UIControlStateNormal];
             _addBtn.layer.cornerRadius = 8;
             _addBtn.layer.borderWidth = 1.0;
        [_addBtn addTarget:self action:@selector(addNumberClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return _addBtn;
}

- (UIButton *)reduceBtn {
    if (!_reduceBtn) {
        _reduceBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_reduceBtn setImage:[UIImage imageNamed:@"btn_num_minus"] forState:UIControlStateNormal];
        _reduceBtn.layer.cornerRadius = 8;
        _reduceBtn.layer.borderWidth = 1.0;
        [_reduceBtn addTarget:self action:@selector(reduceNumberClick) forControlEvents:UIControlEventTouchUpInside];
    }
    return _reduceBtn;
}

- (UITextField *)numberText {
    if (!_numberText) {
        _numberText = [[UITextField alloc] init];
        if (_baseNum.length != 0) {
            _numberText.text = self.baseNum;
        }else{
            _numberText.text = @"1";
        }
        _numberText.userInteractionEnabled = YES;
        _numberText.textColor = [UIColor darkGrayColor];
        _numberText.keyboardType = UIKeyboardTypeNumberPad;
        _numberText.textAlignment = NSTextAlignmentCenter;
        _numberText.delegate = self;
        [_numberText addTarget:self action:@selector(textNumberChange:) forControlEvents:UIControlEventEditingChanged];
    }
    return _numberText;
}

#pragma mark - UI
- (void)setupUI{
    _isShake = YES;
    _multipleNum = 1;
    _minNum = 0;
    _maxNum = defaultMax;
    
    [self addSubview:self.reduceBtn];
    [self addSubview:self.numberText];
    [self addSubview:self.addBtn];
    
    [self.reduceBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.bottom.equalTo(self);
    }];
    
    [self.numberText mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.reduceBtn.mas_right);
        make.top.bottom.equalTo(self);
        make.width.equalTo(self.reduceBtn).multipliedBy(1.5);
    }];
    
    [self.addBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(self.numberText.mas_right);
        make.top.bottom.right.equalTo(self);
        make.width.equalTo(self.reduceBtn);
    }];
    
    [self configViewBoder:self.hidBorder];
    [self configViewBoderColor:self.numborderColor];
    [self configBtnColor:self.buttonColor];
}

- (void)configViewBoder:(BOOL)isHide {
    if (!isHide) {
        _reduceBtn.layer.borderWidth = numborderWidth;
      //  _numberText.layer.borderWidth = numborderWidth;
        _addBtn.layer.borderWidth = numborderWidth;
        if (self.numborderColor) {
            self.reduceBtn.layer.borderColor = self.numborderColor.CGColor;
           // self.numberText.layer.borderColor = self.numborderColor.CGColor;
            self.addBtn.layer.borderColor = self.numborderColor.CGColor;
        }else{
            self.reduceBtn.layer.borderColor = [UIColor lightGrayColor].CGColor;
            self.numberText.layer.borderColor = [UIColor lightGrayColor].CGColor;
            self.addBtn.layer.borderColor = [UIColor lightGrayColor].CGColor;
        }
    } else {
        self.reduceBtn.layer.borderColor = [UIColor clearColor].CGColor;
        self.numberText.layer.borderColor = [UIColor clearColor].CGColor;
        self.addBtn.layer.borderColor = [UIColor clearColor].CGColor;
    }
}

- (void)configBtnColor:(UIColor *)color {
    if (color) {
        self.reduceBtn.backgroundColor = color;
        self.addBtn.backgroundColor = color;
    }
}

- (void)configViewBoderColor:(UIColor *)color {
    if (color) {
        self.reduceBtn.layer.borderColor = color.CGColor;
     //   self.numberText.layer.borderColor = color.CGColor;
        self.addBtn.layer.borderColor = color.CGColor;
    }
}

@end
