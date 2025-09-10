//
//  EMOMainWalletCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/23.
//

#import "EMOMainWalletCell.h"

@interface EMOMainWalletCell ()

@property (weak, nonatomic) IBOutlet UILabel *goldLab;
@property (weak, nonatomic) IBOutlet UILabel *priceLab;
@property (weak, nonatomic) IBOutlet UIView *bgView;


@end

@implementation EMOMainWalletCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.bgView.cornerRadius=10;
    self.bgView.borderColor=FCOLOR(@"#D6D6D6");
    self.bgView.borderWidth=.5;
}

- (void)setDict:(NSDictionary *)dict{
    
    _goldLab.text = FORMAT(@"%@枚金币",dict[@"num"]);

    _priceLab.text = FORMAT(@"￥%@",dict[@"price"]);
    
}

- (void)setIsCellSelect:(BOOL)isCellSelect{
    
    [self.bgView setBackgroundColor:isCellSelect?FCOLOR(@"#916BFE"):FCOLOR(@"#ffffff")];
    self.bgView.borderColor=isCellSelect?FCOLOR(@"#916BFE"):FCOLOR(@"#D6D6D6");

    _goldLab.textColor =isCellSelect? FCOLOR(@"#333333"):FCOLOR(@"#999999");
    _priceLab.textColor = isCellSelect?FCOLOR(@"#333333"):FCOLOR(@"#999999");

}

@end
