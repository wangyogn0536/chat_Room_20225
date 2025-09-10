//
//  EMOFamilySquareVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOFamilySquareVC.h"
#import "EMOFamilySquareCell.h"
#import "EMOMineFamilyVC.h"
#import "EMOAuthenticationFailedVC.h"

@interface EMOFamilySquareVC ()<UITableViewDelegate,UITableViewDataSource,UITextFieldDelegate>

@property (weak, nonatomic) IBOutlet UITextField *textTF;
@property (nonatomic, strong) EMOUserBindModel   * bindModel;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    guild_id;

@property (weak, nonatomic) IBOutlet UIImageView *numImg;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;

@property (weak, nonatomic) IBOutlet UIView *bottomView;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_h;

/** <#statements#>  */
@property (nonatomic, strong) EMOFamilyModel   * mineModel;

@property (nonatomic, strong) UIButton   * rightBtn;

/** 0待处理 1通过 2未通过 3未申请 */
@property (nonatomic, assign) NSInteger    status;

@end

@implementation EMOFamilySquareVC

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    [self getUserBindCheck];

    [self requestGuildStatus];
}

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    self.page=1;
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"公会广场";
        
    self.guild_id=0;
    UIButton* rightBtn= [UIButton creatNormalButton:FCOLOR(@"#8886FF") contentAlig:0 font:PFSCBold(14) title:@"创建公会"];
    [rightBtn addTarget:self action:@selector(creatBtnClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rightBtn];
    _rightBtn = rightBtn;

    _textTF.clearButtonMode = UITextFieldViewModeWhileEditing;
    _textTF.returnKeyType = UIReturnKeySearch; //设置按键类型
    

    [self.tbView registerCellNib:@"EMOFamilySquareCell"];
    WS(weakSelf);
    self.tbView.mj_header =[MJRefreshNormalHeader headerWithRefreshingBlock:^{
        weakSelf.page=1;
        [weakSelf refreshData];
        [weakSelf requestGuildStatus];

    }];
    self.tbView.mj_footer =[MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page+=1;
        
        [weakSelf refreshData];
    }];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(54);
        make.bottom.mas_equalTo(-kTabBottomHeight);
    }];


    [self getGuildListRequest];

    _textTF.delegate = self;
    [_textTF addTarget:self action:@selector(textFieldChanged:) forControlEvents:UIControlEventEditingChanged];
    
    
    
//    self.bottomView.layer.shadowOffset = CGSizeMake(0,0);//阴影偏移量。有值是向下向右偏移
//    self.bottomView.layer.shadowOpacity = 0.4; //阴影透明度
//    self.bottomView.layer.shadowColor = FCOLOR(@"#B2B2B2").CGColor; //阴影颜色
    
    self.bottomView.hidden = YES;
    self.cons_h.constant = 80+kTabBottomHeight;
    [self.bottomView addTarget:self action:@selector(guildClickAction)];
}
-(void)textFieldChanged:(UITextField *)textField{
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];
}

- (BOOL)textFieldShouldReturn:(UITextField *)textField{
    
    [self searchGuildListRequest:_textTF.text.length==0? @"" : _textTF.text];
    
    return NO;
}
-(void)searchGuildListRequest:(NSString *)text
{
    WS(weakSelf);
    [EMONetWork emo_post:api_guild_search param:@{@"page":@(self.page),@"keywords":text} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            if (weakSelf.page==1)
            {
                [weakSelf.dataArr removeAllObjects];
            }
            NSArray * array = [EMOFamilyModel mj_objectArrayWithKeyValuesArray:response.data[@"res"]];
            
            if (array.count<10) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }

            if (array.count>0)
            {
                [weakSelf.dataArr addObjectsFromArray:array];
            }

            [weakSelf.tbView.mj_header endRefreshing];
            [weakSelf.tbView.mj_footer endRefreshing];

            [weakSelf.tbView reloadData];

            if (weakSelf.dataArr.count == 0) {
                [weakSelf showEmpty:@"空空如也"];
            }else{
                [weakSelf hiddenEmpty];
            }
            
            
        }
    }];
    

}

- (void)getUserBindCheck{
    WS(weakSelf);
    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];
        }

    }];
    
}

- (void)getGuildListRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_guild_list param:@{@"page":@(self.page)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            if (weakSelf.page==1)
            {
                [weakSelf.dataArr removeAllObjects];
            }
            NSArray * array = [EMOFamilyModel mj_objectArrayWithKeyValuesArray:response.data[@"res"]];
            if (array.count<10) {
                [weakSelf.tbView.mj_footer endRefreshingWithNoMoreData];
            }

            if (array.count>0)
            {
                [weakSelf.dataArr addObjectsFromArray:array];
            }
            [weakSelf.tbView.mj_header endRefreshing];
            [weakSelf.tbView.mj_footer endRefreshing];

            [weakSelf.tbView reloadData];
            if (weakSelf.dataArr.count == 0) {
                [weakSelf showEmpty:@"空空如也"];
            }else{
                [weakSelf hiddenEmpty];
            }
            
        }
    }];
    
}
-(void)refreshData
{
    if (_textTF.text.length==0)
    {
        [self getGuildListRequest];
    }else
    {
        [self searchGuildListRequest:_textTF.text];
    }
}

- (void)requestGuildStatus{
    WS(weakSelf);
    [EMONetWork emo_get:api_guild_mineGuildId param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.status = [response.data[@"status"] integerValue];
            weakSelf.guild_id = [response.data[@"id"] integerValue];
            if (weakSelf.guild_id != 0) {
                [weakSelf.rightBtn setTitle:@"我的公会" forState:0];
            }else{
                [weakSelf.rightBtn setTitle:@"创建公会" forState:0];
            }

            weakSelf.mineModel = [EMOFamilyModel mj_objectWithKeyValues:response.data];
            if (weakSelf.mineModel&&weakSelf.mineModel.familyId > 0) {
                [weakSelf bindBottomData:weakSelf.mineModel];
            }
            [weakSelf.tbView mas_updateConstraints:^(MASConstraintMaker *make) {
                make.left.right.mas_equalTo(0);
                make.top.mas_equalTo(54);
                if (weakSelf.mineModel.familyId > 0) {
                    make.bottom.mas_equalTo(-kTabBottomHeight-82);
                }else{
                    make.bottom.mas_equalTo(0);
                }
            }];

        }
    }];
    
}
// 创建家族
- (void)creatBtnClick{
//    UIViewController *vc = [NSClassFromString(@"EMOFamilyCreatVC") new];
//    [self.navigationController pushViewController:vc animated:YES];
//    return;

    if (_bindModel.is_real_name == 0) {
        UIViewController *vc = [NSClassFromString(@"EMOAuthenticationVC") new];
        [self.navigationController pushViewController:vc animated:YES];
        return;

    }else if (_bindModel.is_real_name == 1){
        NSLog(@"认证成功");
        if (self.guild_id==0)
        {
            UIViewController *vc = [NSClassFromString(@"EMOFamilyCreatVC") new];
            [self.navigationController pushViewController:vc animated:YES];
            return;

        }else
        {
//            UIViewController *vc = [NSClassFromString(@"EMOMineFamilyVC") new];
//            [self.navigationController pushViewController:vc animated:YES];
            EMOMineFamilyVC *vc = EMOMineFamilyVC.new;
            vc.guild_id = self.guild_id;
            vc.isGuild = self.mineModel.familyId > 0;
            [self.navigationController pushViewController:vc animated:YES];

            return;

        }
//        UIViewController *vc = [NSClassFromString(@"EMOFamilyCreatVC") new];
//        [self.navigationController pushViewController:vc animated:YES];
//        return;

    }else if(_bindModel.is_real_name == 2){
        HUD(@"实名认证审核失败");
        EMOAuthenticationFailedVC *vc1 = EMOAuthenticationFailedVC.new;
        vc1.titleStr = _bindModel.real_auth.msg;
        [[EMOCommenMethods currentVC].navigationController pushViewController:vc1 animated:YES];
        return;
    }else{
        HUD(@"实名认证审核中");
        return;
    }
    
}

- (IBAction)cancelAction:(UIButton *)sender {

    if (_textTF.text.length==0)
    {
        self.page=1;
        [self getGuildListRequest];
    }else{
        self.page=1;
        [self searchGuildListRequest:_textTF.text];
    }
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOFamilySquareCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOFamilySquareCell" forIndexPath:indexPath];
    
    cell.indexPath = indexPath;
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath
{
    EMOFamilyModel *model = self.dataArr[indexPath.row];
    EMOMineFamilyVC *vc = EMOMineFamilyVC.new;
    vc.guild_id = model.familyId;
    vc.isGuild = self.mineModel.familyId > 0;
    [self.navigationController pushViewController:vc animated:YES];
}

- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView{
    
    [self.view endEditing:YES];
    
}

- (void)guildClickAction{
    EMOMineFamilyVC *vc = EMOMineFamilyVC.new;
    vc.guild_id = self.mineModel.familyId;
    vc.isGuild = self.mineModel.familyId > 0;
    [self.navigationController pushViewController:vc animated:YES];
}


- (void)bindBottomData:(EMOFamilyModel *)model{
    
    self.bottomView.hidden = NO;
    
    [_imgView emo_AFImage:model.img_url placehoderImage:DEFAULT_USERHEAD];
    
    if (model.sort < 4) {
        _numImg.hidden = NO;
        _numImg.image = IMAGE(FORMAT(@"EMO_mine_%zd",41+model.sort));
        _valueLab.textColor = FCOLOR(@"#FF5E5E");
    }else{
        _numImg.hidden = YES;
        _valueLab.textColor = FCOLOR(@"#141414");
    }
    
    _numLab.text = IntToString(model.sort);
    _nameLab.text = model.name;
    _detailLab.text = @"我加入的家族";
    _valueLab.text = model.heat > 10000? FORMAT(@"%.1fW\n火爆值",model.heat/10000.0) : FORMAT(@"%zd\n火爆值",model.heat);
}

@end
