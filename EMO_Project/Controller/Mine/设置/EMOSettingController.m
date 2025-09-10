//
//  EMOSettingController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/15.
//

#import "EMOSettingController.h"
#import "EMOUserSettingTableCell.h"
#import "EMOMobileBindController.h"
#import "EMOAuthenticationSuccessVC.h"
#import "EMOAuthenticationFailedVC.h"
#import "EMOPasswordManagerVC.h"

@interface EMOSettingController ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) EMOUserBindModel   * bindModel;
@property (nonatomic, strong) EMOAccountBindModel   * accountModel;

@end

@implementation EMOSettingController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    
    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"设置";
    
    self.dataArr = @[
        @[@"手机绑定",@"密码管理",@"实名认证"],
        @[@"黑名单",@"清除缓存",@"检查更新"],
        @[@"注销账户",@"退出账号"]
    ].mutableCopy;
    
    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.top.right.bottom.mas_equalTo(0);
    }];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");
    [self.tbView registerCellNib:@"EMOUserSettingTableCell"];
    self.tbView.rowHeight = 48;
    

    
    
    
}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self getUserBindCheck];
}


- (void)getUserBindCheck{
    WS(weakSelf);
    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];
            weakSelf.accountModel = [EMOAccountBindModel mj_objectWithKeyValues:response.data[@"withdrawal"]];
        }

    }];
    
}


- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section{
    return 0.01;
}

- (CGFloat)tableView:(UITableView *)tableView heightForHeaderInSection:(NSInteger)section{
    return 10;
}

- (UIView *)tableView:(UITableView *)tableView viewForHeaderInSection:(NSInteger)section{
    return UIView.new;
}
    
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOUserSettingTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOUserSettingTableCell" forIndexPath:indexPath];
    
    NSArray *titles = self.dataArr[indexPath.section];
    
    cell.titleStr = titles[indexPath.row];
    
    return cell;
}

- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView{
    return self.dataArr.count;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    
    NSArray *titles = self.dataArr[section];

    return titles.count;
}


- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    NSArray *titles = self.dataArr[indexPath.section];
    NSString *titleStr = titles[indexPath.row];
    
    NSString *vcStr;
    
    if ([titleStr isEqualToString:@"手机绑定"]) {
        
        EMOMobileBindController *vc = EMOMobileBindController.new;
        vc.is_mobile = self.bindModel.is_mobile;
        vc.mobile = self.bindModel.mobile;
        [self.navigationController pushViewController:vc animated:YES];
        return;
        
    }else if ([titleStr isEqualToString:@"密码管理"]){
        
        if (!_bindModel.is_mobile) {
            HUD(@"请先绑定手机"); return;
        }
        EMOPasswordManagerVC *vc = EMOPasswordManagerVC.new;
        vc.mobileStr = _bindModel.mobile;
        [self.navigationController pushViewController:vc animated:YES];

    }else if ([titleStr isEqualToString:@"实名认证"]){
        
        if (_bindModel.is_real_name == 0) {

            vcStr = @"EMOAuthenticationVC";
            
        }else if (_bindModel.is_real_name == 1){
            NSLog(@"认证成功");
            
            EMOAuthenticationSuccessVC *vc = EMOAuthenticationSuccessVC.new;
            vc.nameStr = _bindModel.real_auth.real_name;
            vc.cardStr = _bindModel.real_auth.id_card;
            [self.navigationController pushViewController:vc animated:YES];
            return;
            
        }else if(_bindModel.is_real_name == 2){
            HUD(@"认证审核失败");
            EMOAuthenticationFailedVC *vc = EMOAuthenticationFailedVC.new;
            vc.titleStr = _bindModel.real_auth.msg;
            [self.navigationController pushViewController:vc animated:YES];
            return;
        }else{
            HUD(@"认证审核中");
        }
        
    }else if ([titleStr isEqualToString:@"黑名单"]){
        
        vcStr = @"EMOBlacklistController";
        
    }else if ([titleStr isEqualToString:@"消息设置"]){
        
        vcStr = @"EMOMessageSettingVC";
        
    }else if ([titleStr isEqualToString:@"清除缓存"]){
        
        NSString *titleStr = @"您确定要清除缓存内容吗?";
        [EMOCommenMethods showAlertTitle:@"清除缓存" message:titleStr cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
            HUD(@"操作成功");
        }];
        
    }else if ([titleStr isEqualToString:@"检查更新"]){
        
        HUD(@"已是最新版本");
        [self systemVersionUpdate];
        
    }else if ([titleStr isEqualToString:@"关于我们"]){
        
        vcStr = @"EMOAboutOurController";
        
    }else if ([titleStr isEqualToString:@"注销账户"]){
        
        vcStr = @"EMOCancellationVC";
        
    }else if ([titleStr isEqualToString:@"退出账号"]){
        
        NSString *titleStr = @"您确定要退出登录吗?";

        [EMOCommenMethods showAlertTitle:@"提 示" message:titleStr cancelButtonTitle:@"取消" sureButtonTitle:@"确定" cancelBlock:^{ } sureBlock:^{
            [AppDelegate loginOutAction];
        }];
        
    }
    
    if (vcStr) {
        UIViewController *vc = [NSClassFromString(vcStr) new];
        [self.navigationController pushViewController:vc animated:YES];
    }
}

- (void)systemVersionUpdate{
    WS(weakSelf);
    [[EMOAPPTool shared] systemVersionUpdate];
}

- (void)updateVersion:(NSString *)str version:(NSString *)version status:(BOOL)status path:(NSString *)path{
    
    [EMOCommenMethods showAlertTitle:FORMAT(@"发现新版本%@",version) message:str cancelButtonTitle:status? nil : @"取消" sureButtonTitle:@"立即更新" cancelBlock:^{ } sureBlock:^{
        
        [[UIApplication sharedApplication] openURL:URL(path)];
        
    }];

    
}

@end
