//
//  EMOEmojiView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOEmojiView.h"
#import "EMOGiftController.h"
#import "EMOFaceEmojiController.h"

@interface EMOEmojiView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,EMOControllerDelegate>

@property (nonatomic, strong) JXCategoryImageView *categoryView;
@property (nonatomic, strong) JXCategoryListContainerView *listContainerView;

/* 内容VC **/
@property (nonatomic, strong) NSMutableArray   * childsVC;


@end

@implementation EMOEmojiView

// 分页菜单视图
- (JXCategoryImageView *)categoryView {
    if (!_categoryView) {
        _categoryView = [[JXCategoryImageView alloc] init];
        _categoryView.delegate = self;
        _categoryView.contentScrollViewClickTransitionAnimationEnabled = NO;
        _categoryView.frame = FRAME(15, 3.5, 50 * self.childsVC.count, 33);
        _categoryView.listContainer = self.listContainerView;
    }
    return _categoryView;
}

// 列表容器视图
- (JXCategoryListContainerView *)listContainerView {
    if (!_listContainerView) {
        _listContainerView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        _listContainerView.frame = FRAME(0, 40, KSCREEN_W, 275);
    }
    return _listContainerView;
}


- (instancetype)initGif:(BOOL)isGif
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = FCOLOR(@"#ffffff");
        
        self.frame = FRAME(0, 0, KSCREEN_W, 315 + kTabBottomHeight);

        NSData * data =[USERDEFAULTS objectForKey:EMO_EMOJI];
        NSArray *array = [NSKeyedUnarchiver unarchiveObjectWithData:data];

        NSMutableArray *datas = [EMOEmojiModel mj_objectArrayWithKeyValuesArray:array];

        if (isGif) {
            self.dataArr = datas.mutableCopy;
        }
        
        [self creatUI];

    }
    return self;
}

- (void)creatUI{
    
    NSMutableArray *imgUrls = @[].mutableCopy;
    self.childsVC = @[].mutableCopy;
    
    EMOFaceEmojiController *emoji = EMOFaceEmojiController.new;
    emoji.delegate = self;
    [imgUrls addObject:URL(@"111")];
    [self.childsVC addObject:emoji];

    for (int i=0 ;i < self.dataArr.count; i++) {
        
        EMOEmojiModel *model = self.dataArr[i];
        [imgUrls addObject:URL(model.static_url)];
        
        EMOGiftController *vc = EMOGiftController.new;
        vc.delegate = self;
        vc.model = model;
        [self.childsVC addObject:vc];

    }
    
    self.categoryView.imageURLs = imgUrls;
    self.categoryView.selectedImageURLs = imgUrls;
    
    self.categoryView.imageZoomEnabled = NO;
    self.categoryView.imageCornerRadius = 0;
    self.categoryView.imageSize = SIZE(40, 33);
    self.categoryView.contentEdgeInsetLeft = 0;
    self.categoryView.cellSpacing = 5;
    self.categoryView.loadImageCallback = ^(UIImageView *imageView, NSURL *imageURL) {
        
        [imageView sd_setImageWithURL:imageURL placeholderImage:IMAGE(@"menu")];
        
    };

    // 初始化指示器视图
    JXCategoryIndicatorImageView *indicatorImageView = [[JXCategoryIndicatorImageView alloc] init];
    indicatorImageView.indicatorImageView.image = IMAGE(@"EMO_emoji_back");
    indicatorImageView.indicatorImageViewSize = CGSizeMake(33, 33);
    self.categoryView.indicators = @[indicatorImageView];
    
    UIView *view = UIView.new;
    view.backgroundColor = UIColor.whiteColor;
    view.frame = FRAME(0, 0, KSCREEN_W, 40);
    [self addSubview:view];
    
    [view addSubview:self.categoryView];
    
    [self addSubview:self.listContainerView];
    
}


- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childsVC[index];
}

- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.childsVC.count;
}

- (void)_controllerSelect:(id)view index:(NSInteger)index{
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
        [self.delegate _viewSelect:view index:index];        
    }
}


@end
