//
//  EMOEditUserInfoVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOEditUserInfoVC.h"
#import "EMOMainEditUserInfoCell.h"

@interface EMOEditUserInfoVC ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) EMOUserInfoModel   * infoModel;

@property (nonatomic, strong) EMOMainEditUserInfoCell   * cell;


@end

@implementation EMOEditUserInfoVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"编辑资料";

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(0);
    }];
    
    [self.tbView registerCellNib:@"EMOMainEditUserInfoCell"];
    [self.tbView registerCellNib:@"EMOEditUserCPDetailCell"];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");

    [self requestUserInfo];
    
    UIButton* rightBtn= [UIButton creatNormalButton:FCOLOR(@"#8886FF") contentAlig:0 font:PFSCBold(14) title:@"保存"];
    [rightBtn addTarget:self action:@selector(rightBtnClick) forControlEvents:UIControlEventTouchUpInside];
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithCustomView:rightBtn];
}

- (void)backBtnClick{

    if (_cell.isEdit) {
        
        [EMOCommenMethods showAlertTitle:@"提 示" message:@"是否退出本次编辑？" cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
            [self.navigationController popViewControllerAnimated:YES];
        }];
        
    }else{
        [self.navigationController popViewControllerAnimated:YES];
    }
    
}


- (void)rightBtnClick{
    
    [self.view endEditing:YES];
    
    if (!_cell.isEdit) {
        HUD(@"请修改信息之后再保存");
        return;
    }
    
    if (_cell.nickname.length == 0) {
        HUD(@"昵称不可为空"); return;
    }
    
    NSMutableDictionary *dict = @{}.mutableCopy;
    if (_cell.sex > 0) {
        [dict setValue:@(_cell.sex) forKey:@"sex"];
    }
    
    if (_cell.nickname.length > 0) {
        [dict setValue:_cell.nickname forKey:@"nickname"];
    }
    
    if (_cell.autograph.length > 0) {
        [dict setValue:_cell.autograph forKey:@"autograph"];
    }
//
//    if (_cell.voice_time > 0) {
//        [dict setValue:@(_cell.voice_time) forKey:@"voice_time"];
//        [dict setValue:_cell.voice_sign forKey:@"voice_sign"];
//
//    }
    
    if (_cell.avatar.length > 0) {
        [dict setValue:_cell.avatar forKey:@"avatar"];
    }
    
    if (_cell.img_list.length > 0) {
        [dict setValue:_cell.img_list forKey:@"album_url"];
    }else{
        [dict setValue:@"" forKey:@"album_url"];
    }
    
    if (_cell.birth.length > 0) {
        [dict setValue:_cell.birth forKey:@"birth"];
    }
    
    if (_cell.city.length > 0) {
        [dict setValue:_cell.city forKey:@"city"];
        [dict setValue:_cell.province forKey:@"province"];
    }
//
//    if (_cpCell.selectIndex > 0) {
//        [dict setValue:@(_cpCell.selectIndex) forKey:@"cp_aim"];
//    }
    WS(weakSelf);
    [EMONetWork emo_post:api_update_user_info param:dict succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc) {
                        
            [weakSelf.navigationController popViewControllerAnimated:YES];
            
            HUD(@"保存成功");
        }
        
    }];
        
    
}

- (void)requestUserInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_user_info param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            weakSelf.infoModel = [EMOUserInfoModel mj_objectWithKeyValues:response.data];
            
            [weakSelf.tbView reloadData];
            
        }
    }];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
//    if (indexPath.row == 0) {
        _cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMainEditUserInfoCell" forIndexPath:indexPath];
        
        if (self.infoModel) {
            [_cell cellDataObj:self.infoModel];
        }
        
        return _cell;
    
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 1;
}


@end
