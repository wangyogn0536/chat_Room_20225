//
//  EMOAboutOurController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/10.
//

#import "EMOAboutOurController.h"
#import "EMOAboutOurTableCell.h"

@interface EMOAboutOurController ()<UITableViewDelegate,UITableViewDataSource>

@end

@implementation EMOAboutOurController

- (void)viewDidLoad {
    [super viewDidLoad];


    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"关于我们";

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");
    self.tbView.contentInset = UIEdgeInsetsMake(10, 0, 0, 0);
    [self.tbView registerCellNib:@"EMOAboutOurTableCell"];
    
    self.dataArr = @[@"用户协议",@"隐私协议",@"微信公众号：EMO",FORMAT(@"版本号：v%@",APP_VERSION)].mutableCopy;
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOAboutOurTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOAboutOurTableCell" forIndexPath:indexPath];
    
    cell.titleLab.text = self.dataArr[indexPath.row];
    
    if (indexPath.row > 1) {
        cell.nextView.hidden = YES;
    }else{
        cell.nextView.hidden = NO;
    }
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 4;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    if (indexPath.row == 0) {
        [EMOAPPTool toWebController:@"用户协议" url:EMO_Agreement navi:YES];
    }else if (indexPath.row == 1){
        [EMOAPPTool toWebController:@"隐私协议" url:EMO_Privacy navi:YES];
    }
    
}


@end
