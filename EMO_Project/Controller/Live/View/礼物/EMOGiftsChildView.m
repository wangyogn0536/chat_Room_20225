//
//  EMOGiftsChildView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOGiftsChildView.h"
#import "EMORoomGiftsItemCell.h"
#import "EMORoomGiftsViewFlowLayout.h"

@interface EMOGiftsChildView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic,strong) UICollectionView * collectionView;
/** <#statements#>  */
@property (nonatomic, strong) UIPageControl   * pageControl;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

@end

@implementation EMOGiftsChildView

#pragma mark - JXPagingViewListViewDelegate
- (UIScrollView *)listScrollView {
    return self.collectionView;
}

- (void)listViewDidScrollCallback:(void (^)(UIScrollView *))callback {
    self.scrollCallback = callback;
}

- (UIView *)listView {
    return self;
}

- (void)scrollViewDidScroll:(UIScrollView *)scrollView {
    if (self.scrollCallback) {
        self.scrollCallback(scrollView);
    }
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        EMORoomGiftsViewFlowLayout *layout = [[EMORoomGiftsViewFlowLayout alloc] initWithRowCount:2 itemCountPerRow:4];
        [layout setColumnSpacing:0 rowSpacing:0 edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0)];
        layout.minimumInteritemSpacing = 0;
        layout.minimumLineSpacing = 0;
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        layout.itemSize = SIZE(KSCREEN_W/4, 110);
        layout.scrollDirection = 0;

        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, 220) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.pagingEnabled = YES;
        _collectionView.bounces = YES;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerNib:[UINib nibWithNibName:@"EMORoomGiftsItemCell" bundle:nil] forCellWithReuseIdentifier:@"EMORoomGiftsItemCell"];
    }
    return _collectionView;
}

- (UIPageControl *)pageControl{
    if (!_pageControl) {
        _pageControl = [[UIPageControl alloc]init];
        _pageControl.currentPageIndicatorTintColor = UIColor.whiteColor;
        _pageControl.pageIndicatorTintColor        = UIColor.grayColor;
        [self addSubview:_pageControl];
    }
    return _pageControl;
}


- (instancetype)init
{
    self = [super init];
    if (self) {
                
        self.selectIndex = -1;
        
        [self addSubview:self.collectionView];
        
        [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.mas_equalTo(0);
            make.height.mas_equalTo(220);
        }];
        
        [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.collectionView.mas_bottom);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(20);
        }];

    }
    return self;
}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMORoomGiftsItemCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMORoomGiftsItemCell" forIndexPath:indexPath];

    if (self.selectIndex == indexPath.row) {
        cell.view.yy_borderColor = FCOLOR(@"#8A94FF");
    }else{
        cell.view.yy_borderColor = UIColor.clearColor;
    }
    
    cell.giftType = self.giftType;
    cell.model = self.dataArr[indexPath.row];
    
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArr.count;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    EMOGiftModel *model = self.dataArr[indexPath.row];
    if (model.id == 0) {
        return;
    }
    
    
    self.selectIndex = indexPath.row;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
        
        EMOGiftModel *model = self.dataArr[indexPath.row];
        
        [self.delegate _viewSelect:model index:0];
        
    }
    
    [collectionView reloadData];

}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    if (scrollView == self.collectionView) {
        
        CGFloat doublePage = scrollView.contentOffset.x/KSCREEN_W;
        
        int intPage = (int)(doublePage +0.5);

        //设置页码
        self.pageControl.currentPage= intPage;
                
    }
}

- (void)listWillAppear{
    
    if (self.dataArr.count == 0) {
        if (self.giftType != EMORoomGiftBox){
            
            [self getGiftsRequest:^(NSInteger index) {
                
            }];
        }
    }else{
        [self changeGiftCount];
    }
    
}

- (void)listDidDisappear{
    
    self.selectIndex = -1;
    [self.collectionView reloadData];
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
                
        [self.delegate _viewSelect:nil index:0];
        
    }
}

- (void)getGiftsRequest:(void(^)(NSInteger index))successBlock{
    
    NSString *apiStr;
    NSMutableDictionary *dict = @{}.mutableCopy;
    
    if (self.giftType == EMORoomGiftDefault) {
        
        apiStr = api_room_gift_list;
        
    }else if (self.giftType == EMORoomGiftBox){
        
        apiStr = api_user_backpack;
        
    }else if (self.giftType == EMORoomGiftBlindBox){
        
        apiStr = api_manghe_list;
    }
    WS(weakSelf);
    [EMONetWork emo_get:apiStr param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&response.data){

            [weakSelf.dataArr removeAllObjects];
            
            NSArray *datas;
            if (weakSelf.giftType == EMORoomGiftBox)
            {
                datas = [EMOGiftModel mj_objectArrayWithKeyValuesArray:response.data[@"list"]];
            }else
            {
                datas = [EMOGiftModel mj_objectArrayWithKeyValuesArray:response.data];
            }
            
            [weakSelf.dataArr addObjectsFromArray:datas];

            weakSelf.pageControl.numberOfPages = ceil(datas.count / 8.0);
            
            if (weakSelf.giftType == EMORoomGiftBox){
                
                NSInteger total = [response.data[@"total"] integerValue];

                if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_viewSelect:obj:index:)]) {
                    [weakSelf.delegate _viewSelect:weakSelf obj:datas index:total];
                }
                
                if (weakSelf.boxTotlaPriceBlock) {
                    weakSelf.boxTotlaPriceBlock(total);
                }
                if (weakSelf.selectIndex >= weakSelf.dataArr.count) {
                    weakSelf.selectIndex = -1;
                    
                    if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
            
                        [weakSelf.delegate _viewSelect:nil index:0];
            
                    }
                }
                
                if (weakSelf.selectIndex > -1) {
                    
                    if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
                        
                        EMOGiftModel *model = weakSelf.dataArr[weakSelf.selectIndex];
                        [weakSelf.delegate _viewSelect:model index:0];
                        
                    }
                }
                
            }
//            else if (self.giftType == EMORoomGiftBlindBox){
//
//                [USERDEFAULTS setValue:response.data[@"rule"] forKey:EMO_MangHe_Rule];
//                [USERDEFAULTS synchronize];
//
//            }
            
            if (weakSelf.giftType == EMORoomGiftDefault){
                
                for (EMOGiftModel *model in weakSelf.dataArr) {
                    if ([model.name containsString:@"盲盒"] && model.rule != nil) {
                        NSString *ruleStr = model.rule;
                        [USERDEFAULTS setValue:ruleStr forKey:EMO_MangHe_Rule];
                        [USERDEFAULTS synchronize];
                        
                        continue;
                    }
                }
            }
            
            [weakSelf changeGiftCount];
            
            [weakSelf.collectionView reloadData];
        }
        
        if (weakSelf.giftType == EMORoomGiftBox){
            
            if (successBlock) {
                successBlock(response.isSucc);
            }
        }
        
    }];
    
}

- (void)changeGiftCount{
    
    if (self.dataArr.count % 4 > 0) {
        NSInteger count = 4 - self.dataArr.count%4;
        for (int i=0; i<count; i++) {
            [self.dataArr addObject:EMOGiftModel.new];
        }
    }
    
}

- (void)refreshBoxGifts:(void(^)(NSInteger index))successBlock{
    
    [self getGiftsRequest:^(NSInteger index) {
        successBlock(index);
    }];
    
}

@end
