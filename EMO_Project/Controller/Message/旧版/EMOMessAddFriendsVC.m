//
//  EMOMessAddFriendsVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOMessAddFriendsVC.h"
#import "EMOSearchFRCell.h"

@interface EMOMessAddFriendsVC ()<UITableViewDelegate,UITableViewDataSource>

@property (weak, nonatomic) IBOutlet UITextField *searchTF;

@end

@implementation EMOMessAddFriendsVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.navigationItem.title = @"添加好友";
    self.fd_prefersNavigationBarHidden = NO;
    
    _searchTF.attributedPlaceholder = [NSString attributed:@"搜索ID、昵称" color:FCOLOR(@"#BABABA") font:PFSCMedium(14)];

    [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.bottom.mas_equalTo(0);
        make.top.mas_equalTo(_searchTF.mas_bottom).offset(7);
    }];
    self.tbView.backgroundColor = FCOLOR(@"#F7F7F7");
    [self.tbView registerCellNib:@"EMOSearchFRCell"];
    
}

- (IBAction)cancelAction:(UIButton *)sender {
    
    [_searchTF resignFirstResponder];
    
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOSearchFRCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOSearchFRCell" forIndexPath:indexPath];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 8;
}

@end
