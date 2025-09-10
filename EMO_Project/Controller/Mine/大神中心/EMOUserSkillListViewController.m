//
//  EMOUserSkillListViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOUserSkillListViewController.h"

#import "EMOUserSkillListCell.h"

#import "EMOSKillSettingChoosePopView.h"

#import "EMOSkillModel.h"

@interface EMOUserSkillListViewController ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;


@end

@implementation EMOUserSkillListViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [self requestSkillList];

}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"官方技能";

    self.fd_prefersNavigationBarHidden=NO;

    self.page=1;
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");
    [self.view addSubview:self.tableView];
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

    if (@available(iOS 11.0, *)) {
        self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
    }
}

-(void)requestSkillList
{
    [[EMOHUDManager shareInstance] show];

    WS(weakSelf);
    [EMONetWork emo_get:api_verify_my_skill_list param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }

            NSMutableArray *datas = [EMOSkillModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];

            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];
        [weakSelf.tableView reloadData];
        [[EMOHUDManager shareInstance] hide];

    }];
}


#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView
{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section
{
    return self.listArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return  113;
    
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOUserSkillListCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOUserSkillListCellID forIndexPath:indexPath];

    cell.sd_indexPath=indexPath;
    cell.dataModel=self.listArray[indexPath.row];
    WS(weakSelf);
    cell.actionBlock = ^(NSIndexPath * _Nonnull path) {
        EMOSKillSettingChoosePopView *chooseView = [[EMOSKillSettingChoosePopView alloc]initWithFrame:RootVC.view.bounds];
        
        chooseView.model=weakSelf.listArray[path.row];
        chooseView.actionBlock = ^(EMOBaseModel *model, NSString *titleStr) {
            [weakSelf jumpWithTitle:titleStr model:model];
        };
        [RootVC.view addSubview:chooseView];
        [chooseView startAnimation];
    };
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)jumpWithTitle:(NSString *)titleStr model:(EMOBaseModel *)model
{
    EMOSkillModel * skillModel =(EMOSkillModel *)model;
    
    if ([titleStr isEqualToString:@"价格设置"])
    {
        WS(weakSelf);
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"需先关闭接单开关才可修改，是否关闭？（修改完毕后别忘了再开启接单开关）" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{ } sureBlock:^{
            [weakSelf changeNotiSwitch:NO dataid:KIFISNULL(skillModel.skill_id) type:skillModel.is_type];
            [weakSelf pushWithName:@"EMOSkillPriceSettingViewController" params:@{@"skillId":KIFISNULL(skillModel.skillId),@"skill_Id":KIFISNULL(skillModel.skill_id),@"skillIconStr":KIFISNULL(skillModel.skill_url)}];
        }];
    }else if ([titleStr isEqualToString:@"编辑资料"])
    {
        [self pushWithName:@"EMOYuJianSkillViewController" params:@{@"model":skillModel,@"titleStr":KIFISNULL(skillModel.name),@"isUpdate":@(1)}];
    }else if ([titleStr isEqualToString:@"接单设置"])
    {
        [self pushWithName:@"EMOJieDanSwitchViewController"];
    }else if ([titleStr isEqualToString:@"抢单设置"])
    {
        [self pushWithName:@"EMOPaiDanSwitchViewController"];
    }
}
-(void)changeNotiSwitch:(BOOL)isOpen dataid:(NSString *)dataStr type:(NSString *)isType
{
    NSDictionary * dict =@{@"type":isType,
                           @"data_id":dataStr,
                           @"data_status":@(isOpen)
    };
    [EMONetWork emo_post:api_verify_set_config_status param:dict succ:^(EMOResponse * _Nonnull response) {
    }];
}

#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}

- (UIImage *)imageForEmptyDataSet:(UIScrollView *)scrollView
{
    return IMAGE(@"EMO_empty_img");
}
- (NSAttributedString *)descriptionForEmptyDataSet:(UIScrollView *)scrollView {
    NSString *text = @"空空如也";
    
    NSMutableParagraphStyle *paragraph = [NSMutableParagraphStyle new];
    paragraph.lineBreakMode = NSLineBreakByWordWrapping;
    paragraph.alignment = NSTextAlignmentCenter;
    
    NSDictionary *attributes = @{
        NSFontAttributeName:[UIFont systemFontOfSize:14.0f],
        NSForegroundColorAttributeName:[UIColor lightGrayColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}

#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOUserSkillListCell class] forCellReuseIdentifier:EMOUserSkillListCellID];

        WS(weakSelf);
        _tableView.mj_header =[EMORefreshHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            
            [weakSelf requestSkillList];
        }];
        _tableView.mj_footer=[EMORefreshFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf requestSkillList];
        }];

    }
    return _tableView;
}
- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray=[NSMutableArray array];
    }
    return _listArray;
}

@end
