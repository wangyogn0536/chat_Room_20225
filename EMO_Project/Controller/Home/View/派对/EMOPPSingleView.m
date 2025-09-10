//
//  EMOPPSingleView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMOPPSingleView.h"


@interface EMOPPSingleView ()
/**
 *  主图
 */
@property (nonatomic, strong) UIImageView *mainImageView;

@property (nonatomic, strong) UIImageView *coverView;

@property (nonatomic, strong) UILabel *titleLab;

@property(nonatomic,strong)UIImageView * voiceBgView;

@property(nonatomic,strong)UIImageView * playImgView;

@property(nonatomic,strong)UIImageView * voiceImgView;

@property(nonatomic,strong)UIImageView * callImgView;


@property(nonatomic,strong)NSString * voiceUrl;

@end

@implementation EMOPPSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        [self setupSubView];
        
        [self setupViewlayout];
    }
    return self;
}
-(void)setupSubView
{
    [self addSubview:self.mainImageView];
    [self addSubview:self.titleLab];
    
    [self addSubview:self.coverView];
    [self.coverView addSubview:self.voiceBgView];
    [self.coverView addSubview:self.callImgView];

    [self.voiceBgView addSubview:self.playImgView];
    [self.voiceBgView addSubview:self.voiceImgView];

}
-(void)setupViewlayout
{
    self.mainImageView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsZero);
    self.mainImageView.cornerRadius=15;

    self.coverView.sd_resetLayout
    .bottomSpaceToView(self, 0)
    .rightSpaceToView(self, 0)
    .leftSpaceToView(self, 0)
    .heightIs(40);

    self.titleLab.sd_resetLayout
    .bottomSpaceToView(self.coverView, 0)
    .leftSpaceToView(self, 10)
    .rightSpaceToView(self, 10)
    .autoHeightRatio(0);

    [self.titleLab setMaxNumberOfLinesToShow:2];

    self.callImgView.sd_resetLayout
    .rightSpaceToView(self.coverView, 10)
    .centerYEqualToView(self.coverView)
    .widthIs(30)
    .heightIs(30);

    self.voiceBgView.sd_resetLayout
    .leftSpaceToView(self.coverView, 10)
    .centerYEqualToView(self.coverView)
    .widthIs(86)
    .heightIs(28);
    
    self.playImgView.sd_resetLayout
    .leftSpaceToView(self.voiceBgView, 10)
    .centerYEqualToView(self.voiceBgView)
    .widthIs(8)
    .heightIs(12);
    
    self.voiceImgView.sd_resetLayout
    .rightSpaceToView(self.voiceBgView, 10)
    .centerYEqualToView(self.voiceBgView)
    .widthIs(32)
    .heightIs(16);
}

- (void)setDataModel:(EMOBaseModel *)dataModel
{
    EMOBannerModel * bannerModel =(EMOBannerModel *)dataModel;

    [self.mainImageView setImage:IMAGE(bannerModel.cover)];

    [self setupViewlayout];

}
// 播放录音
- (void)playRecordAction {
    
    WS(weakSelf);
    if (EMORecordPlayManager.instance.currentPlayUrl.length > 0) {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.playImgView setImage:IMAGE(@"播放")];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
        [EMORecordPlayManager.instance stop];
        return;
    }
    [self.playImgView setImage:IMAGE(@"暂停")];

    NSURL * pathUrl;
    if ([self.voiceUrl containsString:@"http"])
    {
        pathUrl=[NSURL URLWithString:self.voiceUrl];
    }else
    {
        pathUrl=[NSURL fileURLWithPath:self.voiceUrl];
    }
    [EMORecordPlayManager.instance playWithUrlStr:[NSData dataWithContentsOfURL:pathUrl] success:^(BOOL success) {
        if (success)
        {
            EMORecordPlayManager.instance.currentPlayUrl = weakSelf.voiceUrl;

        }else
        {
            HUD(@"播放失败");
            dispatch_async(dispatch_get_main_queue(), ^{
                [weakSelf.playImgView setImage:IMAGE(@"播放")];
            });

            EMORecordPlayManager.instance.currentPlayUrl = @"";

        }
    } complete:^(NSError * _Nonnull error) {
        
        dispatch_async(dispatch_get_main_queue(), ^{
            [weakSelf.playImgView setImage:IMAGE(@"播放")];
        });

        EMORecordPlayManager.instance.currentPlayUrl = @"";
    }];
}

-(void)stopPlay
{
    [EMORecordPlayManager.instance stop];
    EMORecordPlayManager.instance.currentPlayUrl = @"";
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.playImgView setImage:IMAGE(@"播放")];
    });

}

- (UIImageView *)mainImageView {
    
    if (_mainImageView == nil) {
        _mainImageView = [[UIImageView alloc] init];
        _mainImageView.userInteractionEnabled = YES;
        _mainImageView.contentMode = 2;
    }
    return _mainImageView;
}

- (UIImageView *)coverView {
    if (_coverView == nil) {
        _coverView=[[UIImageView alloc]initWithImage:IMAGE(@"mydowncover")];
    }
    return _coverView;
}
- (UIImageView *)callImgView {
    if (_callImgView == nil) {
        _callImgView=[[UIImageView alloc]initWithImage:IMAGE(@"myhomecall")];
    }
    return _callImgView;
}

- (UIImageView *)playImgView
{
    if (!_playImgView)
    {
        _playImgView=[[UIImageView alloc]initWithImage:IMAGE(@"myvoiceplay")];
        _playImgView.contentMode=UIViewContentModeScaleAspectFit;
        _playImgView.clipsToBounds=YES;
    }
    return _playImgView;
}

- (UIImageView *)voiceImgView
{
    if (!_voiceImgView)
    {
        _voiceImgView=[[UIImageView alloc]initWithImage:IMAGE(@"myyinbo")];
        _voiceImgView.contentMode=UIViewContentModeScaleAspectFill;
        _voiceImgView.clipsToBounds=YES;

    }
    return _voiceImgView;
}
- (UIImageView *)voiceBgView
{
    if (!_voiceBgView)
    {
        _voiceBgView=[[UIImageView alloc]initWithImage:IMAGE(@"myvoicebk")];
        _voiceBgView.userInteractionEnabled=YES;
        WS(weakSelf);
        [_voiceBgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            NSLog(@"play");
//            [weakSelf playRecordAction];
        }];

    }
    return _voiceBgView;
}
- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"宝贝~快给我打电话吧";
    }
    return _titleLab;
}



@end
