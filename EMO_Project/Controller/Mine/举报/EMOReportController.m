//
//  EMOReportController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOReportController.h"
#import "EMOReporTableCell.h"
#import "EMOReporTableCell.h"

@interface EMOReportController ()<UITableViewDelegate,UITableViewDataSource>

@end

@implementation EMOReportController

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = _titleStr;
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    self.tbView.rowHeight = 570;
    
    [self.tbView registerCellNib:@"EMOReporTableCell"];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");
    
    
}



- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOReporTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOReporTableCell" forIndexPath:indexPath];
    
    cell.room_id = _room_id;
    cell.user_id = _user_id;
    cell.titleStr = _titleStr;
    cell.userModel = _userModel;
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}


@end
