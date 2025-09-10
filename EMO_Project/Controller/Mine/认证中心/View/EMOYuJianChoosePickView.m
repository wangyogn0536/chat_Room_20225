//
//  EMOYuJianChoosePickView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOYuJianChoosePickView.h"

@interface EMOYuJianChoosePickView ()<UIPickerViewDelegate,UIPickerViewDataSource>

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIButton * cancleBtn;

@property(nonatomic,strong)UIButton * sureBtn;

@property(nonatomic,strong)UIPickerView * pickerView;

@property(nonatomic,strong)EMOSkillVoiceModel * selectM;

@property(nonatomic,strong)NSString * selectStr;


@end

@implementation EMOYuJianChoosePickView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(246+kSafeBottomSpace);
            make.height.mas_equalTo(246+kSafeBottomSpace);
        }];
        
        [self.mainView addSubview:self.titleLab];
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(25);
            make.top.mas_equalTo(self.mainView).offset(10);
        }];
        
        [self.mainView addSubview:self.cancleBtn];
        
        [self.cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mainView).offset(10);
            make.centerY.mas_equalTo(self.titleLab);
            make.size.mas_equalTo(CGSizeMake(40, 30));
        }];
        
        [self.mainView addSubview:self.sureBtn];
        
        [self.sureBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.mainView).offset(-10);
            make.centerY.mas_equalTo(self.titleLab);
            make.size.mas_equalTo(CGSizeMake(40, 30));
        }];

        

        UIView * lineV =[UIView new];
        lineV.backgroundColor=FCOLOR(@"#D2D1CD");
        [self.mainView addSubview:lineV];
        [lineV mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.mainView.mas_left).offset(10);
            make.right.mas_equalTo(self.mainView.mas_right).offset(-10);
            make.top.mas_equalTo(self.titleLab.mas_bottom).offset(10);
            make.height.mas_equalTo(.5);
        }];

        [self.mainView addSubview:self.pickerView];

        [self.pickerView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(lineV.mas_bottom).offset(0);
            make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(kSafeBottomSpace);
        }];
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
            
    }
    return self;
}
- (void)setListArray:(NSArray *)listArray
{
    _listArray=listArray;
    [self.pickerView reloadAllComponents];
    [self.pickerView selectRow:0 inComponent:0 animated:YES];

    if ([self.listArray.firstObject isKindOfClass:[NSString class]])
    {
        self.selectStr=self.listArray.firstObject;
    }else
    {
        self.selectM=self.listArray.firstObject;
    }
}
- (void)setTitleStr:(NSString *)titleStr
{
    self.titleLab.text=titleStr;
}
#pragma mark - 默认选中的是
- (void)setContentStr:(NSString *)contentStr
{
    if (KStringIsNull(contentStr)&&!CheckArrayNull(self.listArray)) {
        NSInteger row = [self.listArray indexOfObject:contentStr];
        [self.pickerView selectRow:row inComponent:0 animated:YES];
    }
}
#pragma mark - 改变分割线的颜色
- (UIView *)pickerView:(UIPickerView *)pickerView viewForRow:(NSInteger)row forComponent:(NSInteger)component reusingView:(UIView *)view
{
    //设置分割线的颜色
    for(UIView *singleLine in pickerView.subviews)
    {
        if (singleLine.frame.size.height < 1)
        {
            singleLine.backgroundColor = [UIColor clearColor];//取消分割线
        }
    }
    //设置文字的属性
    UILabel *label = [UILabel labelWithFont:PFSCRegular(14) textColor:@"#916BFE" textAlignment:NSTextAlignmentCenter];

    if (!CheckArrayNull(self.listArray)) {
        id tempModel =self.listArray[row];

        if ([tempModel isKindOfClass:[NSString class]])
        {
            NSString * model=tempModel;
            label.text = model;
        }else
        {
            EMOSkillVoiceModel * model =tempModel;
            label.text = model.name;
        }

    }
    return label;
}
#pragma mark - UIPickerViewDataSource 相关代理
#pragma Mark -- 列数
- (NSInteger)numberOfComponentsInPickerView:(UIPickerView *)pickerView {
    return 1;
}
#pragma mark - pickerView 每列个数
- (NSInteger)pickerView:(UIPickerView *)pickerView numberOfRowsInComponent:(NSInteger)component {
    
    return self.listArray.count;
}
#pragma mark - UIPickerViewDelegate 相关代理方法
// 每列宽度
- (CGFloat)pickerView:(UIPickerView *)pickerView widthForComponent:(NSInteger)component {
    return 180;
}
#pragma mark - 返回当前行cell的内容,此处是将数组中数值添加到滚动的那个显示栏上
-(NSString*)pickerView:(UIPickerView *)pickerView titleForRow:(NSInteger)row forComponent:(NSInteger)component
{
    id tempModel =self.listArray[row];

    if ([tempModel isKindOfClass:[NSString class]])
    {
        NSString * model=tempModel;
        return model;
    }else
    {
        EMOSkillVoiceModel * model =tempModel;
        return model.name;
    }

    
}
#pragma mark - 返回选中的行didSelectRow
- (void)pickerView:(UIPickerView *)pickerView didSelectRow:(NSInteger)row inComponent:(NSInteger)component
{
    id tempModel =self.listArray[row];

    if ([tempModel isKindOfClass:[NSString class]])
    {
        self.selectStr=tempModel;
    }else
    {
        self.selectM=tempModel;
    }
}


- (UIPickerView *)pickerView
{
    if (!_pickerView)
    {
        _pickerView =[UIPickerView new];
        _pickerView.dataSource=self;
        _pickerView.delegate=self;
        _pickerView.showsSelectionIndicator=NO;
    }
    return _pickerView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(16) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
    }
    return _titleLab;
}

- (UIButton *)cancleBtn
{
    if (!_cancleBtn) {
        _cancleBtn=[UIButton buttonWithTitle:@"取消" titleColor:@"#000000" font:PFSCRegular(16)];
        
        WS(weakSelf);
        [_cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
        }];
    }
    return _cancleBtn;
}

- (UIButton *)sureBtn
{
    if (!_sureBtn) {
        _sureBtn=[UIButton buttonWithTitle:@"完成" titleColor:@"#000000" font:PFSCRegular(16)];
        WS(weakSelf);
        [_sureBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
            if (!KStringIsNull(weakSelf.selectStr))
            {
                if (weakSelf.chooseTextBlock)
                {
                    weakSelf.chooseTextBlock(weakSelf.selectStr);
                }

            }else
            {
                if (weakSelf.chooseBlock)
                {
                    weakSelf.chooseBlock(weakSelf.selectM);
                }
            }

        }];
    }
    return _sureBtn;
}


@end
