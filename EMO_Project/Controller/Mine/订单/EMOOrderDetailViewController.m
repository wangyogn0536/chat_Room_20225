//
//  EMOOrderDetailViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/17.
//

#import "EMOOrderDetailViewController.h"

#import "EMOOrderDetailTextView.h"

#import "EMOOrderDetailRemarkView.h"

#import "EMOOrderDetailBottomView.h"

@interface EMOOrderDetailViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)UIImageView * userImgView;

@property(nonatomic,strong)UILabel * userTitleLab;
@property(nonatomic,strong)UILabel * userIdLab;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic,strong)UILabel * tipTitleLab;

@property(nonatomic,strong)UIView * lineView;


@property(nonatomic ,strong)EMOOrderDetailTextView * orderIdView;
@property(nonatomic ,strong)EMOOrderDetailTextView * creatTimeView;
@property(nonatomic ,strong)EMOOrderDetailTextView * startTimeView;
@property(nonatomic ,strong)EMOOrderDetailTextView * endTimeView;
@property(nonatomic ,strong)EMOOrderDetailTextView * orderTypeView;
@property(nonatomic ,strong)EMOOrderDetailTextView * skillNameView;
@property(nonatomic ,strong)EMOOrderDetailTextView * orderUnitView;
@property(nonatomic ,strong)EMOOrderDetailTextView * orderNumView;
@property(nonatomic ,strong)EMOOrderDetailTextView * yinSeView;

@property(nonatomic ,strong)EMOOrderDetailRemarkView * remarkView;

@property(nonatomic ,strong)EMOOrderDetailBottomView * bottomView;

@property(nonatomic ,strong)EMOOrderModel * orderModel;


@end

@implementation EMOOrderDetailViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"订单详情";
    self.fd_prefersNavigationBarHidden=NO;
    [self setupSubViews];
    [self requestOrderDetail];

}

-(void)setupSubViews
{
    self.view.backgroundColor=WhiteColor;
    [self.view addSubview:self.scrollView];
    [self.view addSubview:self.bottomView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace+50, 0));
    self.bottomView.sd_layout
    .leftEqualToView(self.view)
    .rightEqualToView(self.view)
    .bottomEqualToView(self.view)
    .heightIs(50+kSafeBottomSpace);

    [self.scrollView addSubview:self.bgView];
    [self.bgView addSubview:self.userImgView];
    [self.bgView addSubview:self.userTitleLab];
    [self.bgView addSubview:self.tipTitleLab];
    [self.bgView addSubview:self.tipImgView];
    [self.bgView addSubview:self.lineView];

    [self.scrollView addSubview:self.orderIdView];
    [self.scrollView addSubview:self.creatTimeView];
    [self.scrollView addSubview:self.startTimeView];
    [self.scrollView addSubview:self.endTimeView];
    [self.scrollView addSubview:self.orderTypeView];
    [self.scrollView addSubview:self.skillNameView];
    [self.scrollView addSubview:self.orderUnitView];
    [self.scrollView addSubview:self.orderNumView];
    [self.scrollView addSubview:self.yinSeView];
    [self.scrollView addSubview:self.remarkView];

    
    self.bgView.sd_layout
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .topSpaceToView(self.scrollView, 20);


    self.userImgView.sd_layout
    .leftSpaceToView(self.bgView, 30)
    .topSpaceToView(self.bgView, 10)
    .heightIs(46)
    .widthEqualToHeight();
    
    self.userImgView.circle=YES;
    
    self.userTitleLab.sd_layout
    .topEqualToView(self.userImgView)
    .leftSpaceToView(self.userImgView, 10)
    .heightRatioToView(self.userImgView, .5);
    [self.userTitleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];

    self.userIdLab.sd_layout
    .topSpaceToView(self.userTitleLab, 0)
    .leftSpaceToView(self.userImgView, 10)
    .heightRatioToView(self.userImgView, .5);
    [self.userTitleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W/2];


    self.tipTitleLab.sd_layout
    .rightSpaceToView(self.bgView, 30)
    .centerYEqualToView(self.userImgView)
    .heightIs(20);
    [self.tipTitleLab setSingleLineAutoResizeWithMaxWidth:100];


    self.tipImgView.sd_layout
    .centerYEqualToView(self.userImgView)
    .rightSpaceToView(self.tipTitleLab, 6)
    .heightIs(6)
    .widthEqualToHeight();
    

    self.lineView.sd_layout
    .leftSpaceToView(self.bgView, 30)
    .rightSpaceToView(self.bgView, 30)
    .topSpaceToView(self.userImgView, 7)
    .heightIs(.5);
    
    [self.bgView setupAutoHeightWithBottomView:self.lineView bottomMargin:0];

    self.orderIdView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.bgView, 20)
    .heightIs(23);
    self.creatTimeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.orderIdView, 15)
    .heightIs(23);
    self.startTimeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.creatTimeView, 15)
    .heightIs(23);
    self.endTimeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.startTimeView, 15)
    .heightIs(23);
    self.orderTypeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.endTimeView, 15)
    .heightIs(23);
    self.skillNameView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.orderTypeView, 15)
    .heightIs(23);
    self.orderUnitView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.skillNameView, 15)
    .heightIs(23);
    self.orderNumView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.orderUnitView, 15)
    .heightIs(23);
    self.yinSeView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.orderNumView, 15)
    .heightIs(23);
    self.remarkView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.yinSeView, 10)
    .heightIs(210);
    
    [self.scrollView setupAutoContentSizeWithBottomView:self.remarkView bottomMargin:10];

}
-(void)requestOrderDetail
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_get:api_order_order_detail param:@{@"order_id":self.orderId,@"type":self.orderStatus==0?@(USER.info.orderStatus):@(self.orderStatus)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){
            weakSelf.orderModel = [EMOOrderModel mj_objectWithKeyValues:response.data];
            [weakSelf updateViewsData];
        }
        [[EMOHUDManager shareInstance] hide];
    }];

}
-(void)updateViewsData
{
    [self.userImgView sd_setImageWithURL:[NSURL URLWithString:self.orderModel.avatar] placeholderImage:DEFAULT_USER_HEADIMG];
    self.userTitleLab.text=self.orderModel.nickname;

    self.userIdLab.text=FORMAT(@"ID:%@",self.orderModel.user_id);

    self.orderIdView.contentStr=self.orderModel.sn;
    

    self.creatTimeView.contentStr =self.orderModel.created_at;
    
    
    if (self.orderModel.status==0)
    {
        self.tipTitleLab.text=@"待开始";
        [self.tipTitleLab setTextColor:FCOLOR(@"#ED6F71")];
        [self.tipImgView setImage:IMAGE(@"订单待开始")];
    }else if (self.orderModel.status==1)
    {
        self.tipTitleLab.text=@"服务中";
        [self.tipTitleLab setTextColor:FCOLOR(@"#12D61B")];
        [self.tipImgView setImage:IMAGE(@"订单服务中")];
        self.startTimeView.contentStr =self.orderModel.accepted_at;

    }else if (self.orderModel.status==2)
    {
        self.tipTitleLab.text=@"已完成";
        [self.tipTitleLab setTextColor:FCOLOR(@"#12D61B")];
        [self.tipImgView setImage:IMAGE(@"订单完成")];
        self.startTimeView.contentStr =self.orderModel.accepted_at;
        self.endTimeView.contentStr =self.orderModel.updated_at;

    }else if (self.orderModel.status==3)
    {
        self.tipTitleLab.text=@"已取消";
        [self.tipTitleLab setTextColor:FCOLOR(@"#999999")];
        [self.tipImgView setImage:IMAGE(@"订单取消")];
        self.startTimeView.contentStr =self.orderModel.accepted_at;
        self.endTimeView.contentStr =self.orderModel.updated_at;
    }

    self.orderTypeView.contentStr=self.orderModel.order_title;
    self.skillNameView.contentStr=self.orderModel.order_type_name;
    self.orderUnitView.contentStr=self.orderModel.unit;
    self.orderNumView.contentStr=FORMAT(@"x%@",self.orderModel.num);
    
    self.yinSeView.contentStr=self.orderModel.voice_name;
    self.remarkView.contentStr=self.orderModel.remarks;

    self.bottomView.orderModel=self.orderModel;
}

-(void)orderOperationWith:(NSString *)titleStr orderModel:(EMOOrderModel *)model
{
    WS(weakSelf);
    if ([titleStr isEqualToString:@"取消订单"])
    {
        [EMOCommenMethods showAlertTitle:@"提示" message:@"是否确定取消订单，取消订单后资金原路返回" cancelButtonTitle:@"取消" sureButtonTitle:@"确认" cancelBlock:^{} sureBlock:^{
            [weakSelf cancleOrder:model.orderId];
        }];

    }else if ([titleStr isEqualToString:@"完成订单"])
    {
        [self finishOrder:model.orderId];
    }else if ([titleStr isEqualToString:@"再来一单"])
    {
        EMOSkillModel * skillModel =[EMOSkillModel new];
        skillModel.name=model.order_title;
        skillModel.unit=model.unit;
        skillModel.skill_id=model.skill_id;
        skillModel.set_price=model.certification_skill_price;

        [self pushWithName:@"EMOGoOrderViewController" params:@{@"model":skillModel,@"userIdStr":model.play_user_id}];

    }else if ([titleStr isEqualToString:@"联系TA"])
    {
        EMOSingleChatVC * singleChatVC =[EMOSingleChatVC new];
        singleChatVC.user_id = [EMOAPPTool chatUserID:model.user_id.integerValue];

        [self.navigationController pushViewController:singleChatVC animated:YES];

    }else if ([titleStr isEqualToString:@"接受订单"])
    {
        [self acceptOrder:model.orderId];

    }else if ([titleStr isEqualToString:@"投诉"])
    {
        [self pushWithName:@"EMOOrderReportViewController" params:@{@"orderId":model.orderId}];
    }
    
}

-(void)cancleOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_cancel_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;
            [weakSelf.navigationController popViewControllerAnimated:YES];
            HUD(@"订单已取消");
        }
    }];
}
-(void)acceptOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_accept_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;
            [weakSelf requestOrderDetail];
            HUD(@"订单已接受");
        }
    }];
}

-(void)finishOrder:(NSString *)orderId
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_finish_order param:@{@"order_id":orderId} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            USER.orderNeedRefresh=YES;
            [weakSelf requestOrderDetail];
            HUD(@"订单已完成");
        }
    }];
}



- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        WS(weakSelf);
        _scrollView.mj_header=[MJRefreshNormalHeader headerWithRefreshingBlock:^{
            [weakSelf requestOrderDetail];
        }];
    }
    return _scrollView;
}
#pragma mark lazy

- (UIView *)bgView
{
    if (!_bgView)
    {
        _bgView=[UIView new];
        _bgView.backgroundColor=WhiteColor;
    }
    return _bgView;
}
- (UIImageView *)userImgView
{
    if (!_userImgView)
    {
        _userImgView =[UIImageView new];
        [_userImgView setImage:IMAGE(@"卡片-4")];
        _userImgView.contentMode=UIViewContentModeScaleAspectFill;
        _userImgView.clipsToBounds=YES;
    }
    return _userImgView;
}
- (UILabel *)userTitleLab
{
    if (!_userTitleLab)
    {
        _userTitleLab=[UILabel labelWithFont:PFSCMedium(16) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
    }
    return _userTitleLab;
}
- (UILabel *)userIdLab
{
    if (!_userIdLab)
    {
        _userIdLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _userIdLab;
}


- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}
- (UILabel *)tipTitleLab
{
    if (!_tipTitleLab)
    {
        _tipTitleLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#12D61B" textAlignment:NSTextAlignmentLeft];
    }
    return _tipTitleLab;
}
- (UIView *)lineView
{
    if (!_lineView)
    {
        _lineView=[UIView new];
        _lineView.backgroundColor=FCOLOR(@"#EFEFEF");
    }
    return _lineView;
}


- (EMOOrderDetailTextView *)orderIdView
{
    if (!_orderIdView)
    {
        _orderIdView =[EMOOrderDetailTextView new];
        _orderIdView.titleStr=@"订单编号:";
    }
    return _orderIdView;
}

- (EMOOrderDetailTextView *)creatTimeView
{
    if (!_creatTimeView)
    {
        _creatTimeView =[EMOOrderDetailTextView new];
        _creatTimeView.titleStr=@"创建时间:";
    }
    return _creatTimeView;
}
- (EMOOrderDetailTextView *)startTimeView
{
    if (!_startTimeView)
    {
        _startTimeView =[EMOOrderDetailTextView new];
        _startTimeView.titleStr=@"开始时间:";
    }
    return _startTimeView;
}
- (EMOOrderDetailTextView *)endTimeView
{
    if (!_endTimeView)
    {
        _endTimeView =[EMOOrderDetailTextView new];
        _endTimeView.titleStr=@"结束时间:";
    }
    return _endTimeView;
}

- (EMOOrderDetailTextView *)orderTypeView
{
    if (!_orderTypeView)
    {
        _orderTypeView =[EMOOrderDetailTextView new];
        _orderTypeView.titleStr=@"订单类型:";
    }
    return _orderTypeView;
}
- (EMOOrderDetailTextView *)skillNameView
{
    if (!_skillNameView)
    {
        _skillNameView =[EMOOrderDetailTextView new];
        _skillNameView.titleStr=@"技能名称:";
    }
    return _skillNameView;
}
- (EMOOrderDetailTextView *)orderUnitView
{
    if (!_orderUnitView)
    {
        _orderUnitView =[EMOOrderDetailTextView new];
        _orderUnitView.titleStr=@"订单单位:";
    }
    return _orderUnitView;
}
- (EMOOrderDetailTextView *)orderNumView
{
    if (!_orderNumView)
    {
        _orderNumView =[EMOOrderDetailTextView new];
        _orderNumView.titleStr=@"订单数量:";
    }
    return _orderNumView;
}
- (EMOOrderDetailTextView *)yinSeView
{
    if (!_yinSeView)
    {
        _yinSeView =[EMOOrderDetailTextView new];
        _yinSeView.titleStr=@"音色:";
    }
    return _yinSeView;
}

- (EMOOrderDetailRemarkView *)remarkView
{
    if (!_remarkView)
    {
        _remarkView =[EMOOrderDetailRemarkView new];
    }
    return _remarkView;
}

- (EMOOrderDetailBottomView *)bottomView
{
    if (!_bottomView)
    {
        _bottomView =[EMOOrderDetailBottomView new];
        _bottomView.backgroundColor=WhiteColor;
        WS(weakSelf);
        _bottomView.actionBlock = ^(NSString * _Nonnull opertionStr) {
            [weakSelf orderOperationWith:opertionStr orderModel:weakSelf.orderModel];
        };
    }
    return _bottomView;
}

@end
