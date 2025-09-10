//
//  EMOJieDanSwitchViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOJieDanSwitchViewController.h"

#import "EMODaShenListSingleView.h"

#import "EMOSkillModel.h"

@interface EMOJieDanSwitchViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic ,strong)EMODaShenListSingleView * allView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@end

@implementation EMOJieDanSwitchViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
    
    [self requestJieDanNotiList];
}

-(void)initUI
{
    self.page=1;
    self.title=@"接单开关";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 0, kSafeBottomSpace, 0));
    
    [self.scrollView addSubview:self.allView];

    self.allView.sd_layout
    .topSpaceToView(self.scrollView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(54);

}

-(void)requestJieDanNotiList
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_verify_order_taking_list param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            if (weakSelf.page==1)
            {
                [weakSelf.listArray removeAllObjects];
            }

            NSMutableArray *datas = [EMOSkillModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            if (datas.count == 0) {
                [weakSelf.scrollView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.listArray addObjectsFromArray:datas];

            weakSelf.allView.isOpen=[weakSelf getALLSwitchStatus];
            [weakSelf creatSubListView];
        }
        [weakSelf.scrollView.mj_header endRefreshing];
        [weakSelf.scrollView.mj_footer endRefreshing];
        [[EMOHUDManager shareInstance] hide];

    }];
}
-(BOOL)getALLSwitchStatus
{
    BOOL isOpen=YES;
    for (EMOSkillModel * model in self.listArray)
    {
        if (model.select==0)
        {
            isOpen=NO;
        }
    }
    return isOpen;
}

-(void)changeNotiSwitch:(BOOL)isOpen dataid:(NSString *)dataStr
{
    NSDictionary * dict =@{@"type":@"1",
                           @"data_id":dataStr,
                           @"data_status":@(isOpen)
    };
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_post:api_verify_set_config_status param:dict succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc)
        {
            HUD(@"更新成功");
            [weakSelf requestJieDanNotiList];
        }

        [[EMOHUDManager shareInstance] hide];

    }];
}
-(void)changeSingleNoti:(NSInteger)viewTag Switch:(BOOL)isOpen
{
    EMOSkillModel * model =self.listArray[viewTag-100];
    
    [self changeNotiSwitch:isOpen dataid:model.skill_id];
}
-(void)changeAllSwitch:(BOOL)isOpen
{
    NSMutableArray * array =[NSMutableArray array];
    for (EMOSkillModel * model in self.listArray)
    {
        [array addObject:model.skill_id];
    }
    
    if (array.count>0)
    {
        NSString * dataListStr= [array componentsJoinedByString:@","];
        [self changeNotiSwitch:isOpen dataid:dataListStr];
    }
}


-(void)creatSubListView
{
    for (UIView * view in self.scrollView.subviews)
    {
        if (view.tag!=1000)
        {
            [view removeFromSuperview];
        }
    }
    WS(weakSelf);
    EMODaShenListSingleView *tempView;
    for (int a=0; a<self.listArray.count; a++)
    {
        EMOSkillModel * model =self.listArray[a];
        EMODaShenListSingleView * singleView =[[EMODaShenListSingleView alloc] initWithIsSwitch:YES];
        singleView.titleStr=model.title;
        singleView.isOpen=model.select;

        if ([model.title isEqualToString:@"新人引导"])
        {
            singleView.contentStr=@"开启状态下也不会展示";
        }else
        {
            singleView.contentStr=@"关闭状态下不展示";
        }
        singleView.tag=100+a;
        
        singleView.switchTagBlock = ^(NSInteger viewTag, BOOL isOpen) {
            [weakSelf changeSingleNoti:viewTag Switch:isOpen];
        };
        
        [self.scrollView addSubview:singleView];
        
        if (tempView)
        {
            singleView.sd_layout
            .topSpaceToView(tempView, 10)
            .leftSpaceToView(self.scrollView, 0)
            .rightSpaceToView(self.scrollView, 0)
            .heightIs(54);
        }else
        {
            singleView.sd_layout
            .topSpaceToView(self.allView, 10)
            .leftSpaceToView(self.scrollView, 0)
            .rightSpaceToView(self.scrollView, 0)
            .heightIs(54);
        }
        tempView=singleView;
        
        [self.scrollView setupAutoContentSizeWithBottomView:tempView bottomMargin:10];

    }
}
- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        _scrollView.backgroundColor=WhiteColor;
        
        WS(weakSelf);
        _scrollView.mj_header=[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf requestJieDanNotiList];
        }];
        _scrollView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page+=1;
            [weakSelf requestJieDanNotiList];
        }];
    }
    return _scrollView;
}
- (EMODaShenListSingleView *)allView
{
    if (!_allView){
        _allView=[[EMODaShenListSingleView alloc] initWithIsSwitch:YES];
        _allView.titleStr=@"一键全开";
        _allView.contentStr=@"开启后接收接单中心内所有技能的订单通知";
        _allView.tag=1000;
        WS(weakSelf);
        _allView.switchBlock = ^(BOOL isOpen) {
            [weakSelf changeAllSwitch:isOpen];
        };
    }
    return _allView;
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
