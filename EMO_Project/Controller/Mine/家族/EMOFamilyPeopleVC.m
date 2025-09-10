//
//  EMOFamilyPeopleVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOFamilyPeopleVC.h"
#import "EMOFamilyPeopleCell.h"

@interface EMOFamilyPeopleVC ()<UITableViewDelegate,UITableViewDataSource,UITextFieldDelegate>

@property (weak, nonatomic) IBOutlet UITextField *textField;
@property (weak, nonatomic) IBOutlet UIView *backView;
@property (weak, nonatomic) IBOutlet UILabel *peopleLab;
/// <#statements#>
@property (nonatomic, copy) NSString   * keywords;

@end

@implementation EMOFamilyPeopleVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"公会成员";
    self.view.backgroundColor = FCOLOR(@"#F6F7F9");
    
    _textField.attributedPlaceholder = [NSString attributed:@"搜索昵称、ID" color:FCOLOR(@"#9F9F9F") font:PFSCMedium(13)];
    
    [self.backView addSubview:self.tbView];
    self.tbView.dataSource = self;
    self.tbView.delegate = self;
    self.tbView.rowHeight = 94;
    [self.tbView registerCellNib:@"EMOFamilyPeopleCell"];
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.bottom.right.mas_equalTo(0);
        make.top.mas_equalTo(self.peopleLab.mas_bottom).offset(20);
    }];
    
    self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(headerRefreshAction)];
    self.tbView.mj_footer = [EMORefreshFooter footerWithRefreshingTarget:self refreshingAction:@selector(footerRefreshAction)];
    
    [self.textField addTarget:self action:@selector(textFieldDidChangeValue:) forControlEvents:UIControlEventEditingChanged];
    self.textField.delegate = self;
    
    self.keywords = @"";
    [self headerRefreshAction];
}

- (void)textFieldDidChangeValue:(UITextField *)textField
{
    
    NSString *toBeString = textField.text;
    NSString *lang = [textField textInputMode].primaryLanguage; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { // 简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        // 没有高亮选择的字，则对已输入的文字进行字数统计和限制
        int chNum =0;
        for (int i=0; i<toBeString.length; ++i)
        {
            NSRange range = NSMakeRange(i, 1);
            NSString *subString = [toBeString substringWithRange:range];
            const char *cString = [subString UTF8String];
            if (cString == nil) {
                chNum ++;
            } else if (strlen(cString) == 3) {
                chNum ++;
            }
        }
        if (position) {
            return;
        }
    }

    self.keywords = textField.text.length>0? textField.text:@"";
    
    [self headerRefreshAction];
    
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField{
    
    self.keywords = textField.text.length>0? textField.text:@"";
    
    [self headerRefreshAction];
    
    return YES;
}

- (void)headerRefreshAction{
    self.page = 1;
    
    [self getFamilyRequestList];
}

- (void)footerRefreshAction{
    self.page ++;
    
    [self getFamilyRequestList];
}

- (void)getFamilyRequestList{
    
    NSDictionary *param = @{@"guild_id":@(_guild_id),@"page":@(self.page),@"keywords":self.keywords};
    WS(weakSelf);
    [EMONetWork emo_get:api_guild_user param:param succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSArray *datas = [EMOFamilyUserModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            NSInteger number = [response.data[@"pageinfo"][@"total"] integerValue];
            weakSelf.peopleLab.text = FORMAT(@"家族成员（%zd）",number);
            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            [weakSelf.tbView.mj_footer endRefreshing];
            
            if (datas.count == 0) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];
            
        }else{
            
            [weakSelf.tbView.mj_header endRefreshing];
            [weakSelf.tbView.mj_footer endRefreshing];

        }
        
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];

    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOFamilyPeopleCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOFamilyPeopleCell" forIndexPath:indexPath];
    
    cell.user_id = self.user_id;
    cell.guild_id = self.guild_id;
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    @weakify(self)
    cell.remoGuildUserSuccessBlock = ^{
        @strongify(self)
        
        [self headerRefreshAction];
    };
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOFamilyUserModel *model = self.dataArr[indexPath.row];
    
    EMOUserDetailController *vc = EMOUserDetailController.new;
    vc.user_id = model.familyUserId;
    [self.navigationController pushViewController:vc animated:YES];
    
}

@end
