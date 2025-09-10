//
//  EMOMemberCenterVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMOMemberCenterVC.h"
#import "EMOMemberValueCell.h"
#import "EMOMemberHeaderCell.h"

@interface EMOMemberCenterVC ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) EMOUserLevelModel   * model;

@end

@implementation EMOMemberCenterVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"会员中心";
    self.view.backgroundColor = FCOLOR(@"#FAFAFA");
    
    self.tbView.backgroundColor = FCOLOR(@"#FAFAFA");
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    
    
    UIView *view = UIView.new;
    view.backgroundColor = FCOLOR(@"#FAFAFA");
    view.frame = FRAME(0, 0, KSCREEN_W, 70);
    UILabel *titleLab = [UILabel labelWithText:@"更多等级特权未开放，敬请期待" font:PFSCMedium(11) textColor:@"#C3C3C3" textAlignment:NSTextAlignmentCenter];
    titleLab.backgroundColor = UIColor.whiteColor;
    [view addSubview:titleLab];
      
    [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(0);
        make.left.mas_equalTo(13);
        make.right.mas_equalTo(-13);
        make.height.mas_equalTo(50);
    }];
    self.tbView.tableFooterView = view;
    
    [self.tbView registerCellNib:@"EMOMemberHeaderCell"];
    [self.tbView registerCellNib:@"EMOMemberValueCell"];
        
    [self getLevelListRequest];
}

- (void)getLevelListRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_level_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            
            weakSelf.dataArr = [EMOUserLevelModel mj_objectArrayWithKeyValuesArray:response.data[@"level_list"]];
            EMOUserLevelModel *userModel = [EMOUserLevelModel mj_objectWithKeyValues:response.data[@"user_level"]];
            weakSelf.model=userModel;
            
            [weakSelf.tbView reloadData];
        }
    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    if (indexPath.row == 0) {
    
        EMOMemberHeaderCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMemberHeaderCell" forIndexPath:indexPath];
        
        [cell cellDataObj:self.model];

        return cell;
    }
    
    
    EMOMemberValueCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMemberValueCell" forIndexPath:indexPath];
    
    [cell cellDataObj:self.dataArr[indexPath.row-1]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count + 1;
}


@end
