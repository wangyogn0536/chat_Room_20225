//
//  EMOFamilyPeopleCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/4/6.
//

#import "EMOFamilyPeopleCell.h"

@interface EMOFamilyPeopleCell ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *idLabel;
@property (weak, nonatomic) IBOutlet UIButton *settingBtn;
@property (weak, nonatomic) IBOutlet UIImageView *zuView;
///
@property (nonatomic, strong) YYLabel   * labelView;
/// <#statements#>
@property (nonatomic, strong) EMOFamilyUserModel   * model;

@end

@implementation EMOFamilyPeopleCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    _labelView = [YYLabel new];
    [self.contentView addSubview:_labelView];
    
    [_labelView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(_avatarView.mas_right).offset(10);
        make.centerY.mas_equalTo(0);
        make.height.mas_equalTo(16);
    }];
}

- (IBAction)settingActionClick:(UIButton *)sender {
    
    @weakify(self)
    EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:@[@"请出家族"] cancelTitle:@"取消" selectedBlock:^(NSString *title) {
        
        @strongify(self)
        [self removeGuildUserRequest];
        
    } cancelBlock:^{ }];
    optionsView.color = FCOLOR(@"#FD5252");
    [RootVC.view addSubview:optionsView];
    
}

- (void)removeGuildUserRequest{
    WS(weakSelf);
    NSDictionary *dict = @{api_version:@"1001",@"user_id":@(self.model.familyUserId),@"guild_id":@(self.guild_id)};
    [EMONetWork emo_post:api_remove_guild_user param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            if (weakSelf.remoGuildUserSuccessBlock) {
                weakSelf.remoGuildUserSuccessBlock();
            }
            
        }
    }];
    
}

- (void)cellDataObj:(EMOFamilyUserModel *)model{
    _model = model;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:@""];
    _nameLab.text = model.nickname;
    _idLabel.text = IntToString(model.familyUserId);
    _labelView.attributedText = [self setMedalAttribute];
    
    _zuView.hidden = self.user_id == model.familyUserId? NO:YES;
    
//    _settingBtn.hidden = USER.info.user_id == model.familyUserId? NO:YES;
    _settingBtn.hidden = YES;

    if (USER.info.user_id == model.familyUserId) {
        if (self.user_id == model.familyUserId) {
            _settingBtn.hidden = YES;
        }

    }
    
}

- (NSAttributedString*)setMedalAttribute
{
    NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc]initWithString:@""];

    if (self.model.sex > 0) {
        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
            UIImageView * view = [[UIImageView alloc]init];
            view.size = SIZE(16, 16);
            view.image = self.model.sex == 1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
            view;
        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(18, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
        [attribute appendAttributedString:obj];
        [attribute appendString:@" "];
    }

//    if (self.model.img.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UIImageView * view = [[UIImageView alloc]init];
//            view.size = CGSizeMake(36, 16);
//            [view setImageURL:[NSURL URLWithString:self.model.img]];
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(36, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }

//    if (self.model.noble_img.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UIImageView * view = [[UIImageView alloc]init];
//            view.size = CGSizeMake(38, 16);
//            [view setImageURL:[NSURL URLWithString:self.model.noble_img]];
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(38, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }
//
//    if (self.model.sound.length > 0) {
//        NSMutableAttributedString * obj = [NSMutableAttributedString attachmentStringWithContent:({
//            UILabel * view = [UILabel labelWithText:self.model.sound font:PFSCMedium(9) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
//            view.yy_radius = 8;
//            view.backgroundColor = [EMOAPPTool sound_color:self.model.sex];
//            view.size = CGSizeMake(38, 16);
//            view;
//        }) contentMode:UIViewContentModeLeft attachmentSize:SIZE(38, 16) alignToFont:PFSCRegular(16) alignment:YYTextVerticalAlignmentCenter];
//        [attribute appendAttributedString:obj];
//        [attribute appendString:@" "];
//    }

    return attribute;
}



@end
