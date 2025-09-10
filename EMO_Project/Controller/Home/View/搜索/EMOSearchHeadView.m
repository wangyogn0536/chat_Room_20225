//
//  EMOSearchHeadView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/24.
//

#import "EMOSearchHeadView.h"
#import "EMOSearchChilidViewController.h"
#import "EMOSarchRoomViewController.h"

@interface SearchTagView : UIView

@property(nonatomic,strong)UILabel * titleLabel;

@end

@implementation SearchTagView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.titleLabel];
        self.titleLabel.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
        self.titleLabel.textColor=FCOLOR(@"#333333");
        self.titleLabel.borderColor=FCOLOR(@"#E1E1E1");
        self.titleLabel.borderWidth=.5;
        self.titleLabel.circle=YES;
    }
    return self;
}
- (UILabel *)titleLabel {
    if (_titleLabel == nil) {
        _titleLabel = [[UILabel alloc]init];
        _titleLabel.backgroundColor = WhiteColor;
        _titleLabel.textColor = FCOLOR(@"#333333");
        _titleLabel.font = PFSCRegular(12);
        _titleLabel.textAlignment = NSTextAlignmentCenter;
    }
    return _titleLabel;
}
@end


@interface EMOSearchHeadView ()

@property (nonatomic,strong) UILabel *titleLabel;

@property (nonatomic,strong) UIButton *clearBtn;

@property(nonatomic,strong)UIView * tagBgView;

@end

@implementation EMOSearchHeadView


-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        self.clipsToBounds=YES;
        self.backgroundColor=WhiteColor;
        [self addSubview:self.titleLabel];
        

        [self addSubview:self.clearBtn];


        [self addSubview:self.tagBgView];
        

        self.titleLabel.sd_resetLayout
        .topSpaceToView(self, 5)
        .leftSpaceToView(self, 15)
        .heightIs(20);
        [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];

        self.clearBtn.sd_resetLayout
        .centerYEqualToView(self.titleLabel)
        .rightSpaceToView(self, 5)
        .heightIs(30)
        .widthIs(32);

        self.tagBgView.sd_resetLayout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLabel, 10);

        
    }
    return self;
}

- (void)setTagArray:(NSMutableArray *)tagArray
{
    _tagArray= tagArray;
    
    if (CheckArrayNull(tagArray))
    {
        self.titleLabel.sd_resetLayout
        .topSpaceToView(self, 5)
        .leftSpaceToView(self, 0)
        .heightIs(0);
        [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];

        self.clearBtn.sd_resetLayout
        .centerYEqualToView(self.titleLabel)
        .rightSpaceToView(self, 5)
        .heightIs(0)
        .widthIs(32);

        self.tagBgView.sd_resetLayout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLabel, 0)
        .heightIs(0);
        [self setupAutoHeightWithBottomView:self.tagBgView bottomMargin:0];

    }else
    {
        [self creat];

        self.titleLabel.sd_resetLayout
        .topSpaceToView(self, 5)
        .leftSpaceToView(self, 15)
        .heightIs(20);
        [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];

        self.clearBtn.sd_resetLayout
        .centerYEqualToView(self.titleLabel)
        .rightSpaceToView(self, 5)
        .heightIs(30)
        .widthIs(32);

        self.tagBgView.sd_resetLayout
        .leftSpaceToView(self, 15)
        .rightSpaceToView(self, 15)
        .topSpaceToView(self.titleLabel, 10);

        [self setupAutoHeightWithBottomView:self.tagBgView bottomMargin:0];
    }
}

-(void)creat
{
    for (SearchTagView * view in self.tagBgView.subviews)
    {
        [view removeFromSuperview];
    }
    CGFloat marginX = 10;
    CGFloat marginY = 10;
    CGFloat height = 25;
    SearchTagView * tagView;
    WS(weakSelf);
    for (int i = 0; i < self.tagArray.count; i++) {
        
        NSString * tagStr =self.tagArray[i];
        
        CGFloat width = [NSString getTextSize:tagStr font:PFSCRegular(12) maxWidth:KSCREEN_W-30 maxHeight:33].width+26;
        
        SearchTagView * view =[[SearchTagView alloc]init];
        
        view.titleLabel.text=tagStr;
        
        view.tag=10000+i;
        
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
    }
    CGRect rect = self.frame;
    rect.size.height = tagView.frame.origin.y + tagView.frame.size.height + marginY;
    self.tagBgView.frame=CGRectMake(15, 30, KSCREEN_W-30, rect.size.height);

    self.tagBgView.sd_resetLayout
    .heightIs(rect.size.height);
    [self.tagBgView setupAutoHeightWithBottomView:tagView bottomMargin:0];

    if (self.updateBlock)
    {
        self.updateBlock(rect.size.height+35);
    }
}
-(void)tapActionView:(NSInteger)viewTag
{
    EMO_NOTIFICATION_OBJ(EMOSarchRoomViewController.class, EMOActionEventRecordToSearch, @{@"searchStr":KIFISNULL(self.tagArray[viewTag-10000])});
    
}
- (UIView *)tagBgView
{
    if (!_tagBgView)
    {
        _tagBgView=[UIView new];
        _tagBgView.clipsToBounds=YES;
    }
    return _tagBgView;
}
- (UILabel *)titleLabel
{
    if (!_titleLabel)
    {
        _titleLabel=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#333333" textAlignment:NSTextAlignmentLeft];
        _titleLabel.text=@"历史记录";
    }
    return _titleLabel;
}

- (UIButton *)clearBtn
{
    if (!_clearBtn)
    {
        _clearBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        [_clearBtn setImage:IMAGE(@"search_clear") forState:0];
        WS(weakSelf);
        [_clearBtn addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {

            [weakSelf clearHead];
            EMO_NOTIFICATION_OBJ(EMOSearchChilidViewController.class, EMOActionEventSearchRecordClear, @{});
            if (weakSelf.updateBlock)
            {
                weakSelf.updateBlock(0);
            }

        }];
    }
    return _clearBtn;

}

-(void)clearHead
{
    self.titleLabel.sd_resetLayout
    .topSpaceToView(self, 5)
    .leftSpaceToView(self, 0)
    .heightIs(0);
    [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];

    self.clearBtn.sd_resetLayout
    .centerYEqualToView(self.titleLabel)
    .rightSpaceToView(self, 5)
    .heightIs(0)
    .widthIs(32);

    self.tagBgView.sd_resetLayout
    .leftSpaceToView(self, 15)
    .rightSpaceToView(self, 15)
    .topSpaceToView(self.titleLabel, 0)
    .heightIs(0);
    for (SearchTagView * view in self.tagBgView.subviews)
    {
        [view removeFromSuperview];
    }

    [self setupAutoHeightWithBottomView:self.tagBgView bottomMargin:0];

}
@end
