//
//  EMOWalletDetailCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOWalletDetailCell.h"

@implementation EMOWalletDetailCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)cellDataObj:(EMOWalletDetailModel *)model{
    
    self.nameLab.text = model.desc;

    if (self.charmEvent == 1) {
        self.peiceLab.textColor = FCOLOR(@"#141414");

        self.typeLab.text = @"提现";
        self.nameLab.text = @"提现";
        self.peiceLab.text = FORMAT(@"-%zd魅力值",[model.amount integerValue] * 10);

    }else if (self.charmEvent == 0){
        self.peiceLab.textColor = FCOLOR(@"#8886FF");
        self.peiceLab.text = FORMAT(@"+%@魅力值",model.num);

        self.typeLab.text = @"收入";
    }else{
        self.peiceLab.textColor = FCOLOR(@"#141414");

        self.typeLab.text = @"兑换";
        self.peiceLab.text = FORMAT(@"-%@魅力值",model.num);
    }
    self.timeLab.text = model.created_at;
    
}


- (void)setModel:(EMOWalletDetailModel *)model{
    
    self.timeLab.text = model.created_at;
    self.nameLab.text = model.desc;
    
    if (self.event == 2) {
        self.nameLab.text = @"金币充值";
        self.typeLab.text = @"充值";
        self.peiceLab.textColor = FCOLOR(@"#8886FF");
        self.peiceLab.text = FORMAT(@"+%@金币",model.num);
        self.timeLab.text = model.pay_time;

    }else if (self.event == 1) {
        
        self.peiceLab.textColor = FCOLOR(@"#141414");
        self.peiceLab.text = FORMAT(@"-%@金币",model.num);
    }else{
        self.peiceLab.textColor = FCOLOR(@"#8886FF");
        self.peiceLab.text = FORMAT(@"+%@金币",model.num);
        self.typeLab.text = @"收入";
    }


}


@end
