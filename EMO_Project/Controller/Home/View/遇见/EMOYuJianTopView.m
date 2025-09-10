//
//  EMOYuJianTopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOYuJianTopView.h"

@interface EMOYuJianTopView ()

@property(nonatomic,strong)UILabel * titleLab;
@property(nonatomic,strong)UILabel * subTitleLab;
@property(nonatomic,strong)UIButton * closeBtn;
@end
@implementation EMOYuJianTopView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=UIColor.whiteColor;
        
        [self addSubview:self.titleLab];
        
        self.titleLab.sd_layout
        .leftSpaceToView(self, 10)
        .rightSpaceToView(self, 32)
        .topSpaceToView(self, 0)
        .bottomSpaceToView(self, 0);
             
        [self addSubview:self.closeBtn];

        self.closeBtn.sd_layout
        .rightSpaceToView(self, 0)
        .centerYEqualToView(self)
        .widthIs(30)
        .heightIs(30);
    }
    return self;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[[UILabel alloc]init];
        _titleLab.font=PFSCRegular(12);
        _titleLab.text=@"为了维护良好的绿色交友平台；严禁挑逗、性暗示。如对本次服务不满意；结束后请联系客服进行处理。";
        _titleLab.textColor=FCOLOR(@"#333333");
        [_titleLab setNumberOfLines:4];
    }
    return _titleLab;
}


- (UIButton *)closeBtn
{
    if (!_closeBtn)
    {
        _closeBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        [_closeBtn setImage:IMAGE(@"EMO_mess_9") forState:UIControlStateNormal];
        [_closeBtn addTarget:self action:@selector(close)];
    }
    return _closeBtn;
}
-(void)close
{
    if (self.closeBlock) {
        self.closeBlock();
    }
}


@end
