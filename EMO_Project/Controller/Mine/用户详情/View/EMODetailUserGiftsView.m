//
//  EMODetailUserGiftsView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMODetailUserGiftsView.h"
#import "EMOMineGiftListCell.h"

@interface EMODetailUserGiftsView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/* table view **/
@property (nonatomic, strong) UICollectionView   * collectView;

@property (nonatomic, strong) UILabel   * numLab;

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);

@end

@implementation EMODetailUserGiftsView

- (UIView *)listView {
    return self;
}

#pragma mark - JXPagingViewListViewDelegate
- (UIScrollView *)listScrollView {
    return self.collectView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))callback {
    self.scrollCallback = callback;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}


- (instancetype)init
{
    self = [super init];
    if (self) {
        
        UILabel *titleLab = [UILabel labelWithText:@"TA收到的礼物" font:PFSCBold(15) textColor:@"#141414" textAlignment:0];
        [self addSubview:titleLab];
        
        _numLab = [UILabel labelWithText:@"(423)" font:PFSCBold(15) textColor:@"#929292" textAlignment:0];
        [self addSubview:_numLab];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE((KSCREEN_W-6)/4, 105);
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        
        _collectView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectView.delegate = self;
        _collectView.dataSource = self;
        _collectView.backgroundColor = UIColor.whiteColor;
        _collectView.contentInset = UIEdgeInsetsMake(0, 0, kTabBarHeight + 20, 0);
        [self addSubview:_collectView];
        [_collectView registerNib:[UINib nibWithNibName:@"EMOMineGiftListCell" bundle:nil] forCellWithReuseIdentifier:@"EMOMineGiftListCell"];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(15);
            make.height.mas_equalTo(19);
            make.left.mas_equalTo(15);
            make.width.mas_equalTo(100);
        }];
        
        [_numLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(115);
            make.top.mas_equalTo(15);
            make.width.mas_equalTo(60);
            make.height.mas_equalTo(19);
        }];
        
        [_collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.bottom.mas_equalTo(-3);
            make.left.bottom.mas_equalTo(3);
            make.top.mas_equalTo(titleLab.mas_bottom).offset(13);
        }];
    
        
    }
    return self;
}

- (void)listWillAppear{
    
    [self requestUserGiftList];
    
}


- (void)requestUserGiftList{
    WS(weakSelf);
    NSDictionary *dict = @{@"user_id":@(_user_id)};
    [EMONetWork emo_get:api_user_gift_wall_info param:dict succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSArray *datas = [EMOUserGiftModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            weakSelf.numLab.text = FORMAT(@"(%zd)",[response.data[@"total_num"] integerValue]);

            if (weakSelf.page == 1) {
                [weakSelf.dataArr removeAllObjects];
            }
            
            [weakSelf.collectView.mj_footer endRefreshing];
            
            if (datas.count == 0) {
                [weakSelf.collectView.mj_footer endRefreshingWithNoMoreData];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];
            
        }else{
            
            [weakSelf.collectView.mj_footer endRefreshing];

        }
                
        [weakSelf.collectView reloadData];
        
        if (weakSelf.dataArr.count == 0) {
            [weakSelf showEmpty:@"空空如也"];
        }else{
            [weakSelf hiddenEmpty];
        }
        
    }];
    
}



- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMineGiftListCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineGiftListCell" forIndexPath:indexPath];
    
    cell.model = self.dataArr[indexPath.row];
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOUserGiftModel *model = self.dataArr[indexPath.row];
    if (model.msg.length > 0) {
        HUD(model.msg);
    }
    
}


@end
