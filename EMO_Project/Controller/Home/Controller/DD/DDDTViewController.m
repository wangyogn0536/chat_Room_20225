//
//  DDDTViewController.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/9/10.
//

#import "DDDTViewController.h"
#import "DDTableViewCell.h"
#import "EMOHomeRoomModel.h"

@interface DDDTViewController ()<UITableViewDelegate,UITableViewDataSource,SDCycleScrollViewDelegate>
@property (weak, nonatomic) IBOutlet UITableView *myTbaleView;

@property (weak, nonatomic) IBOutlet UIView *bgView;
@property (weak, nonatomic) IBOutlet UIImageView *room_1;
@property (weak, nonatomic) IBOutlet UIImageView *room_2;
@property (weak, nonatomic) IBOutlet UIImageView *room_3;
@property (weak, nonatomic) IBOutlet UIImageView *room_4;
@property (weak, nonatomic) IBOutlet UILabel *room_1_name;
@property (weak, nonatomic) IBOutlet UILabel *room_2_name;
@property (weak, nonatomic) IBOutlet UILabel *room_3_name;
@property (weak, nonatomic) IBOutlet UILabel *room_4_name;
@property (weak, nonatomic) IBOutlet UIButton *hot1;
@property (weak, nonatomic) IBOutlet UIButton *hot2;
@property (weak, nonatomic) IBOutlet UIButton *hot3;
@property (weak, nonatomic) IBOutlet UIButton *hot4;
@property (weak, nonatomic) IBOutlet UIView *banner_bg;
@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;
@property (nonatomic, strong) NSArray   * listArr;


@end

@implementation DDDTViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.clearColor;
    [self setBannerviewUI];
   
    [self.banner_bg addSubview:self.cycleScrollView];
    self.cycleScrollView.backgroundColor = [UIColor colorWithHexString:@"#F5F5F5"];
    [self.cycleScrollView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(0);
        make.left.mas_equalTo(0);
        make.right.mas_equalTo(0);
        make.height.mas_equalTo(94);
    }];
    
    [self requestHotRoomList];
    
    // 注册 xib
    UINib *nib = [UINib nibWithNibName:@"DDTableViewCell" bundle:nil];
    [self.myTbaleView registerNib:nib forCellReuseIdentifier:@"DDTableViewCell"];
    self.myTbaleView.delegate = self;
    self.myTbaleView.dataSource = self;
    self.myTbaleView.separatorStyle = UITableViewCellSeparatorStyleNone;
    WeakSelf
    self.myTbaleView.mj_footer=[MJRefreshAutoFooter footerWithRefreshingBlock:^{
        weakSelf.page+=1;
        [weakSelf requestHotRoomList];
    }];
    self.myTbaleView.mj_header=[MJRefreshHeader headerWithRefreshingBlock:^{
        weakSelf.page = 1;
        [weakSelf requestHotRoomList];
    }];
   
}
- (void)setBannerviewUI{
  
    [self requestHomeBanner];
    
    
}

- (void)requestHomeBanner{

    WS(weakSelf);
    [EMONetWork emo_get:api_banner_index param:@{@"type":@"0"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckArrayNull(response.data)) {

            NSMutableArray *banners = [EMOBannerModel mj_objectArrayWithKeyValuesArray:response.data];
            [weakSelf seListArr:banners];;
        }
    }];
}
- (void)seListArr:(NSArray *)listArr{
    
    _listArr=listArr;
    if (!CheckArrayNull(listArr))
    {
        NSMutableArray * imgArr =[NSMutableArray array];

        for (EMOBannerModel *model in listArr) {
            [imgArr addObject:model.cover_url];
        }
        [self.cycleScrollView setImageURLStringsGroup:imgArr];

    }

}


//热门
- (void)requestHotRoomList{
    
    [[EMOHUDManager shareInstance] show];

    NSDictionary *dict = @{@"page":@(self.page)};
    WS(weakSelf);
    [EMONetWork emo_get:api_hot_room param:dict succ:^(EMOResponse * _Nonnull response) {
        [weakSelf.myTbaleView.mj_footer endRefreshing];
        [weakSelf.myTbaleView.mj_header endRefreshing];

        if (response.isSucc&&!CheckDictNull(response.data))
        {

            NSMutableArray *datas = [EMOHomeRoomModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.dataArr = datas.copy;
            if (weakSelf.dataArr.count == 0) {
                [[EMOHUDManager shareInstance] showSuccess:@"没有更啦"];
            }else{
                
              
                [self.myTbaleView reloadData];

            }
         
        }

        [[EMOHUDManager shareInstance] hide];
        
    }];
}
- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index {
    
    EMOBannerModel * bannerModel =self.listArr[index];
    if ([bannerModel.jump_address containsString:@"http"]){

        [EMOAPPTool toWebController:bannerModel.title url:bannerModel.jump_address navi:YES];
        return;
    }

}


#pragma mark -- LazyLoad
- (SDCycleScrollView *)cycleScrollView {
    if (!_cycleScrollView) {
        _cycleScrollView = [[SDCycleScrollView alloc] init];
        _cycleScrollView.delegate = self;
        _cycleScrollView.backgroundColor = UIColor.clearColor;
        _cycleScrollView.pageControlStyle = SDCycleScrollViewPageContolStyleClassic;
        _cycleScrollView.autoScroll = YES;
        _cycleScrollView.infiniteLoop = YES;
        _cycleScrollView.showPageControl = NO;
        _cycleScrollView.hidesForSinglePage = NO;
        _cycleScrollView.autoScrollTimeInterval = 3;
        _cycleScrollView.pageControlBottomOffset = -25;
        _cycleScrollView.currentPageDotColor = UIColor.whiteColor;
        _cycleScrollView.pageDotColor = [FCOLOR(@"#ffffff") colorWithAlphaComponent:0.5];
        _cycleScrollView.bannerImageViewContentMode = UIViewContentModeScaleAspectFill;
    }
    return _cycleScrollView;
}
// Only one section, return self.dataArr.count rows
- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    DDTableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"DDTableViewCell" forIndexPath:indexPath];
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    EMOHomeRoomModel *model = self.dataArr[indexPath.row];
    cell.model = model;
    return cell;
}


#pragma mark - UITableViewDelegate
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    EMOHomeRoomModel *model = self.dataArr[indexPath.row];
    NSLog(@"点击了房间: %@", model.room_name);
    [self joinRoom:model];
}

// 设置行高
- (CGFloat)tableView:(UITableView *)tableView heightForRowAtIndexPath:(NSIndexPath *)indexPath {
    return 84;
}
-(void)joinRoom:(EMOHomeRoomModel *)model
{
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.room_id)]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
    }
}


@end
