//
//  EMOGameAnimationView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/18.
//

#import "EMOGameAnimationView.h"

@interface EMOGameAnimationView ()<JXCategoryViewDelegate>

/** <#statements#>  */
@property (nonatomic, strong) JXCategoryTitleImageView   * titleImageView;

@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

/** <#statements#>  */
@property (nonatomic, strong) UIView   * view;


@end

@implementation EMOGameAnimationView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.mainView = [[UIView alloc] init];
        [self addSubview:self.mainView];

//        _view = [UIView new];
//        _view.backgroundColor = UIColor.whiteColor;
//        _view.yy_radius = 20;
//        [self addSubview:_view];
//
//        [_view mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.left.right.mas_equalTo(0);
//            make.bottom.mas_equalTo(self.mainView.mas_top).mas_equalTo(-5);
//            make.height.mas_equalTo(40);
//        }];
        
    }
    return self;
}

- (JXCategoryTitleImageView *)titleImageView{
    
    if (!_titleImageView) {
        
        NSArray *data = [USERDEFAULTS objectForKey:EMO_Banner_Data];
        NSArray *bannerData = [EMOBannerModel mj_objectArrayWithKeyValuesArray:data];

        NSMutableArray *images = @[].mutableCopy;
        NSMutableArray *titles = @[].mutableCopy;
        NSMutableArray *types = [NSMutableArray array];

        for (EMOBannerModel * model in bannerData) {
            [images addObject:URL(model.cover_url)];
            [titles addObject:model.title];
            [types addObject:@(JXCategoryTitleImageType_LeftImage)];
        }
        
        _titleImageView = [[JXCategoryTitleImageView alloc]init];
        _titleImageView.titles = titles;
        _titleImageView.imageURLs = images;
        _titleImageView.selectedImageURLs = images;
        _titleImageView.delegate             = self;
        _titleImageView.titleColor           = FCOLOR(@"#323232");
        _titleImageView.titleSelectedColor   = FCOLOR(@"#FF4564");
        _titleImageView.titleFont            = PFSCRegular(12);
        _titleImageView.titleSelectedFont    = PFSCBold(12);
        _titleImageView.imageZoomEnabled = YES;
        _titleImageView.defaultSelectedIndex = self.selectIndex;
        _titleImageView.imageZoomScale = 1;
        _titleImageView.averageCellSpacingEnabled = NO;
        _titleImageView.imageTypes = types;
        _titleImageView.loadImageCallback = ^(UIImageView *imageView, NSURL *imageURL) {
            [imageView sd_setImageWithURL:imageURL placeholderImage:IMAGE(@" ")];
        };
    }
    return _titleImageView;
    
}

/**
 点击选中的情况才会调用该方法

 @param categoryView categoryView对象
 @param index 选中的index
 */
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    
    if (self.isAnimation) {
            
        return;
    }
    
    NSArray *data = [USERDEFAULTS objectForKey:EMO_Banner_Data];
    NSArray *bannerData = [EMOBannerModel mj_objectArrayWithKeyValuesArray:data];
    EMOBannerModel *model = bannerData[index];

    NSDictionary *dict = @{
        @"index":@(index),
        @"title":KIFISNULL(model.title),
        @"model":model
    };
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomBannerAction, dict);
}

/**
 控制能否点击Item

 @param categoryView categoryView对象
 @param index 准备点击的index
 @return 能否点击
 */
- (BOOL)categoryView:(JXCategoryBaseView *)categoryView canClickItemAtIndex:(NSInteger)index{
    
    if (self.isAnimation) {
        return NO;
    }
    
    return YES;
    
}

- (void)setSelectIndex:(NSInteger)selectIndex{
    _selectIndex = selectIndex;
    
    [_view addSubview:self.titleImageView];
    
    [self.titleImageView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.right.mas_equalTo(-10);
        make.top.bottom.mas_equalTo(0);
    }];
    
}


- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{

    if (self.isAnimation) {
        return;
    }
    
    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }

    if (self.touchNoRespod) {
        return;
    }

    [self closeView];

}

- (void)closeView
{
    [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.mas_bottom).offset((self.mainView.getHeight - self.hiddenHeight));
    }];
    self.hidden = YES;
    
    if (self.closeViewBlock) {
        self.closeViewBlock();
    }
}



- (void)startAnimation
{
    self.hidden = NO;
    
    [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
    }];

}

@end
