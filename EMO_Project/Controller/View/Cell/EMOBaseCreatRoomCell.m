//
//  EMOBaseCreatRoomCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOBaseCreatRoomCell.h"

@interface EMOBaseCreatRoomCell ()



@end

@implementation EMOBaseCreatRoomCell

-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame:frame];
    if (self) {

        [self addSubview:self.lab_standard];


    }
    return self;
}


- (UILabel *)lab_standard{
    if (!_lab_standard) {
        UILabel *lab_standard = [[UILabel alloc]initWithFrame:CGRectMake(0, 0, self.frame.size.width, self.frame.size.height)];
        lab_standard.text = @"规格";
        lab_standard.textColor = FCOLOR(@"#081250");
        lab_standard.font = PFSCMedium(14);
        lab_standard.backgroundColor = FCOLOR(@"#F5F6F8");
        lab_standard.textAlignment = NSTextAlignmentCenter;
        lab_standard.yy_radius = 5;
        _lab_standard = lab_standard;
    }
    return _lab_standard;
}

- (void)setLabelStr:(NSString *)labelStr{
    
    _labelStr = labelStr;
    
    
//    CGFloat itemWidth = [labelStr widthWithFont:PFSCMedium(14) lineSpace:0 size:CGSizeMake(MAXFLOAT, 30)]+28;
    
    self.lab_standard.text = labelStr;
//    self.lab_standard.frame = CGRectMake(0, 0, itemWidth, 30);
    
}

@end
