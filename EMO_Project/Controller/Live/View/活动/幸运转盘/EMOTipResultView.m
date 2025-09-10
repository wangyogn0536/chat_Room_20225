//
//  EMOTipResultView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOTipResultView.h"
#import "EMOSuperRoundResultCell.h"
#import "EMOSuperRoundResultOneCell.h"
@interface EMOTipResultView ()<UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * totlaPriceLab;

@end

@implementation EMOTipResultView

- (instancetype)initResult:(NSMutableArray *)result
{
    self = [super init];
    if (self) {
                
        NSString * imgBkStr;
        NSString * btnBkStr;
        BOOL selected=![EMOAPPTool voiceShow];
        if ([EMOAPPTool.shared.gameStr isEqualToString:@"wzdg"])
        {
            imgBkStr=@"myjlbigbk";
            btnBkStr=@"myjlbigljlq";
            if (selected)
            {
                [EMOAPPTool.shared playAudioWithPath:@"sgzpdajiang" type:@".wav"];
            }
        }else if ([EMOAPPTool.shared.gameStr isEqualToString:@"plp"])
        {
            imgBkStr=@"mycbbigbk";//大奖背景图
            btnBkStr=@"mycbbigljlq";
            if (selected)
            {
                [EMOAPPTool.shared playAudioWithPath:@"hezidajiang" type:@".mp3"];
            }
        }else
        {
            imgBkStr=@"myxypbigbk";
            btnBkStr=@"myxypbigljlq";
            if (selected)
            {
                [EMOAPPTool.shared playAudioWithPath:@"hezidajiang" type:@".mp3"];
            }
        }

        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        
        self.backgroundColor = RGBS(0x000000, 0.2);
        self.frame = FRAME(0, 0, KSCREEN_W, KSCREEN_H);

        WS(weakSelf);
        [self addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf dismiss];
        }];
        self.dataArr = result;

        UIImageView *imgView = [[UIImageView alloc]initWithImage:IMAGE(imgBkStr)];
        imgView.contentMode = 0;
        [self addSubview:imgView];

        CGFloat item_w = 0;
        CGFloat item_h = 0;
        CGFloat collect_h = 0;
        CGFloat collect_w = 0;

        if (result.count == 1) {
            
            item_w = KSCREEN_W/2;
            item_h = KSCREEN_W/2;
            collect_h = KSCREEN_W/2;
            collect_w = KSCREEN_W/2;
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerX.mas_equalTo(0);
                make.size.mas_equalTo(SIZE(KSCREEN_W, 320));
                make.centerY.mas_equalTo(0);
            }];

        }else if(result.count == 2){
            
            item_w = 80;
            item_h = 120;
            collect_h = 121;
            collect_w = 171;
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerX.mas_equalTo(0);
                make.size.mas_equalTo(SIZE(KSCREEN_W, 260));
                make.centerY.mas_equalTo(0);
            }];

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
            [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerX.mas_equalTo(0);
                make.size.mas_equalTo(SIZE(KSCREEN_W, collect_h+140));
                make.centerY.mas_equalTo(0);
            }];
        }
            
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
        [imgView addSubview:collectView];
        [collectView registerNib:[UINib nibWithNibName:@"EMOSuperRoundResultCell" bundle:nil] forCellWithReuseIdentifier:@"EMOSuperRoundResultCell"];
        [collectView registerNib:[UINib nibWithNibName:@"EMOSuperRoundResultOneCell" bundle:nil] forCellWithReuseIdentifier:@"EMOSuperRoundResultOneCell"];
        
        [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.size.mas_equalTo(SIZE(collect_w, collect_h));
            make.top.mas_equalTo(60);
        }];

        
        UIButton *submitBtn = [UIButton buttonWithImage:btnBkStr];

        [submitBtn addTarget:self action:@selector(buttonAction) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:submitBtn];

        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(collectView.mas_bottom).offset(60);
        }];
        
        [collectView reloadData];
        
    }
    return self;
}
- (void)buttonAction{
    [self dismiss];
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
