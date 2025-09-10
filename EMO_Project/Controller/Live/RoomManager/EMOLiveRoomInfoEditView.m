//
//  EMOLiveRoomInfoEditView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOLiveRoomInfoEditView.h"

#import "IQKeyboardManager.h"

#import "EMORoomEditTableCell.h"
#import "EMORoomEditOtherCell.h"

@interface EMOLiveRoomInfoEditView ()<UITableViewDelegate,UITableViewDataSource,EMOBaseCellDelegate>

@property (nonatomic, strong) UITableView   * tbView;

@property (nonatomic, assign) BOOL    isInput;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomEditTableCell   * oneCell;
@property (nonatomic, strong) EMORoomEditOtherCell   * twoCell;

@end

@implementation EMOLiveRoomInfoEditView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [[IQKeyboardManager sharedManager] setEnable:YES];

        self.touchNoRespod=YES;
        self.isInput=NO;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(0);
            make.height.mas_equalTo(KSCREEN_H*.53);
        }];
        

        UILabel * titleLab =[UILabel labelWithFont:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        titleLab.text=@"编辑房间";
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(self.mainView);
            make.height.mas_equalTo(20);
            make.top.mas_equalTo(self.mainView).offset(15);
        }];
        UIButton * cancleBtn =[UIButton buttonWithTitle:@"取消" titleColor:@"#999999" font:PFSCRegular(12)];
        WS(weakSelf);
        [cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf endEditing:YES];
            [EMOCommenMethods showAlertTitle:@"提示" message:@"是否保存修改？" cancelButtonTitle:@"取消" sureButtonTitle:@"保存" cancelBlock:^{
                [weakSelf closeView];
            } sureBlock:^{
                [weakSelf saveRoomDetailAction];
            }];

        }];
        [self.mainView addSubview:cancleBtn];
        [cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 30));
        }];
        
        UIButton * submitBtn =[UIButton buttonWithTitle:@"保存" titleColor:@"#FFFFFF" font:PFSCRegular(12)];
        [submitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf endEditing:YES];
            [weakSelf saveRoomDetailAction];
        }];
        [self.mainView addSubview:submitBtn];
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 30));
        }];

        UIView * lineView =[UIView new];
        lineView.backgroundColor=FCOLOR(@"#413F57");
        
        [self.mainView addSubview:lineView];

        [lineView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(46);
            make.right.left.mas_equalTo(self);
            make.height.mas_equalTo(.5);
        }];

        [self.mainView addSubview:self.tbView];

        [self.tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(lineView.mas_bottom).offset(0);
        }];
        self.tbView.contentInset = UIEdgeInsetsMake(0, 0, -kTabBottomHeight, 0);
        [self.tbView registerCellNib:@"EMORoomEditTableCell"];
        [self.tbView registerCellNib:@"EMORoomEditOtherCell"];

        if (@available(iOS 15.0, *)) {
            self.tbView.sectionHeaderTopPadding = 0;
        }
        
    }
    return self;
}

- (void)setRoomDetailModel:(EMORoomModel *)roomDetailModel
{
    _roomDetailModel=roomDetailModel;
    [self.tbView reloadData];
}
- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    if (indexPath.row == 0) {
        EMORoomEditTableCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomEditTableCell" forIndexPath:indexPath];
        if (!cell.roomDetailModel) {
            cell.roomDetailModel = self.roomDetailModel;
        }
        _oneCell = cell;
        return cell;
    }
    EMORoomEditOtherCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomEditOtherCell" forIndexPath:indexPath];
    
    if (!cell.roomDetailModel) {
        cell.roomDetailModel = self.roomDetailModel;
    }
    
    _twoCell = cell;
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return 2;
}

- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath{
    if (indexPath.section==0)
    {
        return 206;
    }
    return 176;
}


- (void)saveRoomDetailAction{
        
    if (self.oneCell.roomName.length == 0) {
        HUD(@"房间名字不可为空");return;
    }
    
    NSMutableDictionary *dict = @{}.mutableCopy;
    
    [dict setValue:self.oneCell.roomName forKey:@"name"];
    [dict setValue:self.oneCell.cover_url forKey:@"cover_url"];

    NSString * noteStr=KIFISNULL(self.twoCell.noteStr);
//    if (KStringIsNull(self.twoCell.noteStr)) {
//        noteStr = @"EMO严禁传播色情、低俗、淫秽、暴力等不良信息。如巡查发现房间传播任何违法、违规行为都将进行封停账号等处罚措施。请所有用户遵守好法律法规，保证平台绿色健康，请自觉维护良好向上的网络环境。";
//    }else{
//        noteStr =self.twoCell.noteStr;
//    }
    [dict setValue:KIFISNULL(self.twoCell.noteStr) forKey:@"note"];

    [dict setValue:@(self.roomDetailModel.room_id) forKey:@"room_id"];
    WS(weakSelf);
    [EMONetWork emo_post:api_room_update param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            if (![weakSelf.roomDetailModel.room_name isEqualToString:weakSelf.oneCell.roomName])
            {
                [EMOLiveManager.shared reportRoomActionEvent:@"1" UserId:@"" Wheat:@""];
            }
            
            if (![weakSelf.roomDetailModel.note isEqualToString:noteStr])
            {
                [EMOLiveManager.shared reportRoomActionEvent:@"2" UserId:@"" Wheat:@""];
            }
            
            weakSelf.roomDetailModel.room_name = weakSelf.oneCell.roomName;
            weakSelf.roomDetailModel.cover_url = weakSelf.oneCell.cover_url;
            weakSelf.roomDetailModel.note = noteStr;
            
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditAction, @{@"model":weakSelf.roomDetailModel});
            [weakSelf closeView];
        }
    }];
    
}




- (UITableView *)tbView{
    if (!_tbView) {
        UITableView *tbView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = UITableViewAutomaticDimension;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor clearColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tbView = tbView;
    }
    return _tbView;
}

- (void)startAnimation
{
    self.hidden = NO;
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
        }];
    } completion:^(BOOL finished) { }];
}


@end
