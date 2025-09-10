//
//  EMORoomBaseMusicView.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/30.
//

#import "EMOBaseView.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomBaseMusicView : EMOBaseView

/** view  */
@property (nonatomic, strong) UIView   * view;
/** name  */
@property (nonatomic, strong) UILabel   * nameLab;
/** left time  */
@property (nonatomic, strong) UILabel   * leftTimeLab;
/** right time  */
@property (nonatomic, strong) UILabel   * rightTimeLab;

/** 播放按钮  */
@property (nonatomic, strong) UIButton   * leftBtn;
@property (nonatomic, strong) UIButton   * playBtn;
@property (nonatomic, strong) UIButton   * rightBtn;

/** 播放状态  */
@property (nonatomic, strong) UIButton   * typeBtn;

/** 音乐音量  */
@property (nonatomic, strong) UISlider   * musicSlider;

/** 麦克风音量  */
@property (nonatomic, strong) UISlider   * microSlider;

/** 播放顺序  */
@property (nonatomic, strong) UIButton   * playTypeBtn;


/** 播放模式 0 循环播放 1 单曲循环 2 随机播放 */
@property (nonatomic, assign) NSInteger    playType;

@property (nonatomic, strong) UILabel   * numLab1;
@property (nonatomic, strong) UILabel   * numLab2;
@end

NS_ASSUME_NONNULL_END
