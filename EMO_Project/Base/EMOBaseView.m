//
//  EMOBaseView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOBaseView.h"

@interface EMOBaseView ()

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * emptyImgView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * emptyLab;
/** <#statements#>  */
@property (nonatomic, strong) UIView   * emptyView;

@end

@implementation EMOBaseView

- (UIView *)emptyView{
    if (!_emptyView) {
        _emptyView = [[UIView alloc]init];
        [self addSubview:_emptyView];
        
        [_emptyView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(120);
            make.centerX.mas_equalTo(0);
        }];
    }
    return _emptyView;
}

- (UIImageView *)emptyImgView{
    if (!_emptyImgView) {
        _emptyImgView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_empty_img")];
        [self.emptyView addSubview:_emptyImgView];
        
        [_emptyImgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
    }
    return _emptyImgView;
}

- (UILabel *)emptyLab{
    if (!_emptyLab) {
        _emptyLab = [UILabel labelWithText:@"空空如也" font:PFSCMedium(16) textColor:@"#929292" textAlignment:NSTextAlignmentCenter];
        [self.emptyView addSubview:_emptyLab];
        
        [_emptyLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.emptyImgView.mas_bottom).offset(20);
            make.centerX.mas_equalTo(0);
            make.bottom.mas_equalTo(0);
        }];
    }
    return _emptyLab;
}

- (void)showEmpty:(NSString *)title{
    
    self.emptyView.hidden = NO;
    self.emptyLab.text = title;
    
}

- (void)hiddenEmpty{
    
    self.emptyView.hidden = YES;
    
}

- (void)drawRect:(CGRect)rect{
    self.page = 1;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        self.page = 1;
    }
    return self;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.page = 1;
    }
    return self;
}

- (UIViewController*)controller {
    for (UIView* next = [self superview]; next; next = next.superview) {
        UIResponder* nextResponder = [next nextResponder];
        if ([nextResponder isKindOfClass:[UIViewController class]]) {
            return (UIViewController*)nextResponder;
        }
    }
    return nil;
}

- (NSMutableArray *)dataArr{
    if (!_dataArr) {
        _dataArr = [NSMutableArray array];
    }
    return _dataArr;
}

- (void)autoEndRefreshAndHideTableFooterView:(UIScrollView *)scrollView isFailure:(BOOL)isFailure sizeCount:(NSInteger)sizeCount resultListCount:(NSInteger)listCount{
    if (!isFailure) {
        //当页码为1的时候重新刷新没有数据
        if (self.page == 1) {
            [scrollView.mj_footer resetNoMoreData];
        }
        if (scrollView.mj_footer.hidden) {
            [scrollView.mj_footer setHidden:NO];
        }
        
        //当第一次请求为空数据的时候，隐藏footerView
        if (listCount == 0 && self.page == 1) {
            [scrollView.mj_footer setHidden:YES];
        }
        else if (listCount == 0 && self.page > 1){
            self.page = self.page -1;
        }
    }
    
    [scrollView.mj_header endRefreshing];
    [scrollView.mj_footer endRefreshing];
    
    //没有更多数据要放到刷新之后
    if (listCount < sizeCount && !isFailure) {
        [scrollView.mj_footer endRefreshingWithNoMoreData];
    }
}

- (void)dealloc{
    
    [NOTIFICATIONCENTER removeObserver:self];
}

@end
