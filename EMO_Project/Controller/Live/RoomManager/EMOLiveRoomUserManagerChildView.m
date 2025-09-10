//
//  EMOLiveRoomUserManagerChildView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOLiveRoomUserManagerChildView.h"

#import "EMOLiveRoomUserManagerCell.h"

@interface EMOLiveRoomUserManagerChildView ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,UITextFieldDelegate>
@property(nonatomic ,strong)UITableView * tableView;

@property(nonatomic ,strong)NSMutableArray * listArray;

@property (nonatomic, strong) UITextField *seachTextField;

@property (nonatomic,assign) EMOILiveRoomUserType type;

@end
@implementation EMOLiveRoomUserManagerChildView

- (UIView *)listView {
    return self;
}

-(instancetype)initWithType:(EMOILiveRoomUserType)viewType
{
    if (self=[super init])
    {
        self.type =viewType;
        self.backgroundColor=KClearColor;
        self.page=1;
        [self addSubview:self.tableView];
        self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace, 0));

        if (@available(iOS 11.0, *)) {
            self.tableView.contentInsetAdjustmentBehavior = UIScrollViewContentInsetAdjustmentNever;
        }
        [self EMOAddNotifiCationEvent];

        [self requestUserListData:@""];
        
        if (viewType==EMOILiveRoomUser) {
            [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];
        }
    }
    return self;

}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventRoomManagerUserUpdate)
    {
        self.page=1;
        if (self.type == EMOILiveRoomUser) {
            [self requestUserListData:self.seachTextField.text];
        }else
        {
            [self requestUserListData:@""];
        }
    }
}

//EMO_NOTIFICATION_OBJ(EMOLiveRoomUserManagerChildView.class, EMOActionEventRoomManagerUserUpdate, @{});

-(void)requestUserListData:(NSString *)sarchStr
{
    NSMutableDictionary *dict = @{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr)}.mutableCopy;
    [dict setValue:@(self.page) forKey:@"page"];

    NSString *apiStr;
    
    if (self.type == EMOILiveRoomUser) {
        [dict setValue:KIFISNULL(sarchStr) forKey:@"keywords"];

        apiStr = api_room_user_list;
        
    }else if (self.type == EMOILiveRoomEndUser)
    {
        apiStr = api_room_kickout_log;

    }else{
        apiStr = api_room_manager_list;
    }
    WS(weakSelf);
    [EMONetWork emo_get:apiStr param:dict succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc&&!CheckDictNull(response.data)) {
            NSArray *datas;
            
            if (weakSelf.type == EMOILiveRoomEndUser)
            {
                datas = [EMOBannedModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            }else
            {
                datas = [EMOUserInfo mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            }

            if (weakSelf.page == 1) {
                [weakSelf.listArray removeAllObjects];
            }
            
            if (datas.count == 0) {
                [weakSelf.tableView.mj_footer endRefreshingWithNoMoreData];
            }
            [weakSelf.listArray addObjectsFromArray:datas];
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];

        [weakSelf.tableView reloadData];
        
    }];
    
}


#pragma mark  TextFieldDelegate

- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
//写你要实现的：页面跳转的相关代码
        
    return YES;
}
-(BOOL)textFieldShouldReturn:(UITextField *)textField
{
    [self.seachTextField resignFirstResponder];
    self.page=1;
    [self requestUserListData:textField.text];
    return YES;
}

-(void)textEditChanged:(NSNotification *)notification{
    
    UITextField *textField = (UITextField *)notification.object;
    NSString *toBeString = textField.text;
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage]; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { //简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        //没有高亮选择的字，则对已输入的文字进行字数统计和限制
        if (!position) {
            if(toBeString.length > 20) {
                textField.text = [toBeString substringToIndex:20];
                HUD(@"不能超过20个字符");
            }
        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 20) {
            textField.text= [toBeString substringToIndex:20];
            HUD(@"不能超过20个字符");
        }
    }
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];
}


#pragma mark  TableVeiwDatasource
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section{
    return self.listArray.count;
}

-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 57;
}
-(CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section
{
    if (self.type==EMOILiveRoomUser) {
        return 50;
    }
    return CGFLOAT_MIN;
}
-(UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section
{
    UIView *headView =[UIView new];
    headView.backgroundColor=KClearColor;
    
    if (self.type==EMOILiveRoomUser) {
        UIView *bgView =[UIView new];
        bgView.backgroundColor=FCOLOR(@"#E1E1E1");

        [headView addSubview:bgView];
        [bgView addSubview:self.seachTextField];

        bgView.sd_layout
        .leftSpaceToView(headView, 16)
        .rightSpaceToView(headView, 110)
        .topSpaceToView(headView, 0)
        .heightIs(32);
        self.seachTextField.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        bgView.circle=YES;

        UIButton *searchBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        searchBtn.titleLabel.font=PFSCRegular(12);
        [searchBtn setTitleColor:FCOLOR(@"#ffffff") forState:UIControlStateNormal];
        [searchBtn setTitle:@"确定" forState:UIControlStateNormal];
        
        WS(weakSelf);
        [searchBtn addTouchHandler:^(UIButton *button) {
                [weakSelf.seachTextField resignFirstResponder];
            if (KStringIsNull(weakSelf.seachTextField.text))
            {
                [weakSelf requestUserListData:weakSelf.seachTextField.text];
            }else
            {
                [weakSelf requestUserListData:@""];
            }

        }];
        [headView addSubview:searchBtn];
        searchBtn.sd_layout
        .rightSpaceToView(headView, 16)
        .centerYEqualToView(bgView)
        .widthIs(50)
        .heightIs(32);

    }

    return headView;

}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOLiveRoomUserManagerCell * cell =[tableView dequeueReusableCellWithIdentifier:EMOLiveRoomUserManagerCellID forIndexPath:indexPath];
    cell.sd_indexPath=indexPath;
    cell.type=self.type;
    cell.dataModel=self.listArray[indexPath.row];
    [cell useCellFrameCacheWithIndexPath:indexPath tableView:tableView];
    return cell;
}
-(void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    if (self.type!=EMOILiveRoomEndUser)
    {
        if (self.type==EMOILiveRoomManagerUser)
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomManagerClickManager, @{@"userModel":self.listArray[indexPath.row]});
        }else
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomManagerClickUser, @{@"userModel":self.listArray[indexPath.row]});
        }
    }else
    {
        if (self.model.manager!=0)
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomManagerClickFJUser, @{@"userModel":self.listArray[indexPath.row]});
        }
    }
}
#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return KClearColor;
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
        NSForegroundColorAttributeName:[UIColor whiteColor],
        NSParagraphStyleAttributeName:paragraph
    };
    
    return [[NSAttributedString alloc] initWithString:text attributes:attributes];
}

#pragma mark - lazy
-(UITableView *)tableView
{
    if (!_tableView)
    {
        _tableView= [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStyleGrouped];
        _tableView.delegate=self;
        _tableView.dataSource=self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.showsVerticalScrollIndicator = NO;
        _tableView.backgroundColor = [UIColor whiteColor];
        _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tableView.estimatedRowHeight = 0;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];
        _tableView.pagingEnabled=NO;
        _tableView.tableFooterView = [[UIView alloc] initWithFrame:CGRectMake(10, 0, KSCREEN_W, 0.1)];
        _tableView.backgroundColor=KClearColor;
        _tableView.bounces = YES;
        [_tableView registerClass:[EMOLiveRoomUserManagerCell class] forCellReuseIdentifier:EMOLiveRoomUserManagerCellID];
        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            if (weakSelf.type == EMOILiveRoomUser) {
                [weakSelf requestUserListData:weakSelf.seachTextField.text];
            }else
            {
                [weakSelf requestUserListData:@""];
            }
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            if (weakSelf.type == EMOILiveRoomUser) {
                [weakSelf requestUserListData:weakSelf.seachTextField.text];
            }else
            {
                [weakSelf requestUserListData:@""];
            }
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

- (UITextField *)seachTextField
{
    if (!_seachTextField)
    {
        _seachTextField=[[UITextField alloc]init];
        _seachTextField.delegate = self;
        NSMutableAttributedString *attrString = [[NSMutableAttributedString alloc] initWithString:@"搜索用户昵称/ID" attributes:
             @{NSForegroundColorAttributeName:FCOLOR(@"#999999"),
               NSFontAttributeName:PFSCRegular(14)}
             ];
        _seachTextField.attributedPlaceholder = attrString;
        _seachTextField.clearButtonMode = UITextFieldViewModeWhileEditing;
        _seachTextField.textAlignment = NSTextAlignmentLeft;
        _seachTextField.textColor =KBlackColorDarkBit;
        _seachTextField.font=PFSCRegular(15);
        _seachTextField.backgroundColor=WhiteColor;
        _seachTextField.leftViewMode = UITextFieldViewModeAlways;
         _seachTextField.enablesReturnKeyAutomatically = YES;
        _seachTextField.returnKeyType = UIReturnKeySearch;
        UIImageView *seach = [[UIImageView alloc]initWithImage:IMAGE(@"home_search")];
        UIView *lv = [[UIView alloc]initWithFrame:CGRectMake(0,0,40,20)];
        seach.center = lv.center;
        [lv addSubview:seach];
        _seachTextField.leftView = lv;

    }
    return _seachTextField;
}
-(void)dealloc
{
    [NOTIFICATIONCENTER removeObserver:self];
}

@end
