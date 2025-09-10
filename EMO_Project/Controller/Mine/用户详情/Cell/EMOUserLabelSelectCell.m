//
//  EMOUserLabelSelectCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOUserLabelSelectCell.h"

@interface EMOUserLabelSelectCell ()

/* <#statements#> **/
@property (nonatomic, strong) UIButton   * deleteBtn;
/* <#statements#> **/
@property (nonatomic, strong) UILabel   * titleLab;
/* <#statements#> **/
@property (nonatomic, strong) UIView   * view;

@end

@implementation EMOUserLabelSelectCell

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        _view = [[UIView alloc]init];
        _view.yy_radius = 20;
        _view.backgroundColor = FCOLOR(@"#F967B3");
        [self.contentView addSubview:_view];
        
        
        _deleteBtn = [UIButton buttonWithImage:@"EMO_mine_9"];
        [_deleteBtn addTarget:self action:@selector(deleteAction) forControlEvents:UIControlEventTouchUpInside];
        [_view addSubview:_deleteBtn];
        
        
        _titleLab = [UILabel labelWithFont:PFSCMedium(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
        [_view addSubview:_titleLab];
        
        [_view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.bottom.right.mas_equalTo(0);
        }];
        
        [_deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 40));
            make.centerY.mas_equalTo(0);
            make.right.mas_equalTo(0);
        }];
        
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.mas_equalTo(0);
            make.left.mas_equalTo(10);
        }];
    }
    return self;
}


- (void)setTitleStr:(NSString *)titleStr{
    self.titleLab.text = titleStr;
}

- (void)setCid:(NSInteger)cid{
    
    _view.backgroundColor = [EMOAPPTool cid_Name:cid];
    
}

- (void)deleteAction{
    if (self.deleteActionBlock) {
        self.deleteActionBlock(self);
    }
}


@end
