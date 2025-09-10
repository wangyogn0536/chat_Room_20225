//
//  EMOSkillAuthStatusView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/22.
//

#import "EMOSkillAuthStatusView.h"

#import "EMOSkillModel.h"


@interface StatusSingleView : UIView

@property(nonatomic,strong)UIView * circleView;

@property(nonatomic,strong)UIView * leftLineView;

@property(nonatomic,strong)UIView * rightLineView;

@property(nonatomic,strong)UILabel * titleLabel;

@property(nonatomic,strong)UILabel * timeLabel;

-(void)changeNormalStatus;

-(void)changeChooseStatus;


@end

@implementation StatusSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        [self setupSubViews];
    }
    return self;
}
-(void)setupSubViews
{
    [self addSubview:self.circleView];
    [self addSubview:self.leftLineView];
    [self addSubview:self.rightLineView];

    [self addSubview:self.titleLabel];
    [self addSubview:self.timeLabel];

    self.circleView.sd_layout
    .centerXEqualToView(self)
    .topSpaceToView(self, 30)
    .widthIs(10)
    .heightEqualToWidth();
    self.circleView.borderColor=FCOLOR(@"#ACACAC");
    self.circleView.borderWidth=1.5;
    self.circleView.circle=YES;

    
    self.leftLineView.sd_layout
    .leftEqualToView(self)
    .rightSpaceToView(self.circleView, 6)
    .centerYEqualToView(self.circleView)
    .heightIs(.5);

    self.rightLineView.sd_layout
    .rightEqualToView(self)
    .leftSpaceToView(self.circleView, 6)
    .centerYEqualToView(self.circleView)
    .heightIs(.5);

    self.titleLabel.sd_layout
    .leftSpaceToView(self, 5)
    .rightSpaceToView(self, 5)
    .topSpaceToView(self.circleView, 14)
    .heightIs(16);
    
    self.timeLabel.sd_layout
    .leftSpaceToView(self, 5)
    .rightSpaceToView(self, 5)
    .topSpaceToView(self.titleLabel, 5)
    .heightIs(13);
    
}
-(void)changeNormalStatus
{
    self.circleView.borderColor=FCOLOR(@"#ACACAC");

    self.leftLineView.backgroundColor=FCOLOR(@"#ACACAC");
    self.rightLineView.backgroundColor=FCOLOR(@"#ACACAC");
    
    self.titleLabel.textColor=FCOLOR(@"#999999");
    self.timeLabel.textColor=FCOLOR(@"#999999");
}


-(void)changeChooseStatus
{
    self.circleView.borderColor=FCOLOR(@"#9774FE");

    self.leftLineView.backgroundColor=FCOLOR(@"#9774FE");
    self.rightLineView.backgroundColor=FCOLOR(@"#9774FE");
    
    self.titleLabel.textColor=FCOLOR(@"#333333");
    self.timeLabel.textColor=FCOLOR(@"#333333");
}



- (UIView *)circleView
{
    if (!_circleView)
    {
        _circleView=[UIView new];
        _circleView.backgroundColor=WhiteColor;
    }
    return _circleView;
}

- (UIView *)leftLineView
{
    if (!_leftLineView)
    {
        _leftLineView=[UIView new];
        _leftLineView.backgroundColor=FCOLOR(@"#ACACAC");
    }
    return _leftLineView;
}
- (UIView *)rightLineView
{
    if (!_rightLineView)
    {
        _rightLineView=[UIView new];
        _rightLineView.backgroundColor=FCOLOR(@"#ACACAC");
    }
    return _rightLineView;
}

- (UILabel *)titleLabel {
    if (_titleLabel == nil) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.backgroundColor = WhiteColor;
        _titleLabel.textColor = FCOLOR(@"#333333");
        _titleLabel.font = PFSCRegular(15);
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}


- (UILabel *)timeLabel {
    if (_timeLabel == nil) {
        _timeLabel = [[UILabel alloc]init];
        _timeLabel.backgroundColor = WhiteColor;
        _timeLabel.textColor = FCOLOR(@"#333333");
        _timeLabel.font = PFSCRegular(10);
        _timeLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _timeLabel;
}


@end

@interface EMOSkillAuthStatusView ()

@property(nonatomic,strong)UIView * bgView;

@property(nonatomic,strong)StatusSingleView * statusView1;
@property(nonatomic,strong)StatusSingleView * statusView2;
@property(nonatomic,strong)StatusSingleView * statusView3;

@end

@implementation EMOSkillAuthStatusView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.bgView];
        
        self.bgView.sd_resetLayout.spaceToSuperView(UIEdgeInsetsMake(0, 15, 0, 15));
        [self creatListSubViews];
    }
    return self;
}

-(void)creatListSubViews
{
    for (UIView * view in self.bgView.subviews)
    {
        [view removeFromSuperview];
    }
    
    NSMutableArray * views =[NSMutableArray array];
    [self.bgView addSubview:self.statusView1];
    [self.bgView addSubview:self.statusView2];
    [self.bgView addSubview:self.statusView3];

    self.statusView1.sd_layout.heightIs(90);
    self.statusView2.sd_layout.heightIs(90);
    self.statusView3.sd_layout.heightIs(90);
    [views addObject:self.statusView1];
    [views addObject:self.statusView2];
    [views addObject:self.statusView3];

    [self.bgView setupAutoWidthFlowItems:views withPerRowItemsCount:3 verticalMargin:0 horizontalMargin:0 verticalEdgeInset:0 horizontalEdgeInset:0];
}
-(void)changeStatus:(EMOSkillModel *)model;
{
    self.statusView1.timeLabel.text=KIFISNULL(model.created_at);
    self.statusView2.timeLabel.text=KIFISNULL(model.created_at);
    self.statusView3.timeLabel.text=@"";


    if (model.status.integerValue==0)
    {
        [self.statusView1 changeChooseStatus];
        [self.statusView2 changeChooseStatus];
        [self.statusView3 changeNormalStatus];
    }else
    {
        [self.statusView1 changeChooseStatus];
        [self.statusView2 changeChooseStatus];
        [self.statusView3 changeChooseStatus];
        self.statusView3.timeLabel.text=KIFISNULL(model.updated_at);
    }
}
- (StatusSingleView *)statusView1
{
    if (!_statusView1)
    {
        _statusView1=[StatusSingleView new];
        _statusView1.titleLabel.text=@"提交申请";
        [_statusView1.leftLineView setHidden:YES];
        [_statusView1 changeChooseStatus];
    }
    return _statusView1;
}
- (StatusSingleView *)statusView2
{
    if (!_statusView2)
    {
        _statusView2=[StatusSingleView new];
        _statusView2.titleLabel.text=@"官方审核";
        [_statusView2 changeNormalStatus];
    }
    return _statusView2;
}
- (StatusSingleView *)statusView3
{
    if (!_statusView3)
    {
        _statusView3=[StatusSingleView new];
        _statusView3.titleLabel.text=@"结果通知";
        [_statusView3.rightLineView setHidden:YES];
        [_statusView3 changeNormalStatus];
    }
    return _statusView3;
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


@end
