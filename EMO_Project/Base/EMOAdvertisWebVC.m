//
//  EMOAdvertisWebVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/16.
//

#import "EMOAdvertisWebVC.h"
#import <WebKit/WebKit.h>

@interface EMOAdvertisWebVC ()<WKNavigationDelegate>

@property(nonatomic,strong)WKWebView *wkWebView;
@property (nonatomic,strong) WKWebViewConfiguration * theConfiguration;
@property (nonatomic, strong) UIProgressView *progressView;

@end

@implementation EMOAdvertisWebVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = self.urlTitle;
    
    [self initWebView];
    
    [self loadUrl];
    
    if(@available(iOS 11.0, *)) {
        
        self.wkWebView.scrollView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        
    }  else if([self isKindOfClass:[UIViewController class]]) {
        
        self.automaticallyAdjustsScrollViewInsets = false;
    }


}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    
    self.fd_interactivePopDisabled = YES;
    
}

- (void)initWebView{
    
    [self.view addSubview:self.wkWebView];
    [self.view addSubview:self.progressView];
    
    [self.wkWebView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
}


- (void)loadUrl{
    
    NSString *token = USER.info.token ?:@"";

    NSString *webUrlStr = FORMAT(@"%@%@?token=%@",HTTP_WEB,self.urlStr,token);
    
    if ([self.urlStr containsString:@"http"]) {
        webUrlStr = self.urlStr;
    }
    
    NSMutableURLRequest *request = [NSMutableURLRequest requestWithURL:URL(webUrlStr)];
    
    [self.wkWebView loadRequest:request];

}

- (void)backBtnClick{
    
    [AppDelegate switchRootViewController:@"EMOTabbarController"];
    
}


- (void)viewWillDisappear:(BOOL)animated {
    [super viewWillDisappear:animated];
}


- (void)webView:(WKWebView *)webView didFinishNavigation:(WKNavigation *)navigation
{
    [webView evaluateJavaScript: @"var audio = document.getElementById('audio'); audio.play();" completionHandler:^(id _Nullable data, NSError * _Nullable error) {
        
    }];
}


- (void)dealloc
{
    if (_wkWebView) {
        // 取消监听
        [_wkWebView removeObserver:self forKeyPath:@"estimatedProgress"];
        _wkWebView.navigationDelegate = nil;
        _wkWebView.UIDelegate = nil;
        [_wkWebView stopLoading];
    }
}
#pragma mark - LazyLoad
- (WKWebView *)wkWebView{
    
    if (!_wkWebView) {
        WKUserContentController *userContentController = [[WKUserContentController alloc] init];
        // WKWebView的配置
        WKWebViewConfiguration *configuration = [[WKWebViewConfiguration alloc] init];
        configuration.userContentController   = userContentController;
        _wkWebView = [[WKWebView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, KSCREEN_H) configuration:configuration];
        _wkWebView.navigationDelegate = self;
        [_wkWebView addObserver:self forKeyPath:@"estimatedProgress" options:NSKeyValueObservingOptionNew context:nil];
    }
    return _wkWebView;
}

#pragma mark - getter and setter
- (UIProgressView *)progressView
{
    if (_progressView == nil) {
        _progressView = [[UIProgressView alloc] initWithFrame:CGRectMake(0, 0, KSCREEN_W, 0.8)];
        _progressView.tintColor = FCOLOR(@"#FDD330");
        _progressView.trackTintColor = [UIColor whiteColor];
    }
    return _progressView;
}

#pragma mark - event response
// 计算wkWebView进度条
- (void)observeValueForKeyPath:(NSString *)keyPath ofObject:(id)object change:(NSDictionary *)change context:(void *)context
{
    if (object == self.wkWebView && [keyPath isEqualToString:@"estimatedProgress"]) {
        CGFloat newprogress = [[change objectForKey:NSKeyValueChangeNewKey] doubleValue];
        self.progressView.alpha = 1.0f;
        [self.progressView setProgress:newprogress animated:YES];
        if (newprogress >= 1.0f) {
            [UIView animateWithDuration:0.3f delay:0.3f options:UIViewAnimationOptionCurveEaseOut animations:^{
                self.progressView.alpha = 0.0f;
            }completion:^(BOOL finished) {
                [self.progressView setProgress:0 animated:NO];
            }];
        }
        
    } else {
        [super observeValueForKeyPath:keyPath ofObject:object change:change context:context];
    }
}
@end
