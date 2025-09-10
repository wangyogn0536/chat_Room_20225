//
//  EMOReplyUserCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/15.
//

#import "EMOReplyUserCell.h"

@interface EMOReplyUserCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * contentLab;

@property(nonatomic,strong)UIButton * chatBtn;

@end

@implementation EMOReplyUserCell


- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        
        self.backgroundColor=KClearColor;
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.bgView];

    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.contentLab];
    [self.bgView addSubview:self.chatBtn];
}

-(void)setDataModel:(EMOBaseModel *)dataModel
{

    EMOChatMessageModel *model =(EMOChatMessageModel *)dataModel;
    
    [self.userImgView sd_setImageWithURL:[NSURL URLWithString:model.fromUserInfo.avatar] placeholderImage:DEFAULT_USER_HEADIMG];
    self.contentLab.text=model.content;

    self.bgView.sd_layout
    .leftSpaceToView(self.contentView, 0)
    .rightSpaceToView(self.contentView, 0)
    .topSpaceToView(self.contentView, 10);
    
        

    
    self.userImgView.sd_resetLayout
    .leftSpaceToView(self.bgView, 12)
    .topSpaceToView(self.bgView, 11)
    .heightIs(40)
    .widthIs(40);
    self.userImgView.circle=YES;
    

    self.chatBtn.sd_resetLayout
    .rightSpaceToView(self.bgView, 10)
    .centerYEqualToView(self.userImgView)
    .heightIs(40)
    .widthIs(40);

    [self.chatBtn setHidden:!self.showChat];

    self.contentLab.sd_resetLayout
    .leftSpaceToView(self.userImgView, 7)
    .topSpaceToView(self.bgView, 20)
    .rightSpaceToView(self.chatBtn, 10)
    .autoHeightRatio(0);
    
    [self.bgView setupAutoHeightWithBottomViewsArray:@[self.userImgView,self.contentLab] bottomMargin:11];
    self.bgView.cornerRadius=10;

    [self setupAutoHeightWithBottomView:self.bgView bottomMargin:0];

}


#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView =[UIView new];
        _bgView.backgroundColor=FCOLOR(@"#ECDFCB");

    }
    return _bgView;
}

- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}

- (UILabel *)contentLab
{
    if (!_contentLab)
    {
        _contentLab=[UILabel labelWithFont:PFSCMedium(14) textColor:@"#784500" textAlignment:NSTextAlignmentLeft];
    }
    return _contentLab;
}

- (UIButton *)chatBtn
{
    if (!_chatBtn)
    {
        _chatBtn=[UIButton buttonWithTitle:@"" titleColor:@"#333333" font:PFSCRegular(10)];
        [_chatBtn setImage:IMAGE(@"聊天icon") forState:UIControlStateNormal];
        WS(weakSelf);
        [_chatBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.chatActionBlock)
            {
                weakSelf.chatActionBlock(weakSelf.sd_indexPath);
            }
        }];
    }
    return _chatBtn;
}


@end
