//
//  EMOUserLevelView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/1.
//

#import "EMOUserLevelView.h"

@interface EMOUserLevelView ()

@property(nonatomic,strong)UIImageView *bkImgView;

@property(nonatomic,strong)UILabel *levelLab;

@end

@implementation EMOUserLevelView

-(instancetype)init{
    if (self=[super init])
    {
        [self addSubview:self.bkImgView];
        self.bkImgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        [self addSubview:self.levelLab];
        self.levelLab.sd_layout
        .bottomSpaceToView(self, 1)
        .heightIs(12)
        .leftSpaceToView(self, 5)
        .rightSpaceToView(self, 5);
        
    }
    return self;
}
- (void)setLevelUrl:(NSString *)levelUrl
{
    [self.bkImgView emo_AFImage:levelUrl placehoderImage:@" "];
}
- (void)setLevelNum:(NSString *)levelNum
{
//    if (!KStringIsNull(levelNum)) {
//        self.levelLab.text=FORMAT(@"V%@",KIFISNULL(levelNum));
//    }
}

- (UIImageView *)bkImgView
{
    if (!_bkImgView)
    {
        _bkImgView=[UIImageView new];
        _bkImgView.contentMode=UIViewContentModeScaleAspectFit;
        _bkImgView.clipsToBounds=YES;
    }
    return _bkImgView;
}
- (UILabel *)levelLab
{
    if (!_levelLab)
    {
        _levelLab=[UILabel labelWithFont:PFSCRegular(8) textColor:@"#ffffff" textAlignment:NSTextAlignmentRight];
    }
    return _levelLab;
}

@end
