//
//  EMOSuperRoundHistoryView.m
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOSuperRoundHistoryView.h"
#import "EMORotayHistoryCell.h"

@interface EMOSuperRoundHistoryView ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;
/** <#statements#>  */
@property (nonatomic, strong) UITableView   * tbView;

@property (nonatomic, strong) UILabel   * tadayXHLab;
@property (nonatomic, strong) UILabel   * tadayCCLab;
@property (nonatomic, strong) UILabel   * tadayBLLab;

@end
@implementation EMOSuperRoundHistoryView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        
        CGFloat h = 505 + kTabBottomHeight;
        
        self.frame = FRAME((KSCREEN_W-325)/2, KSCREEN_H - h, 325, 412);
                
        UIImageView *backView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_chou_super_13")];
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
        
        
        UITableView *tbView = [[UITableView alloc]init];
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.rowHeight = UITableViewAutomaticDimension;
        tbView.estimatedRowHeight = 50;
        tbView.backgroundColor = [UIColor clearColor];
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        [self addSubview:tbView];
        [tbView registerCellNib:@"EMORotayHistoryCell"];
        _tbView = tbView;
        
        NSArray *titles = @[@"时间",@"抽取获得",@"礼物数量"];
        for (int i=0; i<3; i++) {
            UILabel *label = [UILabel labelWithText:titles[i] font:PFSCMedium(14) textColor:@"#141414" textAlignment:0];
            if (i==0) {
                label.textAlignment = 0;
            }else if (i==1){
                label.textAlignment = NSTextAlignmentCenter;
            }else{
                label.textAlignment = NSTextAlignmentRight;
            }
            [self addSubview:label];
            
            [label mas_makeConstraints:^(MASConstraintMaker *make) {
                make.height.mas_equalTo(16);
                make.top.mas_equalTo(59);
                if (i==0) {
                    make.left.mas_equalTo(20);
                }else if (i==1){
                    make.centerX.mas_equalTo(0);
                }else{
                    make.right.mas_equalTo(-17);
                }
            }];
        }
        
        [tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.bottom.mas_equalTo(-15);
            make.top.mas_equalTo(90);
        }];
        
        
        
        [self requestHistoryLottery];
        
    }
    return self;
}


- (void)requestHistoryLottery{
    [EMONetWork emo_get:api_egg_history param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            self.dataArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            
            [self.tbView reloadData];
            
            if (response.data[@"today_in_coin"]) {
                self.tadayXHLab.text = IntToString([response.data[@"today_in_coin"] integerValue]);
            }
            if (response.data[@"today_out_coin"]) {
                self.tadayCCLab.text = IntToString([response.data[@"today_out_coin"] integerValue]);
            }
            if (response.data[@"today_per"]) {
                self.tadayBLLab.text = FORMAT(@"%zd%@",[response.data[@"today_per"] integerValue],@"%");
            }
            
        }
    }];
}


- (void)closeAction{
    [self dismiss];
}


- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMORotayHistoryCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMORotayHistoryCell" forIndexPath:indexPath];
    
    [cell cellDataObj:self.dataArr[indexPath.row]];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

@end
