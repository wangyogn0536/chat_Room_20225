//
//  EMOMineHeaderReusableView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOMineHeaderReusableView.h"
#import "EMOMineVisitorsVC.h"
#import "EMOAddressBookVC.h"
//3reerewerwe11
@interface EMOMineHeaderReusableView ()

@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UILabel *nickLab;
@property (weak, nonatomic) IBOutlet UIView *bgView;

@property (weak, nonatomic) IBOutlet UIImageView *idImgView;
@property (weak, nonatomic) IBOutlet UILabel *userIdLab;
@property (weak, nonatomic) IBOutlet UIImageView *cpImgView;

@property (weak, nonatomic) IBOutlet UILabel *visitorLab;
@property (weak, nonatomic) IBOutlet UILabel *followLab;
@property (weak, nonatomic) IBOutlet UILabel *fanLab;

///新增关注
@property (weak, nonatomic) IBOutlet UILabel *visitorCountLab;
///新增粉丝
@property (weak, nonatomic) IBOutlet UILabel *followCountLab;
///新增访客
@property (weak, nonatomic) IBOutlet UILabel *fanCountLab;

@property (weak, nonatomic) IBOutlet UIView *visitorView;

///新增粉丝视图
@property (weak, nonatomic) IBOutlet UIView *followView;
///新增访客视图
@property (weak, nonatomic) IBOutlet UIView *fanView;
@property (weak, nonatomic) IBOutlet UIImageView *guiView;
@property (nonatomic, strong) UIButton   * yinBtn;
@property (nonatomic, strong) UIButton   * editBtn;

@end

@implementation EMOMineHeaderReusableView

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    _visitorView.hidden = YES;
    _followView.hidden = YES;
    _fanView.hidden = YES;
    _avatarView.circle=YES;
    WS(weakSelf);
    
    [self.userIdLab addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];

        if (weakSelf.model.number>0)
        {
            pasteboard.string = IntToString(weakSelf.model.number);
        }else
        {
            pasteboard.string = IntToString(weakSelf.model.user_id);
        }
        
        if (pasteboard == nil) {
            HUD(@"ID复制失败");
        } else {
            HUD(@"ID复制成功");
        }
    }];
    [self.cpImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        if (weakSelf.model.number>0)
        {
            pasteboard.string = IntToString(weakSelf.model.number);
        }else
        {
            pasteboard.string = IntToString(weakSelf.model.user_id);
        }

        if (pasteboard == nil) {
            HUD(@"ID复制失败");
        } else {
            HUD(@"ID复制成功");
        }
    }];

    
    [_bgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
        EMOUserDetailController *vc = [[EMOUserDetailController alloc]init];
        vc.user_id = USER.info.user_id;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];

    }];
    
    _guiView.userInteractionEnabled = YES;
    [_guiView addTarget:self action:@selector(viewClickAction)];

}

- (void)viewClickAction{
    UIViewController *vc = [NSClassFromString(@"EMONoblesController") new];
    vc.hidesBottomBarWhenPushed = YES;
    [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag ==1) {
        
        EMOAddressBookVC *vc = EMOAddressBookVC.new;
        vc.defaultSelectedIndex = 1;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }else if (sender.tag ==2){
        
        EMOAddressBookVC *vc = EMOAddressBookVC.new;
        vc.defaultSelectedIndex = 2;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }else if (sender.tag ==3){
        
        EMOMineVisitorsVC *vc = EMOMineVisitorsVC.new;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        
    }else if (sender.tag ==4){
        
        UIViewController *vc = [NSClassFromString(@"EMONoblesController") new];
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    }
    else if (sender.tag ==10){
        
        UIViewController *vc = [NSClassFromString(@"EMOEditUserInfoVC") new];
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    }

}


- (void)setModel:(EMOUserInfoModel *)model
{
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    
    _nickLab.text = model.nickname;
    
    _idImgView.image=IMAGE(model.number > 0?@"myliang":@"mymineid");
    _userIdLab.text = model.number > 0? FORMAT(@"%zd",model.number) : FORMAT(@"%zd",model.user_id);

    _visitorLab.text = FORMAT(@"%zd",model.follow_count);
    _followLab.text = FORMAT(@"%zd",model.fen_count);
    _fanLab.text = FORMAT(@"%zd",model.visitor_count);
    
    _fanView.hidden = !model.new_visitor_count;
    _followView.hidden = !model.new_fen_count;
    
    
    _fanCountLab.text = IntToString(model.new_visitor_count);
    _followCountLab.text = IntToString(model.new_fen_count);

    self.yinBtn.hidden = YES;
    if (model.sound.length > 0) {
        self.yinBtn.hidden = NO;
        [self.yinBtn setTitle:model.sound forState:0];
        self.yinBtn.backgroundColor = [EMOAPPTool sound_color:model.sex];
    }
    
    _model = model;
}


//- (void)vipClickAction{
//
//    EMOBaseController *vc = [NSClassFromString(@"EMOMemberCenterVC") new];
//    vc.hidesBottomBarWhenPushed = YES;
//    [[EMOCommenMethods currentVC].navigationController pushViewController:vc animated:YES];
//
//}
//
//- (void)chramClickAction{
//
//    EMOBaseController *vc = [NSClassFromString(@"EMOCharmCalueVC") new];
//    vc.hidesBottomBarWhenPushed = YES;
//    [[EMOCommenMethods currentVC].navigationController pushViewController:vc animated:YES];
//
//}


@end
