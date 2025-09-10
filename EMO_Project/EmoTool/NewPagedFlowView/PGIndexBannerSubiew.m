//
//  PGIndexBannerSubiew.m
//  NewPagedFlowViewDemo
//
//  Created by Mars on 16/6/18.
//  Copyright © 2016年 Mars. All rights reserved.
//  Designed By PageGuo,
//  QQ:799573715
//  github:https://github.com/PageGuo/NewPagedFlowView

#import "PGIndexBannerSubiew.h"

#import "EMOYuJianVoiceView.h"

@interface PGIndexBannerSubiew ()

@property (nonatomic, strong) UIImageView *shadowImgView;
@property (nonatomic, strong) UIImageView *sexImgView;


@property (nonatomic, strong) UILabel *titleLab;
@property (nonatomic, strong) UILabel *subTitleLab;

@property (nonatomic, strong) EMOYuJianVoiceView *voiceView;



@end


@implementation PGIndexBannerSubiew

- (instancetype)initWithFrame:(CGRect)frame {
    
    self = [super initWithFrame:frame];
    
    if (self) {
        self.clipsToBounds=NO;


        [self addSubview:self.mainImageView];
        [self addSubview:self.shadowImgView];
        [self addSubview:self.sexImgView];
        [self.shadowImgView addSubview:self.titleLab];
        [self.shadowImgView addSubview:self.subTitleLab];
        [self.shadowImgView addSubview:self.voiceView];

    }
    
    return self;
}

- (void)singleCellTapAction:(UIGestureRecognizer *)gesture {
    if (self.didSelectCellBlock) {
        self.didSelectCellBlock(self.tag, self);
    }
}

- (void)setSubviewsWithSuperViewBounds:(CGRect)superViewBounds {
    
//    if (CGRectEqualToRect(self.mainImageView.frame, superViewBounds)) {
//        return;
//    }
    NSLog(@"setSubviewsWithSuperViewBounds%f",superViewBounds.size.height);
    
    self.mainImageView.frame = superViewBounds;
    self.shadowImgView.frame = superViewBounds;
    
    self.mainImageView.cornerRadius=15;

//    self.mainImageView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, 0, 0));
//
//    self.shadowImgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    self.sexImgView.sd_layout
    .leftSpaceToView(self,-26)
    .topSpaceToView(self, -49)
    .heightIs(84)
    .widthEqualToHeight();

    self.mainImageView.cornerRadius=15;

    self.voiceView.sd_layout
    .rightSpaceToView(self.shadowImgView,27)
    .bottomSpaceToView(self.shadowImgView, 20)
    .heightIs(25)
    .widthIs(87);

    self.voiceView.circle=YES;

    self.subTitleLab.sd_layout
    .leftSpaceToView(self.shadowImgView,30)
    .rightSpaceToView(self.voiceView,10)
    .bottomSpaceToView(self.shadowImgView, 20)
    .heightIs(25);

    self.titleLab.sd_layout
    .leftSpaceToView(self.shadowImgView,30)
    .rightSpaceToView(self.shadowImgView,30)
    .bottomSpaceToView(self.subTitleLab, 10)
    .heightIs(30);


}

- (void)setModel:(EMOYujianCardModel *)model
{
    _model=model;
    self.voiceView.voiceUrl=model.voice_url;
    [self.mainImageView emo_AFImage:model.card_url placehoderImage:@" "];
    
    [self.sexImgView setImage:[model.sex isEqualToString:@"1"]?IMAGE(@"mycpboy"):IMAGE(@"mycpgirl")];
    self.titleLab.text=model.voice_name;
}
-(void)stopPlay
{
    [self.voiceView stopPlay];
}
- (UIImageView *)mainImageView {
    
    if (_mainImageView == nil) {
        _mainImageView = [[UIImageView alloc] init];
        _mainImageView.userInteractionEnabled = YES;
        _mainImageView.contentMode = UIViewContentModeScaleAspectFill;
//        _mainImageView.clipsToBounds=YES;
    }
    return _mainImageView;
}
- (UIImageView *)shadowImgView {
    
    if (_shadowImgView == nil) {
        _shadowImgView = [[UIImageView alloc] initWithImage:IMAGE(@"mycpkuang")];
        _shadowImgView.userInteractionEnabled = YES;
        _shadowImgView.contentMode = UIViewContentModeScaleToFill;
    }
    return _shadowImgView;
}

- (UIImageView *)sexImgView
{
    if (_sexImgView == nil) {
        _sexImgView = [[UIImageView alloc] initWithImage:IMAGE(@"mycpgirl")];
        _sexImgView.contentMode = 2;
    }
    return _sexImgView;
}


//- (UIView *)coverView {
//    if (_coverView == nil) {
//        _coverView = [[UIView alloc] init];
//        _coverView.backgroundColor = [UIColor blackColor];
//    }
//    return _coverView;
//}

- (EMOYuJianVoiceView *)voiceView
{
    if (!_voiceView)
    {
        _voiceView=[EMOYuJianVoiceView new];

    }
    return _voiceView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCBold(30) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"宝贝~快给我打电话吧";
    }
    return _titleLab;
}
- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab=[UILabel labelWithFont:PFSCBold(18) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _subTitleLab.text=@"期待你的来电～";
        
    }
    return _subTitleLab;
}



@end
