//
//  EMOGoOrderTagView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMOGoOrderTagView.h"

@interface EMOGoOrderTagView ()

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UILabel * tagLab;

@end

@implementation EMOGoOrderTagView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=WhiteColor;
        [self addSubview:self.titleLab];
        [self addSubview:self.tagLab];

        self.titleLab.sd_layout
        .leftSpaceToView(self, 20)
        .topSpaceToView(self, 10)
        .heightIs(23);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:100];

        self.tagLab.sd_layout
        .leftSpaceToView(self, 27)
        .topSpaceToView(self.titleLab, 10)
        .widthIs(82)
        .heightIs(33);
        
        self.tagLab.borderColor=FCOLOR(@"#916BFE");
        self.tagLab.borderWidth=.5;
        self.tagLab.circle=YES;

    }
    return self;
}

- (void)setTitleStr:(NSString *)titleStr
{
    self.titleLab.text=KIFISNULL(titleStr);
}

- (void)setContentStr:(NSString *)contentStr
{
    self.tagLab.text=KIFISNULL(contentStr);
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}
- (UILabel *)tagLab
{
    if (!_tagLab)
    {
        _tagLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#916BFE" textAlignment:NSTextAlignmentCenter];
    }
    return _tagLab;
}

@end
