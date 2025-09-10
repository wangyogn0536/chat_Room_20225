//
//  EMOAuthenticationVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOAuthenticationVC.h"
#import "EMOAuthenticationCell.h"

@interface EMOAuthenticationVC ()<UITableViewDelegate,UITableViewDataSource>

@end

@implementation EMOAuthenticationVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"实名认证";

    self.tbView.rowHeight = 756;
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
    [self.tbView registerCellNib:@"EMOAuthenticationCell"];

}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOAuthenticationCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOAuthenticationCell" forIndexPath:indexPath];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}


@end
