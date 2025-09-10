//
//  EMOCreatRoomCollectionFooterView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/8.
//

#import "EMOCreatRoomCollectionFooterView.h"

@interface EMOCreatRoomCollectionFooterView ()

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIView * bgView;


@property(nonatomic,strong)UIButton * changeBtn;

@end

@implementation EMOCreatRoomCollectionFooterView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {

        [self addSubview:self.titleLab];
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self).offset(15);
            make.top.mas_equalTo(self).offset(10);
            make.height.mas_equalTo(20);
        }];
        
        [self addSubview:self.bgView];

        [self.bgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.top.mas_equalTo(self.titleLab.mas_bottom).offset(10);
            make.height.mas_equalTo(43);
        }];
        
        [self.bgView addSubview:self.nameTF];
        [self addSubview:self.changeBtn];

        [self.changeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.bgView.mas_right).offset(-15);
            make.centerY.mas_equalTo(self.bgView);
            make.height.mas_equalTo(40);
            make.width.mas_equalTo(70);
        }];

        [self.nameTF mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(self.bgView.mas_left).offset(15);
            make.right.mas_equalTo(self.changeBtn.mas_left).offset(-15);
            make.centerY.mas_equalTo(self.bgView);
            make.height.mas_equalTo(30);
        }];
                
    }
    return self;
}


- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithText:@"房间名称" font:PFSCMedium(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
        _bgView.backgroundColor=FCOLOR(@"#F5F6F8");
    }
    return _bgView;
}

- (UITextField *)nameTF
{
    if (!_nameTF)
    {
        _nameTF=[[UITextField alloc]init];
        _nameTF.attributedPlaceholder = [NSString attributed:@"请输入房间名称" color:FCOLOR(@"#999999") font:PFSCMedium(13)];
        _nameTF.font = PFSCMedium(13);
        _nameTF.textColor = UIColor.blackColor;
    }
    return _nameTF;
}

- (UIButton *)changeBtn
{
    if (!_changeBtn)
    {
        _changeBtn=[UIButton buttonWithTitle:@"随机名称" titleColor:@"#666666" font:PFSCRegular(12)];
        [_changeBtn setImage:IMAGE(@"随机") forState:UIControlStateNormal];
        
        [_changeBtn setImageRightTitleLeftWithSpacing:6];
        WS(weakSelf);
        [_changeBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf getRandonNameRequest];
        }];
    }
    return _changeBtn;
}

- (void)getRandonNameRequest{
    WS(weakSelf);
    
    [EMONetWork emo_get:api_get_rand_name param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            NSString * nameStr =response.data[@"name"];
            if (!KStringIsNull(nameStr))
            {
                weakSelf.nameTF.text=nameStr;
            }
        }
    }];
}

@end
