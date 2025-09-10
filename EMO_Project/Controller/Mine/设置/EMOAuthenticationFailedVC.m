//
//  EMOAuthenticationFailedVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOAuthenticationFailedVC.h"

@interface EMOAuthenticationFailedVC ()
@property (weak, nonatomic) IBOutlet UILabel *detailLab;

@end

@implementation EMOAuthenticationFailedVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"实名认证";

    self.detailLab.text = _titleStr;
    
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    UIViewController *vc = [NSClassFromString(@"EMOAuthenticationVC") new];
    [self.navigationController pushViewController:vc animated:YES];
    
}

@end
