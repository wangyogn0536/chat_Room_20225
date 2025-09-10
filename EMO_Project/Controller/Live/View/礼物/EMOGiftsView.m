//
//  EMOGiftsView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOGiftsView.h"
#import "EMOGiftsChildView.h"

@interface EMOGiftsView ()<JXCategoryViewDelegate,JXCategoryListContainerViewDelegate,EMOBaseViewDelegate>

/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

/* view */
@property(nonatomic, strong) JXCategoryListContainerView   * containerView;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * childViews;

/** <#statements#>  */
//@property (nonatomic, strong) UIButton   * allBtn;

@property (nonatomic, strong) UIButton   * cleanBtn;

/** <#statements#>  */
@property (nonatomic, strong) EMOGiftsChildView   * childView;

@end

@implementation EMOGiftsView

- (JXCategoryListContainerView *)containerView{
    if (!_containerView) {
        JXCategoryListContainerView *conView = [[JXCategoryListContainerView alloc] initWithType:JXCategoryListContainerType_ScrollView delegate:self];
        conView.backgroundColor = UIColor.clearColor;
        [self addSubview:conView];
        _containerView = conView;
    }
    return _containerView;
}

//- (UIButton *)allBtn{
//    if (!_allBtn) {
//        _allBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(12) title:@"全部送出"];
//        _allBtn.yy_radius = 10;
//        _allBtn.backgroundColor = RGBS(0xffffff, 0.1);
//        _allBtn.hidden = YES;
//        [_allBtn addTarget:self action:@selector(buttonAction) forControlEvents:UIControlEventTouchUpInside];
//        [self addSubview:_allBtn];
//    }
//    return _allBtn;
//}

- (UIButton *)cleanBtn{
    if (!_cleanBtn) {
        _cleanBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(12) title:@"全部送出"];
        _cleanBtn.yy_radius = 10;
        _cleanBtn.backgroundColor = RGBS(0xffffff, 0.1);
        _cleanBtn.hidden = YES;
        [_cleanBtn addTarget:self action:@selector(buttonCleanAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_cleanBtn];
    }
    return _cleanBtn;
}

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(0,0 , KSCREEN_W, 40)];
        titleView.delegate             = self;
        titleView.titleColor           = FCOLOR(@"#ffffff");
        titleView.titleSelectedColor   = FCOLOR(@"#ffffff");
        titleView.titleFont            = PFSCMedium(15);
        titleView.titleSelectedFont    = PFSCMedium(15);
//        titleView.titles = @[@"礼物",@"盲盒",@"背包"];
        titleView.titles = @[@"礼物",@"背包"];
        titleView.cellSpacing = 0;
        titleView.cellWidth = 50;
        titleView.averageCellSpacingEnabled = NO;
        titleView.titleColorGradientEnabled   = YES;
        [self addSubview:titleView];

        JXCategoryIndicatorLineView *lineView = [[JXCategoryIndicatorLineView alloc] init];
        lineView.indicatorColor               = FCOLOR(@"#ffffff");
        lineView.indicatorWidth               = 10;
        lineView.indicatorHeight              = 3;
        titleView.indicators                  = @[lineView];
        
        _titleView = titleView;
    }
    return _titleView;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.childViews = @[].mutableCopy;
        
        for (int i=0; i<2; i++) {
            EMOGiftsChildView *view = [[EMOGiftsChildView alloc]init];
            view.giftType = i;
            view.delegate = self;
            [self.childViews addObject:view];
            
            WeakSelf
            view.boxTotlaPriceBlock = ^(NSInteger price) {
                weakSelf.boxTotlaPriceBlock(price);
            };
        }

        self.titleView.listContainer = self.containerView;
        self.containerView.frame = FRAME(0, 44, KSCREEN_W, 246);

//        [self.allBtn mas_makeConstraints:^(MASConstraintMaker *make) {
//            make.right.mas_equalTo(-15);
//            make.centerY.mas_equalTo(self.titleView.mas_centerY);
//            make.size.mas_equalTo(SIZE(60, 20));
//        }];
        
        [self.cleanBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-10);
            make.centerY.mas_equalTo(self.titleView.mas_centerY);
            make.size.mas_equalTo(SIZE(60, 20));
        }];
        [self.cleanBtn setHidden:YES];
    }
    return self;
}

- (void)buttonAction{
    
    if (!self.selectModel) {
        HUD(@"请选择礼物");
        return;
    }
    
    if (self.allGiftSendBlock) {
        self.allGiftSendBlock();
    }
    
}

- (void)buttonCleanAction{
    
    if (self.cleanGiftSendBlock) {
        self.cleanGiftSendBlock(self.boxArr, self.totlaPrice);
    }
    
}

//返回列表的数量
- (NSInteger)numberOfListsInlistContainerView:(JXCategoryListContainerView *)listContainerView {
    return self.childViews.count;
}

//根据下标index返回对应遵从`JXCategoryListContentViewDelegate`协议的列表实例
- (id<JXCategoryListContentViewDelegate>)listContainerView:(JXCategoryListContainerView *)listContainerView initListForIndex:(NSInteger)index {
    return self.childViews[index];
}


- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    _giftType = index;
    
    if (_giftType == EMORoomGiftBox) {
//        _allBtn.hidden = NO;
        _cleanBtn.hidden = NO;

        if (self.chooseBoxGiftBlock) {
            self.chooseBoxGiftBlock(nil);
        }
        
    }else{
//        _allBtn.hidden = YES;
        _cleanBtn.hidden = YES;

    }
    
    if (self.changeItemBlock) {
        self.changeItemBlock(_giftType);
    }
    
    self.childView = self.childViews[index];
    
    [self refreshBoxGifts:^(NSInteger index) {
        
    }];
}

- (void)_viewSelect:(id)view index:(NSInteger)index{
    
    self.selectModel = view;
    
    if (_giftType == EMORoomGiftBox) {
    
        if (self.chooseBoxGiftBlock) {
            self.chooseBoxGiftBlock(view);
        }
    
    }
}

- (void)_viewSelect:(id)view obj:(id)obj index:(NSInteger)index{
    
    self.boxArr = obj;
    
    self.totlaPrice = index;
    
}

- (void)refreshBoxGifts:(void (^)(NSInteger))successBlock{
    
    if (_giftType == EMORoomGiftBox) {
        [self.childView refreshBoxGifts:^(NSInteger index) {
            
            if (successBlock) {
                successBlock(index);
            }
            
        }];
    }else{

        if (successBlock) {
            successBlock(index);
        }
        
    }
    
}


@end
