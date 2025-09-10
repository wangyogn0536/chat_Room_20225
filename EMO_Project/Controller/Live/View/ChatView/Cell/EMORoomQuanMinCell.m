//
//  EMORoomQuanMinCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/15.
//

#import "EMORoomQuanMinCell.h"

@interface EMORoomQuanMinCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;

@property (weak, nonatomic) IBOutlet UILabel *priceLab;

@end

@implementation EMORoomQuanMinCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)cellDataObj:(EMORoomChatModel *)model{
        
    NSDictionary *dict = [model.content mj_JSONObject];
    
    _titleLab.text = FORMAT(@"恭喜 %@ 在全民彩群中",dict[@"nickname"]);
    
    _priceLab.text = FORMAT(@"%zd金币",[dict[@"num"] integerValue]);
        
}



@end
