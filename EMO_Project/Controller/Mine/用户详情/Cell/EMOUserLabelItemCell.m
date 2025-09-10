//
//  EMOUserLabelItemCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserLabelItemCell.h"

@interface EMOUserLabelItemCell ()

/* <#statements#> **/
@property (nonatomic, strong) UILabel   * titleLab;
/* <#statements#> **/
@property (nonatomic, strong) UIView   * view;

@end

@implementation EMOUserLabelItemCell

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        _view = [[UIView alloc]init];
        _view.yy_radius = 20;
        _view.backgroundColor = FCOLOR(@"#F967B3");
        [self.contentView addSubview:_view];
        
        _titleLab = [UILabel labelWithFont:PFSCMedium(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [_view addSubview:_titleLab];
        
        [_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.right.mas_equalTo(0);
        }];

        
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.left.right.bottom.mas_equalTo(0);
        }];
    }
    return self;
}


- (void)setTitleStr:(NSString *)titleStr{
    self.titleLab.text = titleStr;
}

- (void)listModel:(BOOL)isSelect cid:(NSInteger)cid{
    
    if (isSelect) {
        _view.backgroundColor = [EMOAPPTool cid_Name:cid];
        _titleLab.textColor = UIColor.whiteColor;
    }else{
        _view.backgroundColor = FCOLOR(@"#F7F7F7");
        _titleLab.textColor = FCOLOR(@"#232323");
    }
    
    if (_isCard) {
        _view.yy_radius = 10;
        _titleLab.font = PFSCRegular(10);
    }
    
}

@end
