//
//  EMOUserInfoSectionView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserInfoSectionView.h"

@implementation EMOUserInfoSectionView

- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [UILabel labelWithText:@"我的房间" font:PFSCBold(14) textColor:@"#333333" textAlignment:0];
        [self addSubview:_titleLab];
    }
    return _titleLab;
}

- (UIButton *)editBtn{
    if (!_editBtn) {
        _editBtn = [UIButton buttonWithImage:@"EMO_mine_58"];
//        _editBtn.backgroundColor = UIColor.redColor;
        [_editBtn addTarget:self action:@selector(editButtonAction) forControlEvents:UIControlEventTouchUpInside];
//        [_editBtn setTitle:@" 编辑" forState:0];
//        _editBtn.titleLabel.font = PFSCBold(14);
//        [_editBtn setTitleColor:FCOLOR(@"#141414") forState:0];
        
        [self addSubview:_editBtn];
        [_editBtn setHidden:YES];
    }
    return _editBtn;
}

- (instancetype)initWithReuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithReuseIdentifier:reuseIdentifier];
    if (self) {
        
        self.contentView.backgroundColor = UIColor.whiteColor;
        
        [self.titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.top.bottom.mas_equalTo(0);
        }];
        
        [self.editBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(60, 40));
            make.right.mas_equalTo(-10);
            make.centerY.mas_equalTo(0);
        }];
        
    }
    return self;
}

- (void)editButtonAction{
    
    if (self.editActionBlock) {
        self.editActionBlock();
    }
    
}



@end
