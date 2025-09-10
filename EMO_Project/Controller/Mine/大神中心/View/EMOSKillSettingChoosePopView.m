//
//  EMOSKillSettingChoosePopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOSKillSettingChoosePopView.h"

@interface EMOSKillSettingChoosePopView ()

@property(nonatomic,strong)UIView * contentView;

@property(nonatomic,strong)UIButton * sureBtn;


@end

@implementation EMOSKillSettingChoosePopView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = KClearColor;
        self.contentView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(175+54+kSafeBottomSpace);
            make.height.mas_equalTo(175+54+kSafeBottomSpace);
        }];
        
        [self.mainView addSubview:self.contentView];
        [self.contentView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.mainView.mas_left).offset(7);
            make.right.equalTo(self.mainView.mas_right).offset(-7);
            make.bottom.equalTo(self.mainView.mas_bottom).offset(-(54+kSafeBottomSpace));
            make.height.mas_equalTo(175);
        }];
        self.contentView.cornerRadius=15;

        [self creatListSubViews];
        [self.mainView addSubview:self.sureBtn];
        
        [self.sureBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.equalTo(self.mainView.mas_left).offset(15);
            make.right.equalTo(self.mainView.mas_right).offset(-15);
            make.bottom.equalTo(self.mainView.mas_bottom).offset(-kSafeBottomSpace);
            make.height.mas_equalTo(44);
        }];
        self.sureBtn.cornerRadius=22;

        
        [self layoutIfNeeded];
            
    }
    return self;
}
- (void)setModel:(EMOSkillModel *)model
{
    
    _model=model;

    [self creatListSubViews];
}
-(void)creatListSubViews
{
    for (UIView * view in self.contentView.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);

    NSArray * array ;
    
    if ([self.model.name isEqualToString:@"新人引导"])
    {
        array=@[@"编辑资料",@"接单设置"];
    }else
    {
        if ([self.model.is_type isEqualToString:@"1"])
        {
            array=@[@"编辑资料",@"价格设置",@"接单设置"];
        }else
        {
            array=@[@"编辑资料",@"价格设置",@"抢单设置"];
        }
    }
    
    if (array.count==2) {
        [self.contentView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(120);
        }];
    }

    NSMutableArray * views =[NSMutableArray array];
    UILabel *tempLab;
    for (int a=0; a<array.count; a++)
    {
        UILabel *label=[UILabel labelWithFont:PFSCRegular(18) textColor:@"#000000" textAlignment:NSTextAlignmentCenter];
        label.text=array[a];
        label.tag=100+a;
        [label addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            UILabel * lab =(UILabel *)gesture.view;
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(weakSelf.model,lab.text);
            }
            [weakSelf closeView];
        }];

        [self.contentView addSubview:label];
        
        if (tempLab) {
            [label mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.mas_equalTo(0);
                make.top.mas_equalTo(tempLab.mas_bottom).offset(0);
                make.height.mas_equalTo(55);
            }];
        }else
        {
            [label mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.mas_equalTo(0);
                make.top.mas_equalTo(0);
                make.height.mas_equalTo(55);
            }];

        }
        tempLab=label;
    }
}

- (UIView *)contentView
{
    if (!_contentView)
    {
        _contentView=[UIView new];
    }
    return _contentView;
}

- (UIButton *)sureBtn
{
    if (!_sureBtn) {
        _sureBtn=[UIButton buttonWithTitle:@"取消" titleColor:@"#FFFFFF" font:PFSCRegular(16)];
        [_sureBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_sureBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
        }];
    }
    return _sureBtn;
}


@end
