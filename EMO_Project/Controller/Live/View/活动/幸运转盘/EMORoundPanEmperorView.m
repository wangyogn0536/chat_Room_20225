//
//  EMORoundPanEmperorView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundPanEmperorView.h"
#import "EMOEmperorChildCell.h"

@interface EMORoundPanEmperorView ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UITableView   * tbView;
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;
@end
@implementation EMORoundPanEmperorView

- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]initWithFrame:CGRectZero style:0];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = UITableViewAutomaticDimension;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor whiteColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tbView.showsVerticalScrollIndicator = NO;
        [self addSubview:tbView];
        _tbView = tbView;
    }
    return _tbView;
}

- (instancetype)init
{
    self = [super init];
    if (self) {
                
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        
        CGFloat h = 505 + kTabBottomHeight;
        self.frame = FRAME((KSCREEN_W-290)/2, KSCREEN_H - h, 290, 413);
        
        UIImageView *backView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_chou_pan_18")];
        backView.userInteractionEnabled = YES;
        [self addSubview:backView];
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_room_img_77"];
        [closeBtn addTarget:self action:@selector(closeAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];

        
        [backView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.right.left.bottom.mas_equalTo(0);
        }];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(0);
            make.top.mas_equalTo(15);
        }];
        
        self.tbView.rowHeight = 50.0;
        [self.tbView registerCellNib:@"EMOEmperorChildCell"];
        [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-15);
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(50);
            make.bottom.mas_equalTo(-15);
        }];

        self.tbView.mj_header = [EMORefreshHeader headerWithRefreshingTarget:self refreshingAction:@selector(requestAction)];

        self.dataArr = @[].mutableCopy;
        
        [self requestAction];

        
    }
    return self;
}

- (void)requestAction{

    WS(weakSelf);
    [EMONetWork emo_get:api_egg_luck_rank param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            NSArray *datas = [EMOLuckankListModel mj_objectArrayWithKeyValuesArray:response.data];
            
            [weakSelf.dataArr removeAllObjects];

            [weakSelf.dataArr addObjectsFromArray:datas];
                        
        }
        
        [weakSelf.tbView.mj_header endRefreshing];
        [weakSelf.tbView reloadData];

    }];
    
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOEmperorChildCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOEmperorChildCell" forIndexPath:indexPath];
        
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}


- (void)closeAction{
    [self dismiss];
}


@end
