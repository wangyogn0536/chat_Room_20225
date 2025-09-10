//
//  EMOMusicLocalViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/27.
//

#import "EMOMusicLocalViewController.h"

#import "EMORoomMusicListCell.h"


@interface EMOMusicLocalViewController () <UITableViewDelegate, UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate,EMOBaseCellDelegate>
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSMutableArray *musics;

@property (nonatomic, assign) NSInteger    page;

@end

@implementation EMOMusicLocalViewController
- (UIView *)listView {
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor=UIColor.clearColor;
    // Do any additional setup after loading the view.
    self.page=1;
    [self buildLayout];
    [self reloadTableView];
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
    }else if (event==EMOActionEventMusicAddRefresh)
    {
        [self reloadTableView];
    }else if (event ==EMOActionEventRoomCloseMusic)
    {
        self.play_id=0;
        [self.tableView reloadData];
    }
    
}

- (void)reloadTableView
{
    [EMOHUDManager.shareInstance show];
    WS(weakSelf);
    [EMONetWork emo_get:api_user_music param:@{@"page":@(self.page),@"keywords":@""} succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];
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
- (void)removeMusicsAtIndexes:(EMOMusicModel *)model{
        
    if (self.musics.count == 1) {
        HUD(@"至少保留一首歌");
        return;
    }
    WS(weakSelf);
    [EMOHUDManager.shareInstance show];
    [EMONetWork emo_post:api_modify_music param:@{@"id":@(model.musicId)} succ:^(EMOResponse * _Nonnull response) {
        [EMOHUDManager.shareInstance hide];

        if (response.isSucc) {
            
            NSInteger row = [weakSelf.musics indexOfObject:model];

            if (weakSelf.play_id == model.musicId) {
                if (row == 0) {
                    row = 0;
                }else if (row+1 == weakSelf.musics.count){
                    row = 0;
                }
                [weakSelf.musics removeObject:model];
                if (weakSelf.musics.count > 0) {
                    EMOMusicModel *model = weakSelf.musics[row];
                    weakSelf.play_id = model.musicId;
                }
                
                NSDictionary *dict = @{
                    @"musics":weakSelf.musics,
                    @"play_index":@(row),
                };
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPlayMusic, dict);
            }else{
                
                NSDictionary *dict = @{
                    @"id":@(model.musicId),
                };
                
                [weakSelf.musics removeObject:model];
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomRemoveMusic, dict);
            }

            [weakSelf.tableView reloadData];
         
        }
    }];

    
    
}

#pragma mark LAYOUT SUBVIEWS

- (void)buildLayout {
    [self.view addSubview:self.tableView];
    [self.tableView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.equalTo(self.view);
    }];
}

#pragma mark - TABLEVIEW DELEGATE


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

        [weakSelf removeMusicsAtIndexes:model];
    };

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    NSDictionary *dict = @{
        @"musics":self.musics,
        @"play_index":@(indexPath.row),
    };
    EMOMusicModel *model = self.musics[indexPath.row];
    self.play_id = model.musicId;
    [self.tableView reloadData];
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomPlayMusic, dict);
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
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.emptyDataSetSource = self;
        _tableView.emptyDataSetDelegate = self;
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.contentInset = UIEdgeInsetsMake(0, 0, 0, 0);
        _tableView.estimatedRowHeight = 50;
        _tableView.estimatedSectionHeaderHeight = 0;
        _tableView.estimatedSectionFooterHeight = 0;
        _tableView.tableFooterView = [UIView new];

        WS(weakSelf);
        _tableView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            weakSelf.page=1;
            [weakSelf reloadTableView];
        }];
        _tableView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
            weakSelf.page++;
            [weakSelf reloadTableView];
        }];

    }
    return _tableView;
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
