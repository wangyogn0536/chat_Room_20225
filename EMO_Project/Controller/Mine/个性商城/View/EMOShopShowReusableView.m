//
//  EMOShopShowReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/5.
//

#import "EMOShopShowReusableView.h"

@interface EMOShopShowReusableView ()

/* <#statements#> **/
@property (nonatomic, strong) UIImageView   * imgView;

/* <#statements#> **/
@property (nonatomic, strong) UIImageView   * avatatView;

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * boxView;

@property(nonatomic,strong)UILabel *titleLab;

@property(nonatomic, strong) SVGAPlayer   * player;


@end
@implementation EMOShopShowReusableView

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {

        [self.imgView emo_AFImage:USER.info.avatar placehoderImage:@" "];
        [self.avatatView emo_AFImage:USER.info.avatar placehoderImage:@" "];

        self.imgView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        
        self.boxView.sd_layout
        .topSpaceToView(self, 16)
        .centerXEqualToView(self)
        .widthIs(110)
        .heightEqualToWidth();
        
        self.avatatView.sd_layout
        .centerXEqualToView(self.boxView)
        .centerYEqualToView(self.boxView)
        .widthIs(70)
        .heightEqualToWidth();
        
        self.titleLab.sd_layout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.avatatView, 10)
        .heightIs(23);
        [self EMOAddNotifiCationEvent];
    }
    return self;
}
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    if (event==EMORYActionEventShopShowNoti)
    {
        EMODecorateModel *model = param[@"model"];
        
        NSInteger type =[param[@"type"] integerValue];
        NSInteger index =[param[@"index"] integerValue];
        
        if (index!=self.type)
        {
            return;
        }
        if (type == EMOMainWheatType) {
            NSString *gifStr = model.static_url;
            [self.boxView sd_setImageWithURL:URL(gifStr)];
            self.titleLab.text=model.name;
        }else{
            
            NSString *svgaStr = model.animation_url;
            if (svgaStr.length > 0 && [svgaStr containsString:@"svga"]) {
                
                [self.player stopAnimation];
                [[SVGAParser new] parseWithURL:URL(svgaStr) completionBlock:^(SVGAVideoEntity * _Nullable videoItem) {
                    if(videoItem !=nil) {
                        self.player.videoItem = videoItem;
                        [self.player startAnimation];
                        self.player.hidden = NO;
                        
                        if (type == EMOMainApproachType) {
                            NSAttributedString *text = [[NSAttributedString alloc] initWithString:@"Pony send Kitty flowers."
                                                                                        attributes:@{
                                                                                                    NSForegroundColorAttributeName: [UIColor whiteColor],
                                                                                                    NSFontAttributeName: [UIFont boldSystemFontOfSize:28.0],
                                                                                                    }];
                            [self.player setAttributedText:text forKey:@"banner"];
                        }
                        
                    }
                } failureBlock:^(NSError * _Nullable error) {
                    self.player.hidden = YES;
                }];
                
            }
            
        }

    }
}


- (UIImageView *)imgView{
    if (!_imgView) {
        _imgView = [[UIImageView alloc]initWithImage:IMAGE(@"")];
        _imgView.yy_radius = 0;
        _imgView.contentMode = 2;
        [self addSubview:_imgView];
        
        UIVisualEffectView *effectView = [[UIVisualEffectView alloc] initWithEffect:[UIBlurEffect effectWithStyle:(UIBlurEffectStyleDark)]];
        [_imgView addSubview:effectView];
        
        [effectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.offset(0);
        }];
    }
    return _imgView;
}

- (UIImageView *)avatatView{
    if (!_avatatView) {
        _avatatView = [[UIImageView alloc]initWithImage:IMAGE(@" ")];
        _avatatView.contentMode = 2;
        _avatatView.yy_radius = 35;
        _avatatView.backgroundColor = UIColor.grayColor;
        [self addSubview:_avatatView];
    }
    return _avatatView;
}

- (UIImageView *)boxView{
    if (!_boxView) {
        _boxView = [[UIImageView alloc]init];
        _boxView.contentMode = UIViewContentModeScaleToFill;

        [self addSubview:_boxView];
    }
    return _boxView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        [self addSubview:_titleLab];
    }
    return _titleLab;
}

- (SVGAPlayer *)player{
    if (!_player) {
        _player = [[SVGAPlayer alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, 162)];
        _player.loops = 1;
        _player.clearsAfterStop = true;
        _player.fillMode=@"Forward";
        _player.userInteractionEnabled = NO;
        _player.contentMode = 1;
        [self addSubview:_player];
    }
    return _player;
}

@end
