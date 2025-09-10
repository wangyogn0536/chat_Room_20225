//
//  EMOSuperRoundResultView.m
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOSuperRoundResultView.h"
#import "EMOSuperRoundResultCell.h"
#import "EMOSuperRoundResultOneCell.h"

@interface EMOSuperRoundResultView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * totlaPriceLab;

@end
@implementation EMOSuperRoundResultView

- (instancetype)initResult:(NSMutableArray *)result totlaPrice:(NSInteger)totlaPrice
{
    self = [super init];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        
        self.backgroundColor = RGBS(0x000000, 0.85);
        self.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H);

        self.dataArr = result;

        CGFloat item_w = 0;
        CGFloat item_h = 0;
        CGFloat collect_h = 0;
        CGFloat collect_w = 0;

        if (result.count == 1) {
            
            item_w = KSCREEN_W;
            item_h = KSCREEN_W + 65;
            collect_h = KSCREEN_W + 65;
            collect_w = KSCREEN_W;
            
        }else if(result.count == 2){
            
            item_w = 80;
            item_h = 120;
            collect_h = 121;
            collect_w = 171;
            
        }else{
            
            item_w = 80;
            item_h = 120;
            collect_w = 261;

            if (result.count < 4) {
                collect_h = 121;
            }else if (result.count > 3 && result.count < 7){
                collect_h = 251;
            }else{
                collect_h = 381;
            }
            
        }
        
        SVGAPlayer *player = [[SVGAPlayer alloc]init];
        player.userInteractionEnabled = NO;
        player.loops = 0;
        player.contentMode = 2;
        player.clearsAfterStop = NO;
        [self addSubview:player];
        
        [player mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.top.right.mas_equalTo(0);
            make.bottom.mas_equalTo(-kTabBottomHeight);
        }];
        
        [[SVGAParser new] parseWithNamed:@"EMO_gift_background" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
            if (videoItem) {
                
                player.videoItem = videoItem;
                [player startAnimation];
            }
        } failureBlock:^(NSError * _Nonnull error) { }];
        

        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(item_w, item_h);
        layout.minimumLineSpacing = 10;
        layout.minimumInteritemSpacing = 10;
        
        UICollectionView *collectView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collectView.delegate = self;
        collectView.dataSource = self;
        collectView.backgroundColor = UIColor.clearColor;
        collectView.showsVerticalScrollIndicator = NO;
        collectView.showsHorizontalScrollIndicator = NO;
        [self addSubview:collectView];
        [collectView registerNib:[UINib nibWithNibName:@"EMOSuperRoundResultCell" bundle:nil] forCellWithReuseIdentifier:@"EMOSuperRoundResultCell"];
        [collectView registerNib:[UINib nibWithNibName:@"EMOSuperRoundResultOneCell" bundle:nil] forCellWithReuseIdentifier:@"EMOSuperRoundResultOneCell"];
        
        [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(collect_w, collect_h));
            make.centerY.mas_equalTo(-kTabBottomHeight - 40);
        }];
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"EMO_chou_pan_22"];
        [closeBtn addTarget:self action:@selector(closeAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:closeBtn];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(55);
            make.top.mas_equalTo(collectView.mas_bottom).offset(60);
        }];
        
        UIButton *submitBtn = [UIButton buttonWithImage:@"EMO_chou_pan_21"];
        [submitBtn addTarget:self action:@selector(buttonAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:submitBtn];
        
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(-55);
            make.top.mas_equalTo(collectView.mas_bottom).offset(60);
        }];
        
        [collectView reloadData];
        
        _totlaPriceLab = [UILabel labelWithText:FORMAT(@"共计%zd金币",totlaPrice) font:PFSCBold(11) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        [self addSubview:_totlaPriceLab];
        
        [_totlaPriceLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(collectView.mas_bottom).offset(30);
            make.centerX.mas_equalTo(0);
        }];
    }
    return self;
}

- (void)closeAction{
    [self dismiss];
}

- (void)buttonAction{
    [self dismiss];

    if (self.onceAgainBlock) {
        self.onceAgainBlock();
    }
}

- (CGFloat)collectViewHeight:(NSInteger)count itemH:(CGFloat)item_h{
    
    if (count < 5) {
        return item_h + 20;
    }else if (count > 4 && count < 9){
        return item_h*2 + 20;
    }else{
        return item_h*3 + 10;
    }
    
}

- (CGFloat)collectViewWidth:(NSInteger)count itemW:(CGFloat)item_w interitemSpacing:(CGFloat)spacing{
    if (count < 5) {
        return item_w * count + spacing * (count - 1);
    }
    
    return item_w * 4 + spacing * 3;
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    if (self.dataArr.count == 1) {
        
        EMOSuperRoundResultOneCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOSuperRoundResultOneCell" forIndexPath:indexPath];
        
        cell.model = self.dataArr[indexPath.row];
        
        return cell;
        
    }
    EMOSuperRoundResultCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOSuperRoundResultCell" forIndexPath:indexPath];
    
    cell.model = self.dataArr[indexPath.row];
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}


@end
