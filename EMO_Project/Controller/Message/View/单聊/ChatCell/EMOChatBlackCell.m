//
//  EMOChatBlackCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/1.
//

#import "EMOChatBlackCell.h"

@interface EMOChatBlackCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;


@end

@implementation EMOChatBlackCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    self.backgroundColor = FCOLOR(@"#F7F7F7");

}

- (void)cellDataObj:(EMOChatModel *)model{
    
    if (model.type == 1) {
        self.titleLab.text = @"您已被对方拉黑，无法对Ta发送消息";
    }else if (model.type == 2){
        self.titleLab.text = @"已达到陌生人消息限制，相互关注成位好友才可以畅聊无限哦~";
    }
    
}
@end
