//
//  EMOAutoresizeLabelFlow.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMOAutoresizeLabelFlow.h"

#import "EMOAutoresizeLabelFlowLayout.h"
#import "EMOAutoresizeLabelFlowCell.h"
#import "EMOAutoresizeLabelFlowConfig.h"

static NSString *const cellId = @"cellId";

@interface EMOAutoresizeLabelFlow () <UICollectionViewDataSource,UICollectionViewDelegate,EMOAutoresizeLabelFlowLayoutDataSource,EMOAutoresizeLabelFlowLayoutDelegate>
@property (nonatomic,strong) UICollectionView *collection;
@property (nonatomic,strong) NSMutableArray   *datasArr;
@property (nonatomic,  copy) selectedHandler  handler;
/** 是否话题  */
@property (nonatomic, assign) BOOL    isTopic;

@end

@implementation EMOAutoresizeLabelFlow

- (instancetype)initWithFrame:(CGRect)frame topic:(BOOL)isTopic selectedHandler:(selectedHandler)handler {
    self = [super initWithFrame:frame];

    if (self) {
        self.backgroundColor = [UIColor clearColor];
        _isTopic = isTopic;
        
        self.handler = handler;
        [self setup];
    }
    return self;
}

- (void)setup {
    EMOAutoresizeLabelFlowLayout *layout = [[EMOAutoresizeLabelFlowLayout alloc]init];
    layout.delegate = self;
    layout.dataSource = self;
    
    self.collection = [[UICollectionView alloc]initWithFrame:self.bounds collectionViewLayout:layout];
    self.collection.backgroundColor = [EMOAutoresizeLabelFlowConfig shareConfig].backgroundColor;
    self.collection.backgroundColor = UIColor.clearColor;
    self.collection.delegate = self;
    self.collection.dataSource = self;
    self.collection.bounces = NO;
    [self.collection registerClass:[EMOAutoresizeLabelFlowCell class] forCellWithReuseIdentifier:cellId];
    [self addSubview:self.collection];
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView {
    return 1;
}

- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.datasArr.count;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath {
    EMOAutoresizeLabelFlowCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:cellId forIndexPath:indexPath];
    
    NSDictionary *dict = self.datasArr[indexPath.item];
    NSInteger channel_id = [dict[@"id"] integerValue];
    
    [cell configCellWithTitle:dict[@"name"]];
    
    if (!_isTopic) {
        
        if (self.selectIndex == channel_id) {
            cell.titleLabel.backgroundColor = FCOLOR(@"#8886FF");
        }else{
            cell.titleLabel.backgroundColor = RGBS(0xffffff, 0.05);
        }
        
    }else{
        
        cell.titleLabel.backgroundColor = FCOLOR(@"#F7F7F7");
        cell.titleLabel.textColor = FCOLOR(@"#343434");
        cell.titleLabel.font = PFSCRegular(12);
        
    }
    
    return cell;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath {
    if (self.handler) {

        NSDictionary *dict = self.datasArr[indexPath.item];

        self.handler(indexPath.item,dict);
        
        NSInteger channel_id = [dict[@"id"] integerValue];

        self.selectIndex = channel_id;
    }
        
    [collectionView reloadData];
}

- (NSString *)titleForLabelAtIndexPath:(NSIndexPath *)indexPath {
    
    NSDictionary *dict = self.datasArr[indexPath.item];
    return dict[@"name"];
}


- (void)layoutFinishWithNumberOfline:(NSInteger)number {

    EMOAutoresizeLabelFlowConfig *config = [EMOAutoresizeLabelFlowConfig shareConfig];
    CGFloat h = config.contentInsets.top+config.contentInsets.bottom+config.itemHeight*number+config.lineSpace*(number-1);
    self.frame = CGRectMake(self.frame.origin.x, self.frame.origin.y, self.frame.size.width, h);
    
    self.collection.frame = CGRectMake(self.frame.origin.x, self.frame.origin.y, self.frame.size.width, h + 60);
    
    if (self.callBackViewHeightBlock) {
        self.callBackViewHeightBlock(h);
    }
    
    self.collection.contentSize = SIZE(KSCREEN_W-30, h);
}

- (void)reloadAllWithTitles:(NSMutableArray *)datas selectID:(NSInteger)ID{
    self.datasArr = [datas mutableCopy];
    
    self.selectIndex = ID;
    
    [self.collection reloadData];
}

@end
