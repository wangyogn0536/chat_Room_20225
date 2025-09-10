//
//  EMOSoundCardView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/15.
//

#import "EMOSoundCardView.h"
#import "EMOSoundStarsCell.h"
#import "EMOSoundStarsCell.h"

@interface EMOSoundCardView ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UICollectionView *collectView;

@property (weak, nonatomic) IBOutlet UILabel *title_1;
@property (weak, nonatomic) IBOutlet UILabel *title_2;
@property (weak, nonatomic) IBOutlet UILabel *title_3;
@property (weak, nonatomic) IBOutlet UILabel *title_4;

@property (weak, nonatomic) IBOutlet UILabel *value_1;
@property (weak, nonatomic) IBOutlet UILabel *value_2;
@property (weak, nonatomic) IBOutlet UILabel *value_3;
@property (weak, nonatomic) IBOutlet UILabel *value_4;

@property (weak, nonatomic) IBOutlet UILabel *number_1;
@property (weak, nonatomic) IBOutlet UILabel *number_2;
@property (weak, nonatomic) IBOutlet UILabel *number_3;
@property (weak, nonatomic) IBOutlet UILabel *number_4;

@property (weak, nonatomic) IBOutlet UIImageView *imgView;

@end

@implementation EMOSoundCardView

- (instancetype)init
{
    self = [[NSBundle mainBundle]loadNibNamed:@"EMOSoundCardView" owner:self options:nil][0];
    
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        
        self.frame = FRAME((KSCREEN_W-320)/2, (KSCREEN_H-500)/2, 320, 500);
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(30, 20);
        layout.scrollDirection = 1;
        layout.minimumLineSpacing = 0;
        layout.minimumInteritemSpacing = 0;
        _collectView.collectionViewLayout = layout;
        _collectView.delegate = self;
        _collectView.dataSource = self;
        [_collectView registerNib:[UINib nibWithNibName:@"EMOSoundStarsCell" bundle:nil] forCellWithReuseIdentifier:@"EMOSoundStarsCell"];
        
        [_avatarView emo_AFImage:USER.info.avatar placehoderImage:@" "];
        
        if (USER.info.sex == 1) { //男
            
            _imgView.image = IMAGE(@"EMO_mine_100");
            _title_1.textColor = FCOLOR(@"#F8A23F");
            _title_2.textColor = FCOLOR(@"#F8A23F");
            _title_3.textColor = FCOLOR(@"#F8A23F");
            _title_4.textColor = FCOLOR(@"#F8A23F");

            _value_1.textColor = FCOLOR(@"#F8A23F");
            _value_2.textColor = FCOLOR(@"#F8A23F");
            _value_3.textColor = FCOLOR(@"#F8A23F");
            _value_4.textColor = FCOLOR(@"#F8A23F");
            
        }else{
            
            _imgView.image = IMAGE(@"EMO_mine_101");
            _title_1.textColor = FCOLOR(@"#322E8D");
            _title_2.textColor = FCOLOR(@"#322E8D");
            _title_3.textColor = FCOLOR(@"#322E8D");
            _title_4.textColor = FCOLOR(@"#322E8D");

            _value_1.textColor = FCOLOR(@"#322E8D");
            _value_2.textColor = FCOLOR(@"#322E8D");
            _value_3.textColor = FCOLOR(@"#322E8D");
            _value_4.textColor = FCOLOR(@"#322E8D");
            
        }
    }
    return self;
}


- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOSoundStarsCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOSoundStarsCell" forIndexPath:indexPath];
    NSArray *datas = _dict[@"pingjia"];

    BOOL isAll = [datas[indexPath.row] boolValue];
    
    cell.imgView.image = USER.info.sex == 1? (isAll? IMAGE(@"EMO_mine_102"):IMAGE(@"EMO_mine_105")) : (isAll? IMAGE(@"EMO_mine_103"):IMAGE(@"EMO_mine_104"));
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (!_dict) {
        return 0;
    }
    
    NSArray *datas = _dict[@"pingjia"];
    return datas.count;
}

- (void)setDict:(NSDictionary *)dict{
    _dict = dict;
    
    _title_1.text = dict[@"z"];
    
    NSArray *titles = dict[@"f"];
    _title_2.text = titles[0];
    _title_3.text = titles[1];
    _title_4.text = titles[2];

    _value_1.text = FORMAT(@"%zd%@",[dict[@"number_z"] integerValue],@"%");
    
    NSArray *values = dict[@"number_f"];
    _value_2.text = FORMAT(@"%zd%@",[values[0] integerValue],@"%");
    _value_3.text = FORMAT(@"%zd%@",[values[1] integerValue],@"%");
    _value_4.text = FORMAT(@"%zd%@",[values[2] integerValue],@"%");

    _number_1.text = dict[@"xindong"];
    _number_2.text = dict[@"shichang"];
    _number_3.text = dict[@"hudong"];
    _number_4.text = dict[@"jiaoyou"];

    [self.collectView reloadData];
}
- (IBAction)buttonAction:(UIButton *)sender {
    
    [self dismiss];
}

@end
