//
//  EMOGiftController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOGiftController.h"
#import "EMORoomGiftsViewFlowLayout.h"
#import "EMOGiftCollectCell.h"

@interface EMOGiftController ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic,strong) UICollectionView * collectionView;
/** <#statements#>  */
@property (nonatomic, strong) UIPageControl   * pageControl;



@end

@implementation EMOGiftController

- (UIView *)listView {
    return self.view;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        EMORoomGiftsViewFlowLayout *layout = [[EMORoomGiftsViewFlowLayout alloc] initWithRowCount:3 itemCountPerRow:4];
        [layout setColumnSpacing:0 rowSpacing:0 edgeInsets:UIEdgeInsetsMake(0, 0, 0, 0)];
        layout.minimumLineSpacing = 0; // 行间距
        layout.minimumInteritemSpacing = 13; //
        layout.itemSize = SIZE(KSCREEN_W/4, 64);
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 15, KSCREEN_W, 225) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.pagingEnabled = YES;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.clearColor;
        [_collectionView registerNib:[UINib nibWithNibName:@"EMOGiftCollectCell" bundle:nil] forCellWithReuseIdentifier:@"EMOGiftCollectCell"];
    }
    return _collectionView;
}

- (UIPageControl *)pageControl{
    if (!_pageControl) {
        _pageControl = [[UIPageControl alloc]init];
        _pageControl.currentPageIndicatorTintColor = FCOLOR(@"#94A8FF");
        _pageControl.pageIndicatorTintColor        = FCOLOR(@"#CBCBCB");
    }
    return _pageControl;
}


- (void)viewDidLoad {
    [super viewDidLoad];

    
    [self.view addSubview:self.pageControl];

    [self.view addSubview:self.collectionView];
    
    [self.pageControl mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.collectionView.mas_bottom).offset(5);
        make.centerX.mas_equalTo(0);
        make.height.mas_equalTo(20);
    }];


}

- (void)setModel:(EMOEmojiModel *)model{
    
    _model = model;
    
    if (model.emoji.count > 0) {
                        
        if (model.emoji.count % 4 > 0) {
            NSInteger count = 4 - self.dataArr.count%4;
            for (int i=0; i<count; i++) {
                [model.emoji addObject:EMOEmojiList.new];
            }
        }
        
    }
    
    [_collectionView reloadData];
    
    self.pageControl.numberOfPages = ceil(_model.emoji.count / 12.0);

}

- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOGiftCollectCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOGiftCollectCell" forIndexPath:indexPath];

    EMOEmojiList *list = _model.emoji[indexPath.row];
    
    [cell.imgView emo_AFImage:list.static_url placehoderImage:@" "];
    
    return cell;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return _model.emoji.count;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOEmojiList *list = _model.emoji[indexPath.row];
    
    if (list.static_url == nil) {
        return;
    }
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_controllerSelect:index:)]) {
        
        NSString *resultUrl = @"";
        
        if (list.is_game) {
            
            NSInteger result_index = arc4random() % list.game_img_url.count;
            NSDictionary *resultDic = list.game_img_url[result_index];
            resultUrl = resultDic[@"src"];
            
        }
        NSDictionary *dict = @{
            @"gifUrl":KIFISNULL(list.animation_url),
            @"is_game":@(list.is_game),
            @"resultUrl":KIFISNULL(resultUrl)
        };
        
        [self.delegate _controllerSelect:dict index:0];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView{
    if (scrollView == self.collectionView) {
        
        CGFloat doublePage = scrollView.contentOffset.x/KSCREEN_W;
        
        int intPage = (int)(doublePage +0.5);

        //设置页码
        self.pageControl.currentPage= intPage;
        
        NSLog(@"------------- %d -----------%f",intPage,doublePage);
        
    }
}


@end
