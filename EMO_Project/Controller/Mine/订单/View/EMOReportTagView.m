//
//  EMOReportTagView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOReportTagView.h"


@interface TagSingleView : UIView

@property(nonatomic,strong)UILabel * titleLabel;

@end

@implementation TagSingleView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLabel];
        self.titleLabel.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        self.titleLabel.borderColor=FCOLOR(@"#BEBEBE");
        self.titleLabel.borderWidth=.5;
        self.titleLabel.circle=YES;
    }
    return self;
}
- (void)setIsChoose:(BOOL)isChoose
{
    if (isChoose)
    {
        self.titleLabel.textColor=FCOLOR(@"#916BFE");
        self.titleLabel.borderColor=FCOLOR(@"#916BFE");
    }else{
        self.titleLabel.textColor=FCOLOR(@"#333333");
        self.titleLabel.borderColor=FCOLOR(@"#BEBEBE");
        
    }
}
- (void)configCellWithTitle:(NSString *)title {
    self.titleLabel.text = title;
}
- (UILabel *)titleLabel {
    if (_titleLabel == nil) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.backgroundColor = WhiteColor;
        _titleLabel.textColor = FCOLOR(@"#333333");
        _titleLabel.font = PFSCRegular(14);
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}
@end


@interface EMOReportTagView ()

@property (nonatomic,strong) UILabel *titleLabel;

@property(nonatomic,strong)UIView * tagBgView;

@end

@implementation EMOReportTagView


-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self addSubview:self.titleLabel];
        
        self.titleLabel.sd_layout
        .topSpaceToView(self, 5)
        .leftSpaceToView(self, 15)
        .heightIs(32);
        [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];

        [self addSubview:self.tagBgView];
        self.tagBgView.sd_layout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLabel, 0)
        .heightIs(0);
        [self setupAutoHeightWithBottomView:self.tagBgView bottomMargin:0];
    }
    return self;
}

- (void)setTagArray:(NSMutableArray *)tagArray
{
    _tagArray= tagArray;
    
    [self creat];
}

-(void)creat
{
    for (TagSingleView * view in self.tagBgView.subviews)
    {
        [view removeFromSuperview];
    }
    
    CGFloat marginX = 10;
    CGFloat marginY = 15;
    CGFloat height = 33;
    TagSingleView * tagView;
    WS(weakSelf);
    for (int i = 0; i < _tagArray.count; i++) {
        
        NSString * tagStr =_tagArray[i];
        
        
        CGFloat width = [NSString getTextSize:tagStr font:PFSCRegular(14) maxWidth:KSCREEN_W-30 maxHeight:33].width+26;
        
        TagSingleView * view =[[TagSingleView alloc]init];
        
        view.titleLabel.text=tagStr;
        
        view.tag=100+i;
        
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf tapActionView:gesture.view.tag];
        }];
        [self.tagBgView addSubview:view];
        
        if (!tagView) {
            view.frame = CGRectMake(0, marginY, width, height);
        }else{
            view.frame = CGRectMake(tagView.right + marginX, tagView.frame.origin.y, width, height);
            
            if (view.right>KSCREEN_W-30)
            {
                view.frame=CGRectMake(0, tagView.bottom+marginY, width, height);
            }
        }
        tagView = view;
        
        [self.tagBgView addSubview:tagView];
    }
    CGRect rect = self.frame;
    rect.size.height = tagView.frame.origin.y + tagView.frame.size.height + marginY;
    self.frame = rect;
    self.tagBgView.sd_resetLayout
    .leftSpaceToView(self, 15)
    .rightSpaceToView(self, 15)
    .topSpaceToView(self.titleLabel, 0)
    .heightIs(rect.size.height);

    [self setupAutoHeightWithBottomView:self.tagBgView bottomMargin:0];
    
}
-(void)tapActionView:(NSInteger)viewTag
{
    for (TagSingleView * view in self.tagBgView.subviews)
    {
        [view setIsChoose:view.tag==viewTag?YES:NO];
    }
    
}
- (UIView *)tagBgView
{
    if (!_tagBgView)
    {
        _tagBgView=[UIView new];
        
    }
    return _tagBgView;
}
- (UILabel *)titleLabel
{
    if (!_titleLabel)
    {
        _titleLabel=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
        _titleLabel.text=@"请选择投诉原因";
    }
    return _titleLabel;
}

@end
