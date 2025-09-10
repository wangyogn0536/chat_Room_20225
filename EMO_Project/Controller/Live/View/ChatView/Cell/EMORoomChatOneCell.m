//
//  EMORoomChatOneCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/13.
//

#import "EMORoomChatOneCell.h"

@interface EMORoomChatOneCell ()

@property (weak, nonatomic) IBOutlet UILabel *titleLab;


@end

@implementation EMORoomChatOneCell

- (void)cellDataObj:(EMORoomChatModel *)model{
        
    _titleLab.text = model.content;
    
}

@end
