//
//  EMODetailUserInfoView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMODetailUserInfoView.h"
#import "EMOUserDetailCell.h"

#import "EMOUserInfoSectionView.h"

@interface EMODetailUserInfoView ()<UITableViewDelegate,UITableViewDataSource,EMOControllerDelegate>

/* table view **/
@property (nonatomic, strong) UITableView   * tbView;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@end

@implementation EMODetailUserInfoView

- (UIView *)listView {
    return self;
}

#pragma mark - JXPagingViewListViewDelegate
- (UIScrollView *)listScrollView {
    return self.tbView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))callback {
    self.scrollCallback = callback;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]init];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor whiteColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        if (@available(iOS 15.0, *)) {
            tbView.sectionHeaderTopPadding = 0;
        }
        [self addSubview:tbView];
        _tbView = tbView;
    }
    return _tbView;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        [self.tbView registerCellNib:@"EMOUserDetailCell"];
        
        [self.tbView registerCellHeaderFooterClass:@"EMOUserInfoSectionView"];
        
        [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.top.bottom.mas_equalTo(0);
        }];
        
    }
    return self;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    EMOBaseTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOUserDetailCell" forIndexPath:indexPath];
    
    [cell cellDataObj:_infoModel];

    return cell;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    
    EMOUserInfoSectionView *view = [tableView dequeueReusableHeaderFooterViewWithIdentifier:@"EMOUserInfoSectionView"];
    view.frame = FRAME(0, 0, KSCREEN_W, 45);
    view.titleLab.text = @"基本信息";
        
    return view;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return 1;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 45;
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    return 110;
}



- (void)_controllerSelect:(id)view index:(NSInteger)index{
    
    NSMutableArray *dataArr = (NSMutableArray *)view;
    
    self.infoModel.personality = [dataArr copy];
    
    [self.tbView reloadData];
    
}

- (void)setInfoModel:(EMOUserInfoModel *)infoModel{
    _infoModel = infoModel;
    
    [self.tbView reloadData];
    
}


@end
