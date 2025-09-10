//
//  EMOMainCharmPriceCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOMainCharmPriceCell.h"

@interface EMOMainCharmPriceCell ()

@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;


@end

@implementation EMOMainCharmPriceCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setDict:(NSDictionary *)dict{
    
    _detailLab.text = dict[@"num"];
    _priceLab.text = FORMAT(@"￥%@",dict[@"price"]);
    
}

- (void)setIsCellSelect:(BOOL)isCellSelect{
    
    _imgView.hidden = !isCellSelect;
    
}

@end
