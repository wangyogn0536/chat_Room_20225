//
//  FISHFriendController.m
//  iOS_Project
//
//  Created by 张维 on 2021/7/20.
//

#import "FISHFriendController.h"
#import "FISHCPFriendsView.h"
//#import "FISHFriendsDynamicView.h"

@interface FISHFriendController ()<UIScrollViewDelegate>

/** <#statements#>  */
//@property (nonatomic, strong) UIScrollView   * scrollView;
/** cp  */
@property (nonatomic, strong) FISHCPFriendsView   * cpView;
/** 动态  */
//@property (nonatomic, strong) FISHFriendsDynamicView   * dynamicView;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

@end

@implementation FISHFriendController

//- (UIScrollView *)scrollView{
//    if (!_scrollView) {
//        _scrollView = [[UIScrollView alloc]init];
//        _scrollView.contentSize = SIZE(KSCREEN_W*2, KSCREEN_H - kTabBarHeight);
//        _scrollView.pagingEnabled = YES;
//        _scrollView.backgroundColor = UIColor.whiteColor;
//        _scrollView.delegate = self;
//        _scrollView.showsHorizontalScrollIndicator = NO;
//        _scrollView.bounces = NO;
//        _scrollView.scrollEnabled = NO;
//        [self.view addSubview:_scrollView];
//    }
//    return _scrollView;
//}
//
- (FISHCPFriendsView *)cpView{
    if (!_cpView) {
        _cpView = [[FISHCPFriendsView alloc]init];
        [self.view addSubview:_cpView];
    }
    return _cpView;
}

//- (FISHFriendsDynamicView *)dynamicView{
//    if (!_dynamicView) {
//        _dynamicView = [[FISHFriendsDynamicView alloc]init];
//        [self.view addSubview:_dynamicView];
//    }
//    return _dynamicView;
//}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
//    AdjustsScrollViewInsetNever(self, self.scrollView);

//    [self.scrollView mas_makeConstraints:^(MASConstraintMaker *make) {
//        make.left.top.right.mas_equalTo(0);
//        make.bottom.mas_equalTo(0);
//    }];
    
    self.cpView.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H);
//    self.dynamicView.frame = FRAME(0, kStatusBarHeight, KSCREEN_W, KSCREEN_H-kTabBarHeight-kStatusBarHeight);

//    for (int i=0; i<2; i++) {
        UIButton *button = [UIButton buttonWithImage:@"EMO_nav_back_white"];
//        button.tag = i+1000;
        [button addTarget:self action:@selector(buttonAction:) forControlEvents:UIControlEventTouchUpInside];
        [self.view addSubview:button];
//
        [button mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(0);
            make.top.mas_equalTo(kStatusBarHeight);
            make.size.mas_equalTo(SIZE(60, 44));
        }];
//    }
    
    [self EMOAddNotifiCationEvent];
    
}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    if (event == EMOActionEventCPAction) {
        UIButton *button1 = [self.view viewWithTag:1000];
        UIButton *button2 = [self.view viewWithTag:1001];
        
        [button1 setImage:IMAGE(@"EMO_friend_4") forState:0];
        [button2 setImage:IMAGE(@"EMO_friend_1") forState:0];
//        [self.scrollView setContentOffset:POINT(0, 0) animated:YES];
//        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
        self.selectIndex = 0;
    }
}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
        
//    [self.dynamicView refreshDataAction];
            
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
        
//    if (self.selectIndex == 0) {
//        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
//    }else{
//        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
//    }
    
}

- (void)buttonAction:(UIButton *)sender{
//
//    UIButton *button1 = [self.view viewWithTag:1000];
//    UIButton *button2 = [self.view viewWithTag:1001];
//    if (sender.tag == 1000) {
//        [button1 setImage:IMAGE(@"fish_friend_4") forState:0];
//        [button2 setImage:IMAGE(@"fish_friend_1") forState:0];
//
//        [self.scrollView setContentOffset:POINT(0, 0) animated:YES];
//
////        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
//
//        self.selectIndex = 0;
//    }else{
//        [button1 setImage:IMAGE(@"fish_friend_9") forState:0];
//        [button2 setImage:IMAGE(@"fish_friend_8") forState:0];
//
//        [self.scrollView setContentOffset:POINT(KSCREEN_W, 0) animated:YES];
//
////        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
//        self.selectIndex = 1;
//    }
//
    
    [self.navigationController popViewControllerAnimated:YES];
}

//- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
//    
//    CGFloat offsetX = scrollView.contentOffset.x;
//    UIButton *button1 = [self.view viewWithTag:1000];
//    UIButton *button2 = [self.view viewWithTag:1001];
//    
//    if (offsetX == 0) {
//        [button1 setImage:IMAGE(@"fish_friend_4") forState:0];
//        [button2 setImage:IMAGE(@"fish_friend_1") forState:0];
//        
//        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleLightContent;
//        self.selectIndex = 0;
//    }else{
//        [button1 setImage:IMAGE(@"fish_friend_9") forState:0];
//        [button2 setImage:IMAGE(@"fish_friend_8") forState:0];
//        
//        //[UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
//        self.selectIndex = 1;
//    }
//
//}

@end
