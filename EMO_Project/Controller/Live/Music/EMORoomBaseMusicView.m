//
//  EMORoomBaseMusicView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMORoomBaseMusicView.h"

@implementation EMORoomBaseMusicView

- (UIView *)view{
    if (!_view) {
        _view = [UIView new];
        _view.backgroundColor = RGBS(0xffffff, 0.01);
        [self addSubview:_view];
    }
    return _view;
}

- (UILabel *)nameLab{
    if (!_nameLab) {
        _nameLab = [UILabel labelWithText:@"道士下山" font:PFSCBold(10) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _nameLab;
}

- (UISlider *)musicSlider{
    if (!_musicSlider) {
        _musicSlider = [[UISlider alloc]init];
        _musicSlider.minimumTrackTintColor = FCOLOR(@"#E4AFFF");
        _musicSlider.maximumTrackTintColor = FCOLOR(@"#F0F0F0");
        _musicSlider.thumbTintColor = [UIColor whiteColor];
        _musicSlider.minimumValue = 0;//设置最小值
        _musicSlider.maximumValue = 1;//设置最大值
        _musicSlider.value = 0.5;//设置默认值
        // 通常状态下
        [_musicSlider setThumbImage:IMAGE(@"EMO_room_img_20") forState:UIControlStateNormal];
        // 滑动状态下
        [_musicSlider setThumbImage:IMAGE(@"EMO_room_img_20") forState:UIControlStateHighlighted];
        [_musicSlider addTarget:self action:@selector(sliderAction:) forControlEvents:UIControlEventValueChanged];
    }
    return _musicSlider;
}

- (UISlider *)microSlider{
    if (!_microSlider) {
        _microSlider = [[UISlider alloc]init];
        _microSlider.minimumTrackTintColor = FCOLOR(@"#E4AFFF");
        _microSlider.maximumTrackTintColor = FCOLOR(@"#F0F0F0");
        _microSlider.thumbTintColor = [UIColor whiteColor];
        _microSlider.minimumValue = 0;//设置最小值
        _microSlider.maximumValue = 1;//设置最大值
        _microSlider.value = 0.5;//设置默认值
        // 通常状态下
        [_microSlider setThumbImage:IMAGE(@"EMO_room_img_20") forState:UIControlStateNormal];
        // 滑动状态下
        [_microSlider setThumbImage:IMAGE(@"EMO_room_img_20") forState:UIControlStateHighlighted];
        [_microSlider addTarget:self action:@selector(sliderAction:) forControlEvents:UIControlEventValueChanged];

    }
    return _microSlider;
}

- (void)sliderAction:(UISlider *)sender{
    
    NSInteger index = 0;
    if (sender == _musicSlider) {
        
        [EMOAPPTool setMusicVolume:sender.value * 100];
        
        self.numLab1.text = FORMAT(@"%.0f",sender.value * 100);
        index = 1;
    }else{
        
        [EMOAPPTool setPeopleVolume:sender.value * 100];
        self.numLab2.text = FORMAT(@"%.0f",sender.value * 100);
        index = 2;
    }
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomChangeVolume, @{@"index":@(index)});
}


- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        [self.view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(kNavHeight+55);
            make.size.mas_equalTo(SIZE(190, 188));
        }];
        
        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_room_img_18")];
        imgView.userInteractionEnabled = YES;
        [self.view addSubview:imgView];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(0);
            make.right.mas_equalTo(0);
            make.bottom.mas_equalTo(0);
        }];
        
        
        [imgView addSubview:self.nameLab];
        [self.nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(25);
            make.right.mas_equalTo(-25);
            make.top.mas_equalTo(15);
        }];
        
        
        NSArray *imgArr = @[@"EMO_room_btn_30",@"EMO_room_btn_33",@"EMO_room_btn_32"]; //,@"EMO_room_btn_35"
        UIButton *baseBtn;
        
        for (int i=0; i<imgArr.count; i++) {
            UIButton *button = [UIButton buttonWithImage:imgArr[i]];
            button.tag = i+1;
            [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
            [imgView addSubview:button];
            if (i==0) {
                _leftBtn = button;
            }else if (i==1) {
                [button setImage:IMAGE(@"EMO_room_btn_31") forState:UIControlStateSelected];
                _playBtn = button;
            }else{
                _rightBtn = button;
            }
            
            [button mas_makeConstraints:^(MASConstraintMaker *make) {
                 
                make.size.mas_equalTo(SIZE(35, 35));
                make.top.mas_equalTo(40);
                if (!baseBtn) {
                    make.right.mas_equalTo(imgView.mas_centerX).offset(-27.5);
                }else{
                        make.left.mas_equalTo(baseBtn.mas_right).offset(7.5);
                }
            }];
            baseBtn = button;
        }
        
        UIButton *playTypeBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(11) title:@" 顺序播放"];
        [playTypeBtn setImage:IMAGE(@"EMO_room_btn_35") forState:0];
        playTypeBtn.tag = 4;
        playTypeBtn.backgroundColor = RGBS(0xE4AFFF, 0.3);
        playTypeBtn.yy_radius = 12;
        [playTypeBtn addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [imgView addSubview:playTypeBtn];
        _playTypeBtn = playTypeBtn;
        
        [playTypeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.top.mas_equalTo(90);
            make.size.mas_equalTo(SIZE(75, 24));
        }];
        
        
        
        UILabel *musicLab = [UILabel labelWithText:@"音乐" font:PFSCRegular(9) textColor:@"#ffffff" textAlignment:0];
        [imgView addSubview:musicLab];
        
        UILabel *voiceLab = [UILabel labelWithText:@"人声" font:PFSCRegular(9) textColor:@"#ffffff" textAlignment:0];
        [imgView addSubview:voiceLab];
        
        UILabel *numLab1 = [UILabel labelWithText:@"50" font:PFSCRegular(9) textColor:@"#ffffff" textAlignment:0];
        [imgView addSubview:numLab1];
        _numLab1 = numLab1;
        
        UILabel *numLab2 = [UILabel labelWithText:@"50" font:PFSCRegular(9) textColor:@"#ffffff" textAlignment:0];
        [imgView addSubview:numLab2];
        _numLab2 = numLab2;

        [musicLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(130);
            make.size.mas_equalTo(SIZE(20, 11));
            make.left.mas_equalTo(16);
        }];
        
        [voiceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(musicLab.mas_bottom).offset(23);
            make.size.mas_equalTo(SIZE(20, 11));
            make.left.mas_equalTo(16);
        }];
        
        [numLab1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.width.mas_equalTo(26);
            make.centerY.mas_equalTo(musicLab);
        }];
        
        [numLab2 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.width.mas_equalTo(26);
            make.centerY.mas_equalTo(voiceLab);
        }];
        
        [imgView addSubview:self.musicSlider];
        [imgView addSubview:self.microSlider];
        
        [self.musicSlider mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(musicLab.mas_right).offset(4);
            make.right.mas_equalTo(numLab1.mas_left).offset(-5);
            make.height.mas_equalTo(20);
            make.centerY.mas_equalTo(musicLab);
        }];
        
        [self.microSlider mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(voiceLab.mas_right).offset(4);
            make.right.mas_equalTo(numLab2.mas_left).offset(-5);
            make.height.mas_equalTo(20);
            make.centerY.mas_equalTo(voiceLab);
        }];

        UIButton *musicListBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCRegular(11) title:@" 歌单列表"];
        [musicListBtn setImage:IMAGE(@"EMO_room_img_23") forState:0];
        [musicListBtn addTarget:self action:@selector(musicListAction) forControlEvents:UIControlEventTouchUpInside];
        musicListBtn.backgroundColor = RGBS(0xE4AFFF, 0.3);
        musicListBtn.yy_radius = 12;
        [imgView addSubview:musicListBtn];
        
        [musicListBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-10);
            make.top.mas_equalTo(90);
            make.size.mas_equalTo(SIZE(75, 24));
        }];
        
        CGFloat value1 = [EMOAPPTool musicVolume];
        CGFloat progress1 = value1 / 100.0;
        _musicSlider.value =  progress1;
        
        CGFloat value2 = [EMOAPPTool peopleVolume];
        CGFloat progress2 = value2 / 100.0;
        _microSlider.value =  progress2;
        
        self.numLab1.text = FORMAT(@"%.0f",value1);
        self.numLab2.text = FORMAT(@"%.0f",value2);

    }
    return self;
}




- (void)musicListAction{
    
    self.hidden = YES;
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMusicLibrary, @{});
    
}


@end
