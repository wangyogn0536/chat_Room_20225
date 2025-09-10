//
//  EMOBaseController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/20.
//

#import "EMOBaseController.h"

@interface EMOBaseController ()<UIGestureRecognizerDelegate>

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * emptyImgView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * emptyLab;
/** <#statements#>  */
@property (nonatomic, strong) UIView   * emptyView;

@end

@implementation EMOBaseController



- (void)viewDidLoad {
    [super viewDidLoad];

    self.view.backgroundColor = UIColor.whiteColor;
    self.fd_prefersNavigationBarHidden = YES;
    [UIApplication sharedApplication].statusBarStyle = UIStatusBarStyleDefault;
    
    [self.navigationController.navigationBar setTitleTextAttributes:@{NSForegroundColorAttributeName : FCOLOR(@"#141414"), NSFontAttributeName : PFSCBold(18)
    }];
    [self.navigationController.navigationBar setBarTintColor:[UIColor whiteColor]];
    [self.navigationController.navigationBar setTintColor:[UIColor whiteColor]];
    self.navigationController.navigationBar.shadowImage = [UIImage new];
    self.navigationController.navigationBar.translucent = NO;
    
    if (@available(iOS 13.0, *)) {
        
        UINavigationBarAppearance *appearance = [UINavigationBarAppearance new];
        [appearance configureWithOpaqueBackground];
        appearance.backgroundColor = UIColor.whiteColor;
        appearance.shadowImage = [UIImage new];
        appearance.shadowColor = [UIColor clearColor];
        [appearance setTitleTextAttributes:@{NSFontAttributeName:PFSCBold(18) , NSForegroundColorAttributeName:FCOLOR(@"#141414")}];

        self.navigationController.navigationBar.standardAppearance = appearance;
        self.navigationController.navigationBar.scrollEdgeAppearance = appearance;
        
    } else {
        // Fallback on earlier versions
    }

    [self setupNavView];
    
    self.page = 1;
}

- (void)viewDidAppear:(BOOL)animated{
    [super viewDidAppear:animated];
    
}

- (void)setupNavView
{
    UIButton* backBtn= [UIButton buttonWithType:UIButtonTypeCustom];
    backBtn.frame = CGRectMake(0, 0, 44, 44);
    backBtn.contentEdgeInsets = UIEdgeInsetsMake(0, -20, 0, 0);
    [backBtn setImage:[UIImage imageNamed:@"EMO_nav_back"] forState:UIControlStateNormal];
    [backBtn addTarget:self action:@selector(backBtnClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.leftBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:backBtn];
}

- (void)backBtnClick{
    [self.navigationController popViewControllerAnimated:YES];
}

- (void)pushViewController:(UIViewController *)vc{
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)pushWithName:(NSString *)name{
    [self pushWithName:name params:[NSDictionary dictionary]];
}

- (void)pushWithName:(NSString *)name params:(NSDictionary *)params{
    @try {
        UIViewController * vc = [NSClassFromString(name) new];
        if (params) {
            for (NSString * key in params.allKeys) {
                [vc setValue:[params objectForKey:key] forKeyPath:key];
            }
        }
        [self.navigationController pushViewController:vc animated:YES];
    }  @catch (NSException *exception) {
        NSLog(@"pushWithName提示错误信息:%@",exception);
    }
}
/// 导航栏底部增加阴影
-(void)hbdbarShadowHidden{
    
      //1.设置阴影颜色
     self.navigationController.navigationBar.layer.shadowColor = [UIColor colorWithRed:0/255.0 green:0/255.0 blue:0/255.0 alpha:0.05].CGColor;
       //2.设置阴影偏移范围
    self.navigationController.navigationBar.layer.shadowOffset = CGSizeMake(0, 4.5);
       //3.设置阴影颜色的透明度
    self.navigationController.navigationBar.layer.shadowOpacity = 0.6;
    
}

- (NSMutableArray *)dataArr{
    if (!_dataArr) {
        _dataArr = @[].mutableCopy;
    }
    return _dataArr;
}

- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]initWithFrame:CGRectZero style:self.tbStyle];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = UITableViewAutomaticDimension;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor whiteColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        if (@available(iOS 15.0, *)) {
            tbView.sectionHeaderTopPadding = 0;
        }
        [self.view addSubview:tbView];
        AdjustsScrollViewInsetNever(self, tbView);
        _tbView = tbView;
    }
    return _tbView;
}

- (UIView *)emptyView{
    if (!_emptyView) {
        _emptyView = [[UIView alloc]init];
        [self.view addSubview:_emptyView];
        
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

- (void)setTopHeght:(CGFloat)topHeght{
    
    [self.emptyView mas_updateConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(topHeght);
    }];
    
}

- (void)showEmpty:(NSString *)title{
    
    self.emptyView.hidden = NO;
    self.emptyLab.text = title;
    
    if (_tbView) {
        self.tbView.hidden = YES;
    }
    
}

- (void)hiddenEmpty{
    
    self.emptyView.hidden = YES;
    
    if (_tbView) {
        self.tbView.hidden = NO;
    }
    
}

- (void)dealloc
{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
    [self EMORemoveNotificationEvent];
    NSLog(@"页面释放了------------------- %@",NSStringFromClass([self class]));
    
}

@end
