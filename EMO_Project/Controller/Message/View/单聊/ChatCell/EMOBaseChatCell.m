//
//  EMOBaseChatCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseChatCell.h"

@implementation EMOBaseChatCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}


- (UIView *)view{
    if (!_view) {
        _view = [UIView new];
        _view.yy_radius = 7;
        _view.backgroundColor = FCOLOR(@"#8886FF");
        [self.contentView addSubview:_view];
    }
    return _view;
}

- (UILabel *)titleLab{
    if (!_titleLab) {
        _titleLab = [UILabel labelWithText:@"我不想见世面,只想每天见到你~如果你有问题请一定敲我哦，毕竟我喜欢你" font:PFSCMedium(15) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
        _titleLab.numberOfLines = 0;
        [self.view addSubview:_titleLab];
    }
    return _titleLab;
}

- (UIImageView *)avatarView{
    if (!_avatarView) {
        _avatarView = [[UIImageView alloc]init];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 20;
        _avatarView.backgroundColor = UIColor.grayColor;
        _avatarView.userInteractionEnabled = YES;
        [_avatarView addTarget:self action:@selector(avatarSelectAction)];
        [self addSubview:_avatarView];
    }
    return _avatarView;
}

- (UIImageView *)imgView{
    if (!_imgView) {
        _imgView = [[UIImageView alloc]init];
        _imgView.contentMode = 2;
        _imgView.userInteractionEnabled = YES;
        [self.view addSubview:_imgView];
        
        UIActivityIndicatorView *ActivityIndicator = [[UIActivityIndicatorView alloc]initWithActivityIndicatorStyle:UIActivityIndicatorViewStyleGray];
        [_imgView addSubview:ActivityIndicator];
        _activityIndicator = ActivityIndicator;

    }
    return _imgView;
}

- (UILabel *)unRedLab{
    if (!_unRedLab) {
        _unRedLab = [UILabel labelWithText:@"未读" font:PFSCMedium(12) textColor:@"#8886FF" textAlignment:0];
        [self addSubview:_unRedLab];
    }
    return _unRedLab;
}

- (UIButton *)voiceBtn{
    if (!_voiceBtn) {
        _voiceBtn = [UIButton buttonWithImage:@" "];
        [self.view addSubview:_voiceBtn];
    }
    return _voiceBtn;
}

- (UIImageView *)bubblesView{
    if (!_bubblesView) {
        _bubblesView = [[UIImageView alloc]init];
        _bubblesView.userInteractionEnabled = YES;

        [self.view addSubview:_bubblesView];
    }
    return _bubblesView;
}

- (UIImageView *)voiceImg{
    if (!_voiceImg) {
        _voiceImg = [[UIImageView alloc]init];
        _voiceImg.image = IMAGE(@"EMO_mess_15_3");
        [self.view addSubview:_voiceImg];
    }
    return _voiceImg;
}

- (UILabel *)voiceLab{
    if (!_voiceLab) {
        _voiceLab = [UILabel labelWithText:@"16″" font:PFSCBold(14) textColor:@"#ffffff" textAlignment:0];
        [self.view addSubview:_voiceLab];
    }
    return _voiceLab;
}

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = FCOLOR(@"#F7F7F7");
        [[NSNotificationCenter defaultCenter] addObserver:self
                                                 selector:@selector(onUserInfoUpdate:)
                                                     name:RCKitDispatchUserInfoUpdateNotification
                                                   object:nil];

    }
    return self;
}
- (void)onUserInfoUpdate:(NSNotification *)notification{
    
}

- (void)avatarSelectAction{
    
    
    EMOUserDetailController *vc = [[EMOUserDetailController alloc]init];
    vc.user_id = self.userID;
    vc.isChatCom = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
