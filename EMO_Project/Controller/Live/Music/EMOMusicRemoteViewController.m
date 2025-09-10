//
//  EMOMusicRemoteViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/27.
//

#import "EMOMusicRemoteViewController.h"

#import "EMORoomMusicListCell.h"
#import "IQKeyboardManager.h"

#import "EMOMusicLocalViewController.h"


@interface EMOMusicRemoteViewController ()<UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,EMOBaseCellDelegate,UITextFieldDelegate>

@property (nonatomic, strong) UIView *bgView;
/** 搜索框*/
@property (nonatomic, strong) UITextField *seachTextField;
@property(nonatomic,strong)UIButton * searchBtn;

@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) UIView *tableFooterView;
@property (nonatomic, strong) NSMutableDictionary *musicsDict;

@property (nonatomic, assign, getter=isSearching) BOOL search;
@property (nonatomic, strong) NSMutableArray *musics;
@property (nonatomic, strong) NSMutableArray *tempArray;

@property (nonatomic, assign) NSInteger    page;

@property (nonatomic, strong) NSString *searchStr;

@end

@implementation EMOMusicRemoteViewController

- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    self.page=1;

    [self buildLayout];
    [self getMusicListRequest:@""];
    self.view.backgroundColor=UIColor.clearColor;

    [self EMOAddNotifiCationEvent];

}

/// action 事件
/// @param event action 类型
/// @param param action 参数
- (void)EMONotificationEvent:(NSInteger)event param:(NSDictionary *)param{
    
    if (event == EMOActionEventMusicSwitch)
    {
        _play_id = [param[@"play_id"] integerValue];
        [self.tableView reloadData];
    }else if (event ==EMOActionEventRoomCloseMusic)
    {
        self.play_id=0;
        [self.tableView reloadData];
    }
    
}


#pragma mark FETCH DATA
//获取音乐类别数据
- (void)getMusicListRequest:(NSString *)searchStr{
    NSDictionary *dict = @{@"keywords":KIFISNULL(searchStr),@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_music_list param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            if (weakSelf.page==1)
            {
                [weakSelf.musics removeAllObjects];
            }
            NSArray * tempArr = [EMOMusicModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            [weakSelf.musics addObjectsFromArray:tempArr];
        }
        [weakSelf.tableView.mj_header endRefreshing];
        [weakSelf.tableView.mj_footer endRefreshing];

        [weakSelf.tableView reloadData];
    }];
    
}
- (void)collectMusice:(EMOMusicModel *)model
{
    WS(weakSelf);
    [EMONetWork emo_post:api_modify_music param:@{@"id":@(model.musicId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
//            model.status = YES;
            model.is_collect=!model.is_collect;
            if (model.is_collect)
            {
                HUD(@"已添加收藏");
            }else
            {
                HUD(@"已取消收藏");
            }

            [weakSelf.tableView reloadData];
            EMO_NOTIFICATION_OBJ(EMOMusicLocalViewController.class, EMOActionEventMusicAddRefresh, @{});
        }
    }];
}

#pragma mark TABLEVIEW DATASOURCE
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.musics.count;
}
-(CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath
{
    return 69;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    EMORoomMusicListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomMusicListCell" forIndexPath:indexPath];

    cell.sd_indexPath = indexPath;
    cell.isCollect=self.type;
    cell.palyMusicId=self.play_id;
    cell.musicModel = self.musics[indexPath.row];
    WS(weakSelf);
    cell.actionBlock = ^(NSIndexPath * _Nonnull path) {
        EMOMusicModel *model = weakSelf.musics[indexPath.row];

        [weakSelf collectMusice:model];
    };
    return cell;
    
}
//- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
//    NSDictionary *dict = @{
//        @"musics":self.musics,
//        @"play_index":@(indexPath.row),
//    };
//    EMOMusicModel *model = self.musics[indexPath.row];
//    self.play_id = model.musicId;
//    [self.tableView reloadData];
//
//    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPlayMusic, dict);
//}


#pragma mark - CATEGORY SELECTOR DELEGATE

#pragma mark - SEARCHBAR DELEGATE
- (BOOL)textFieldShouldBeginEditing:(UITextField *)textField{
    self.search = YES;
    return YES;
}
-(BOOL)textFieldShouldReturn:(UITextField *)textField
{
    if (!KStringIsNull(textField.text))
    {
        [self.seachTextField resignFirstResponder];
        self.page=1;
        self.searchStr=textField.text;
        [self getMusicListRequest:textField.text];
    }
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
    self.searchStr=textField.text;
}



#pragma mark LAYOUT SUBVIEWS

- (void)buildLayout {
    
    [self.view addSubview:self.bgView];
    [self.bgView addSubview:self.seachTextField];

    self.bgView.sd_layout
    .leftSpaceToView(self.view, 16)
    .topSpaceToView(self.view, 0)
    .rightSpaceToView(self.view, 111)
    .heightIs(36);
    self.seachTextField.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    self.bgView.circle=YES;
    self.bgView.backgroundColor=FCOLOR(@"#E1E1E1");

    [self.view addSubview:self.searchBtn];
    self.searchBtn.sd_layout
    .rightSpaceToView(self.view, 15)
    .centerYEqualToView(self.bgView)
    .widthIs(50)
    .heightIs(36);

    [self.view addSubview:self.tableView];
    
    self.tableView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(40, 0, 0, 0));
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

#pragma mark -GETTER

- (UITableView *)tableView {
    if (_tableView == nil) {
        _tableView = [[UITableView alloc] initWithFrame:CGRectZero style:UITableViewStylePlain];
        [_tableView registerCellClass:@"EMORoomMusicListCell"];
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.separatorInset = UIEdgeInsetsMake(0, 0, 0, 0);
        _tableView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];

        WS(weakSelf);
        _tableView.mj_header=[EMORefreshHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf getMusicListRequest:weakSelf.searchStr];
        }];
        _tableView.mj_footer=[EMORefreshFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf getMusicListRequest:weakSelf.searchStr];
        }];
    }
    return _tableView;
}

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
    }
    return _bgView;
}
- (UITextField *)seachTextField
{
    if (!_seachTextField)
    {
        _seachTextField=[[UITextField alloc]init];
        _seachTextField.delegate = self;
        NSMutableAttributedString *attrString = [[NSMutableAttributedString alloc] initWithString:@"搜索歌曲/歌手" attributes:
             @{NSForegroundColorAttributeName:FCOLOR(@"#999999"),
               NSFontAttributeName:PFSCRegular(14)}
             ];
        _seachTextField.attributedPlaceholder = attrString;
        _seachTextField.clearButtonMode = UITextFieldViewModeWhileEditing;
        _seachTextField.textAlignment = NSTextAlignmentLeft;
        _seachTextField.textColor =KBlackColorDarkBit;
        _seachTextField.font=PFSCRegular(15);
        _seachTextField.backgroundColor=KClearColor;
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
- (UIButton *)searchBtn
{
    if (!_searchBtn)
    {
        _searchBtn =[UIButton buttonWithType:UIButtonTypeCustom];
        _searchBtn.titleLabel.font=PFSCRegular(14);
        [_searchBtn setTitleColor:FCOLOR(@"#ffffff") forState:UIControlStateNormal];
        [_searchBtn setTitle:@"确定" forState:UIControlStateNormal];
        WS(weakSelf);
        [_searchBtn addTouchHandler:^(UIButton *button) {
            weakSelf.page=1;
            weakSelf.searchStr=weakSelf.seachTextField.text;
            [weakSelf getMusicListRequest:weakSelf.searchStr];
        }];
    }
    return _searchBtn;
}
- (NSMutableArray *)musics
{
    if (!_musics)
    {
        _musics =[NSMutableArray array];
    }
    return _musics;
}

@end
