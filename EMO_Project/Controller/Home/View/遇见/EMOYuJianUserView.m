//
//  EMOYuJianUserView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/29.
//

#import "EMOYuJianUserView.h"

@interface EMOYuJianUserView ()

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel *userNameLab;

/** 声波  */
@property (nonatomic, strong) SVGAPlayer   * voiceView;
/** <#statements#>  */
@property (nonatomic, strong) SVGAParser   * parser;

@property (nonatomic, assign) BOOL    isSvgAnimation;

@end

@implementation EMOYuJianUserView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self addSubview:self.voiceView];

        [self addSubview:self.userImgView];
        [self addSubview:self.userNameLab];
        
        self.userImgView.sd_layout
        .centerXEqualToView(self)
        .topSpaceToView(self,20)
        .heightIs(64)
        .widthIs(64);
        
        self.voiceView.sd_layout
        .centerXEqualToView(self)
        .topSpaceToView(self,0)
        .heightIs(84)
        .widthIs(84);

        
        self.userImgView.circle=YES;
        
        self.userNameLab.sd_layout
        .rightSpaceToView(self,5)
        .leftSpaceToView(self,5)
        .heightIs(16)
        .topSpaceToView(self.userImgView,5);
    }
    return self;
}
- (void)setUserAvaStr:(NSString *)userAvaStr
{
    [self.userImgView emo_AFImage:userAvaStr placehoderImage:DEFAULT_USERHEAD];
}
- (void)setUserNameStr:(NSString *)userNameStr
{
    self.userNameLab.text=userNameStr;
}
// 结束动画
- (void)svgaPlayer:(SVGAPlayer *)player didAnimatedToPercentage:(CGFloat)percentage{
    
    if (percentage == 1) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.isSvgAnimation = NO;
            self.voiceView.hidden = YES;
        });

    }

}

- (void)playSpeakShowSVGAAction{
    
    if (self.isSvgAnimation == NO)
    {
        [self.parser parseWithNamed:@"EMO_sound_waves" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.voiceView.videoItem = videoItem;
                    self.voiceView.hidden = NO;
                    self.isSvgAnimation = YES;
                    [self.voiceView startAnimation];

                });
            }
        } failureBlock:^(NSError * _Nonnull error) { }];
        
    }
    
}

#pragma mark lazy
- (SVGAPlayer *)voiceView
{
    if (!_voiceView) {
        _voiceView = [[SVGAPlayer alloc]initWithFrame:FRAME(0, 0, 80, 80)];
        _voiceView.loops = 1;
        _voiceView.clearsAfterStop = true;
        _voiceView.fillMode=@"Forward";
        _voiceView.userInteractionEnabled = NO;
        _voiceView.contentMode = UIViewContentModeScaleAspectFill;
        _voiceView.delegate = self;
    }
    return _voiceView;
}
- (SVGAParser *)parser
{
    if (!_parser)
    {
        _parser = [[SVGAParser alloc]init];
    }
    return _parser;
}


- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView=[[UIImageView alloc]initWithImage:IMAGE(@"")];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}

- (UILabel *)userNameLab
{
    if (!_userNameLab)
    {
        _userNameLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        _userNameLab.text=@"9";
    }
    return _userNameLab;
}
@end
