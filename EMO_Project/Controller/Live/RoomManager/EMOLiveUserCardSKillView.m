//
//  EMOLiveUserCardSKillView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/31.
//

#import "EMOLiveUserCardSKillView.h"


@interface EMOLiveUserCardSKillView ()

@property (nonatomic, strong) UILabel   * titleLab;
@property (nonatomic, strong) UILabel   * subTitleLab;

@property (nonatomic, strong) UIImageView   * arrowImgView;
@property(nonatomic,strong)UIView * listView;


@end

@implementation EMOLiveUserCardSKillView

- (instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=FCOLOR(@"#3E3948");
        
        [self addSubview:self.titleLab];
        [self addSubview:self.subTitleLab];
        [self addSubview:self.arrowImgView];

        self.titleLab.sd_resetLayout
        .leftSpaceToView(self, 20)
        .centerYEqualToView(self)
        .heightIs(18);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:150];
        
        self.subTitleLab.sd_resetLayout
        .leftSpaceToView(self.titleLab, 0)
        .centerYEqualToView(self)
        .heightIs(18);
        [self.titleLab setSingleLineAutoResizeWithMaxWidth:150];

        self.arrowImgView.sd_resetLayout
        .rightSpaceToView(self, 20)
        .centerYEqualToView(self)
        .widthIs(8)
        .heightIs(10);
        
        [self addSubview:self.listView];
        
        self.listView.sd_resetLayout
        .rightSpaceToView(self.arrowImgView, 15)
        .centerYEqualToView(self)
        .heightIs(30);
        

    }
    return self;
}

- (void)setSkillArray:(NSArray *)skillArray
{
    _skillArray=skillArray;
    
    if (!CheckArrayNull(skillArray)) {
        [self creatListSubViews];
        self.subTitleLab.text=FORMAT(@"共%d个技能",skillArray.count);

    }
}

-(void)creatListSubViews
{
    for (UIView * view in self.listView.subviews)
    {
        [view removeFromSuperview];
    }
    UIImageView * tempImg;
    for (int a=0; a<self.skillArray.count; a++)
    {
        EMOSkillModel * model =self.skillArray[a];
        UIImageView * imageView =[UIImageView new];
        [imageView emo_AFImage:model.skill_url placehoderImage:@" "];
        imageView.contentMode=UIViewContentModeScaleAspectFit;
        imageView.clipsToBounds=YES;
        imageView.userInteractionEnabled=YES;
        [self.listView addSubview:imageView];

        if (tempImg)
        {
            imageView.sd_layout
            .leftSpaceToView(tempImg, 7)
            .centerYEqualToView(self.listView)
            .widthIs(27)
            .heightEqualToWidth();
        }else
        {
            imageView.sd_layout
            .leftSpaceToView(self.listView, 0)
            .centerYEqualToView(self.listView)
            .widthIs(27)
            .heightEqualToWidth();
        }
        imageView.cornerRadius=5;
        tempImg=imageView;
    }
    [self.listView setupAutoWidthWithRightView:tempImg rightMargin:0];

}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
        _titleLab.text=@"技能·";
    }
    return _titleLab;
}
- (UILabel *)subTitleLab
{
    if (!_subTitleLab)
    {
        _subTitleLab=[UILabel labelWithFont:PFSCRegular(11) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _subTitleLab;
}


- (UIImageView *)arrowImgView
{
    if (!_arrowImgView)
    {
        _arrowImgView =[[UIImageView alloc]initWithImage:IMAGE(@"downArrow")];
        _arrowImgView.contentMode=UIViewContentModeScaleAspectFit;
    }
    return _arrowImgView;
}


- (UIView *)listView
{
    if (!_listView)
    {
        _listView=[UIView new];
        _listView.backgroundColor=KClearColor;
    }
    return _listView;
}

@end
