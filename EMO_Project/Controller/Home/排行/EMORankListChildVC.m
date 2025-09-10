//
//  EMORankListChildVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMORankListChildVC.h"
#import "EMORankListTableCell.h"

@interface EMORankListChildVC ()<UITableViewDelegate,UITableViewDataSource,DZNEmptyDataSetSource,DZNEmptyDataSetDelegate>

@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *upLab;
@property (weak, nonatomic) IBOutlet UIView *bottomView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UIImageView *ageImg;
@property (weak, nonatomic) IBOutlet UILabel *topNameLab;
@property (weak, nonatomic) IBOutlet UILabel *charmLab;
@property (weak, nonatomic) IBOutlet UIImageView *lastView;
@property (weak, nonatomic) IBOutlet UIView *lastBackView;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;

@property (strong, nonatomic) UIView *backView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_h;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomRankModel   * last_info;
@property (nonatomic, strong)  EMORoomRankModel   * user_info;

@end

@implementation EMORankListChildVC

- (UIView *)listView{
    return self.view;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.view.backgroundColor = UIColor.clearColor;
    
    _backView= [[UIView alloc]init];
    _backView.backgroundColor = UIColor.whiteColor;
    [self.view addSubview:_backView];
    _backView.frame = FRAME(0, 162, KSCREEN_W, CGRectGetHeight(self.view.frame) - 162 - kTabBottomHeight - 54);
//    [_backView cornerRadius:EMOCornerRadiusTop radius:10];
    
    [_backView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.bottom.mas_equalTo(self.bottomView.mas_top);
        make.top.mas_equalTo(162);
    }];
    
    [_backView addSubview:self.tbView];
    [self.tbView setEmptyDataSetDelegate:self];
    [self.tbView setEmptyDataSetSource:self];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.top.mas_equalTo(0);
    }];
    [self.tbView registerCellNib:@"EMORankListTableCell"];
    
    self.cons_h.constant = kTabBottomHeight;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMORankListTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORankListTableCell" forIndexPath:indexPath];
    
    cell.index = _index;
    cell.indexPath = indexPath;
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self requestRankList];
}

- (void)requestRankList{
    
    NSInteger type = 0;
    if (_index == 0) {
        if (_type == 0) {
            type = 6;
        }else if (_type == 1){
            type = 5;
        }else{
            type = 7;
        }
        
    }else{
        if (_type == 0) {
            type = 2;
        }else if (_type == 1){
            type = 1;
        }else{
            type = 3;
        }
    }
    WS(weakSelf);
    [EMONetWork emo_get:api_rank_index_list param:@{@"type":@(type)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            
            weakSelf.last_info = [EMORoomRankModel mj_objectWithKeyValues:response.data[@"last_info"]];
            weakSelf.user_info = [EMORoomRankModel mj_objectWithKeyValues:response.data[@"user_info"]];

            weakSelf.dataArr = [EMORoomRankModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            
            [weakSelf bindLastUserInfo];
            
        }
        [weakSelf.tbView reloadData];

    }];
    
}


- (void)bindLastUserInfo{
    
    _lastView.image = IMAGE(DEFAULT_USERHEAD);
    _lastBackView.hidden = YES;
    _charmLab.hidden = YES;
    
    if (self.last_info) {
        _lastBackView.hidden = NO;
        _charmLab.hidden = NO;
        
        [_lastView emo_AFImage:self.last_info.avatar placehoderImage:DEFAULT_USERHEAD];
        _topNameLab.text = FORMAT(@"上期冠军：%@",self.last_info.nickname);
        _ageImg.image = self.last_info.sex == 1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
        if (_index == 0) {
            _charmLab.text = FORMAT(@"财富值：%zd",self.last_info.total_num);
        }else{
            _charmLab.text = FORMAT(@"魅力值：%zd",self.last_info.total_num);
        }
        
    }

    
    [_avatarView emo_AFImage:self.user_info.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameLab.text = _user_info.nickname;
    
    if (_index == 0) {
        _detailLab.text = FORMAT(@"当前财富值：%zd",self.user_info.total_num);
    }else{
        _detailLab.text = FORMAT(@"当前魅力值：%zd",self.user_info.total_num);
    }
    
    
    if (_user_info.rank == 1) {
        _upLab.hidden = YES;
        _numLab.text = @"1";
    }else if (_user_info.rank  ==  0){
        _upLab.text = FORMAT(@"距离上榜还差：%zd",self.user_info.shang);
        _numLab.text = @"20+";
    }else{
        
        _numLab.text = IntToString(self.user_info.rank);
        _upLab.text = FORMAT(@"距离上一名还差：%zd",self.user_info.shang);

    }
}
#pragma mark---空白页

- (BOOL)emptyDataSetShouldAllowScroll:(UIScrollView *)scrollView{
    return YES;
}

- (UIColor *)backgroundColorForEmptyDataSet:(UIScrollView *)scrollView {
    return FCOLOR(@"#FFFFFF");
}
- (CGFloat)verticalOffsetForEmptyDataSet:(UIScrollView *)scrollView{
    return 0;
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


@end
