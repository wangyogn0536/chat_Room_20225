//
//  EMOMineFamilyCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/13.
//

#import "EMOMineFamilyCell.h"
#import "EMOFamilyPeopleVC.h"
#import "EMOMineFamilyPeopleCell.h"

@interface EMOMineFamilyCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (weak, nonatomic) IBOutlet UILabel *peopleLab;
@property (weak, nonatomic) IBOutlet UICollectionView *collectView;
@property (weak, nonatomic) IBOutlet UIView *view2;
/// <#statements#>
@property (nonatomic, strong) YYLabel   * labelView;

@end

@implementation EMOMineFamilyCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = UIColor.clearColor;
    _collectView.backgroundColor = UIColor.whiteColor;
    _collectView.delegate = self;
    _collectView.dataSource = self;
    _collectView.contentInset = UIEdgeInsetsMake(0, 15, 0, 15);
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.minimumInteritemSpacing = 8;
    layout.itemSize = SIZE(60, 80);

    _collectView.collectionViewLayout = layout;
    
    [_collectView registerClass:[EMOMineFamilyPeopleCell class] forCellWithReuseIdentifier:@"EMOMineFamilyPeopleCell"];

}

- (void)userClickAction{
    
    if (self.dataArr.count > 0) {
//        EMOFamilyUserModel *model = self.dataArr[0];
        
        EMOUserDetailController *vc = EMOUserDetailController.new;
        vc.user_id = self.fModel.user_id;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    }
    
}
- (IBAction)familyPeopleAction:(UIButton *)sender {

    NSInteger user_id = 0;
    if (self.dataArr.count > 0) {
        EMOFamilyUserModel *model = self.dataArr[0];
        user_id = model.user_id;
    }
    
    EMOFamilyPeopleVC *vc = EMOFamilyPeopleVC.new;
    vc.guild_id = self.fModel.familyId;
    vc.user_id = self.fModel.user_id;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}


- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMineFamilyPeopleCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMineFamilyPeopleCell" forIndexPath:indexPath];
    
    EMOFamilyUserModel *model = self.dataArr[indexPath.row];
    
    cell.sd_indexPath=indexPath;
    cell.model=model;
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOFamilyUserModel *model = self.dataArr[indexPath.row];
    
    EMOUserDetailController *vc = EMOUserDetailController.new;
    vc.user_id = model.familyUserId;
    vc.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}


- (void)setDataArr:(NSMutableArray *)dataArr{
    _dataArr = dataArr;
    [_collectView reloadData];
}

- (void)setNumber:(NSInteger)number{
 
    _peopleLab.text = FORMAT(@"%zd人",number);

}

//- (NSAttributedString*)setMedalAttribute
//{
//    NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc]initWithString:@""];
//
//    if (self.fModel.sex > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UIImageView * view = [[UIImageView alloc]init];
//            view.size = SIZE(16, 16);
//            view.image = self.fModel.sex == 1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(18, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }
//
//    if (self.fModel.medal_url.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UIImageView * view = [[UIImageView alloc]init];
//            view.size = CGSizeMake(36, 16);
//            [view setImageURL:[NSURL URLWithString:self.fModel.medal_url]];
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(36, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }
//
//    if (self.fModel.noble_img.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UIImageView * view = [[UIImageView alloc]init];
//            view.size = CGSizeMake(38, 16);
//            [view setImageURL:[NSURL URLWithString:self.fModel.noble_img]];
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(38, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }
//
//    if (self.fModel.sound.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UILabel * view = [UILabel labelWithText:self.fModel.sound font:PFSCMedium(9) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
//            view.yy_radius = 8;
//            view.backgroundColor = [EMOAPPTool sound_color:self.model.sex];
//            view.size = CGSizeMake(38, 16);
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(38, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }
//
//    return attribute;
//}


@end
