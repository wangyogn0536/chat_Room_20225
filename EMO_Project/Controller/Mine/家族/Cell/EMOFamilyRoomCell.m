//
//  EMOFamilyRoomCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOFamilyRoomCell.h"
#import "EMOFamilyRoomListCell.h"

@interface EMOFamilyRoomCell ()<UITableViewDelegate,UITableViewDataSource>

@property (weak, nonatomic) IBOutlet UITableView *tableView;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *table_cons;

@end

@implementation EMOFamilyRoomCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    _tableView.delegate = self;
    _tableView.dataSource = self;
    _tableView.rowHeight = 75;
    [_tableView registerCellNib:@"EMOFamilyRoomListCell"];
    _tableView.separatorStyle = UITableViewCellSeparatorStyleNone;

}

- (void)setFModel:(EMOFamilyModel *)fModel{
    
    _detailLab.text = fModel.notice? : @"这个家族很神秘...";
    
}

- (void)setRoom_list:(NSMutableArray *)room_list{
    _room_list = room_list;
    
    self.table_cons.constant = 75 * room_list.count;
    
    [self.tableView reloadData];
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOFamilyRoomListCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOFamilyRoomListCell" forIndexPath:indexPath];
    
    [cell cellDataObj:self.room_list[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.room_list.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOHomeRoomModel *model = self.room_list[indexPath.row];
    
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.roomid)]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.roomid) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.roomid) roomName:model.room_name pwd:@"" creat:NO];
    }

}

@end
