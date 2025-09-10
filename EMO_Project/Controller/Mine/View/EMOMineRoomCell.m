//
//  EMOMineRoomCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/16.
//

#import "EMOMineRoomCell.h"

#import "EMOMineRoomViewController.h"

#import "EMOCreatRoomView.h"

@interface EMOMineRoomCell ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIView * topView;

@property(nonatomic,strong)UILabel * titleLab;

@property(nonatomic,strong)UIImageView * arrowImgView;

@property(nonatomic,strong)UIView * listView;

@end

@implementation EMOMineRoomCell

- (instancetype)initWithFrame:(CGRect)frame {
    if (self = [super initWithFrame:frame]) {
        self.contentView.backgroundColor = KClearColor;
        [self setupViews];
    }
    return self;
}
-(void)setupViews
{
    [self.contentView addSubview:self.bgView];
    
    self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(10, 15, 0, 15));
    self.bgView.cornerRadius=15;

    
    [self.bgView addSubview:self.topView];

    self.topView.sd_resetLayout
    .leftSpaceToView(self.bgView, 0)
    .rightSpaceToView(self.bgView, 0)
    .topSpaceToView(self.bgView, 10)
    .heightIs(28);

    [self.topView addSubview:self.titleLab];

    self.titleLab.sd_resetLayout
    .leftSpaceToView(self.topView, 20)
    .centerYEqualToView(self.topView)
    .heightIs(18);
    
    [self.titleLab setSingleLineAutoResizeWithMaxWidth:150];
    
    [self.topView addSubview:self.arrowImgView];

    self.arrowImgView.sd_resetLayout
    .rightSpaceToView(self.topView, 20)
    .centerYEqualToView(self.titleLab)
    .widthIs(8)
    .heightIs(10);
    
    [self.bgView addSubview:self.listView];
    
    self.listView.sd_resetLayout
    .rightSpaceToView(self.bgView, 20)
    .leftSpaceToView(self.bgView, 20)
    .topSpaceToView(self.topView, 10);

    
    [self creatListSubViews];

}
-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    NSArray * array =@[@"mine_kuolie",@"mine_party",@"mine_live"];
    NSMutableArray * views =[NSMutableArray array];
    for (int a=0; a<array.count; a++)
    {
        UIImageView * imageView =[[UIImageView alloc] initWithImage:IMAGE(array[a])];
        imageView.contentMode=UIViewContentModeScaleAspectFit;
        imageView.clipsToBounds=YES;
        imageView.userInteractionEnabled=YES;
        imageView.tag=a;
        WS(weakSelf);
        [imageView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:gesture.view.tag+1];
        }];
        [self.listView addSubview:imageView];
        CGFloat imgW =(KSCREEN_W-90)/3;
        CGFloat imgH =imgW*.905;

        imageView.sd_layout.heightIs(imgH);
        [views addObject:imageView];
        
    }
    [self.listView setupAutoWidthFlowItems:views withPerRowItemsCount:3 verticalMargin:10 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];

}

-(void)tapAction:(NSInteger)index
{
    if (index==1)
    {
        if (EMOLiveManager.shared.roomIdStr.length >0)
        {
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            EMOCreatRoomView *creatRoomView = [[EMOCreatRoomView alloc]initWithFrame:RootVC.view.bounds isChooseModel:NO];
            [RootVC.view addSubview:creatRoomView];
            [creatRoomView startAnimation];
        }
        return;
    }else if (index==0)
    {
        EMOMineRoomViewController *vc = [[EMOMineRoomViewController alloc]init];
        vc.defaultIndex=1;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    }else
    {
        EMOMineRoomViewController *vc = [[EMOMineRoomViewController alloc]init];
        vc.defaultIndex=0;
        vc.hidesBottomBarWhenPushed = YES;
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
    }
}
- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;

    }
    return _bgView;
}
- (UIView *)topView
{
    if (!_topView)
    {
        _topView=[UIView new];
        _topView.backgroundColor=WhiteColor;
        WS(weakSelf);
        [_topView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapAction:0];
        }];

    }
    return _topView;
}


- (UIImageView *)arrowImgView
{
    if (!_arrowImgView)
    {
        _arrowImgView =[UIImageView new];
        [_arrowImgView setImage:IMAGE(@"mine_arrow")];
        _arrowImgView.contentMode=UIViewContentModeScaleAspectFit;
        _arrowImgView.clipsToBounds=YES;
    }
    return _arrowImgView;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"我的房间";
    }
    return _titleLab;
}

- (UIView *)listView
{
    if (!_listView)
    {
        _listView=[UIView new];
        _listView.backgroundColor=WhiteColor;
    }
    return _listView;
}

@end
