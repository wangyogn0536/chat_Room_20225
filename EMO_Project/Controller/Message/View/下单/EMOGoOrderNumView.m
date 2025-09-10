//
//  EMOGoOrderNumView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOGoOrderNumView.h"

#import "EMONumberCalculate.h"

@interface EMOGoOrderNumView ()<NumberCalculateDelegate>

@property(nonatomic,strong)UILabel * titleLab;

@property (nonatomic, strong) EMONumberCalculate *numberView;

@end

@implementation EMOGoOrderNumView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLab];
        [self addSubview:self.numberView];

        self.titleLab.sd_layout
        .leftSpaceToView(self, 20)
        .topSpaceToView(self, 5)
        .heightIs(23);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];

        self.numberView.sd_layout
        .rightSpaceToView(self, 20)
        .centerYEqualToView(self.titleLab)
        .widthIs(85)
        .heightIs(25);
        self.numberView.borderColor=FCOLOR(@"#F1F1F1");
        self.numberView.borderWidth=.5;
        self.numberView.circle=YES;

    }
    return self;
}
#pragma mark NumberCalculateDelegate
- (void)resultNumber:(NSString *)number
{
    if (self.changeNumBlock)
    {
        self.changeNumBlock(number);
    }
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"订单数量";
    }
    return _titleLab;
}
- (EMONumberCalculate *)numberView {
    if (!_numberView)
    {
        _numberView = [[EMONumberCalculate alloc] init];
        _numberView.canText = NO;
        _numberView.hidBorder = YES;
        _numberView.minNum = 1;
        _numberView.delegate = self;
    }
    return _numberView;
}

@end
