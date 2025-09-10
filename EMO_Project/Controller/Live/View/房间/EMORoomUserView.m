//
//  EMORoomUserView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/18.
//

#import "EMORoomUserView.h"

@implementation EMORoomUserView

-(instancetype)init
{
    if (self=[super init])
    {
        self.backgroundColor=KClearColor;
        [self creatListSubViews];

    }
    return self;
}
- (void)setDataArray:(NSArray *)dataArray
{
    _dataArray=dataArray;
    [self creatListSubViews];
}
-(void)creatListSubViews
{
    for (UIView * view in self.subviews)
    {
        [view removeFromSuperview];
    }
    UIImageView * tempImgView;
    for (int a=0; a<self.dataArray.count; a++)
    {
        if (a>2)
        {
            break;
        }
        EMOUserInfo * userInfo =self.dataArray[a];
        UIImageView * imageView =[[UIImageView alloc] init];
        imageView.contentMode=UIViewContentModeScaleAspectFit;
        [imageView emo_AFImage:userInfo.avatar placehoderImage:DEFAULT_USERHEAD];
        imageView.userInteractionEnabled=YES;
        [self addSubview:imageView];
        
        if (!tempImgView)
        {
            imageView.sd_layout
            .rightSpaceToView(self, 0)
            .centerYEqualToView(self)
            .widthIs(23)
            .heightEqualToWidth();
        }else
        {
            imageView.sd_layout
            .rightSpaceToView(tempImgView, -5)
            .centerYEqualToView(self)
            .widthIs(23)
            .heightEqualToWidth();
        }
        imageView.borderColor=WhiteColor;
        imageView.borderWidth=.5;
        imageView.circle=YES;
        tempImgView=imageView;
    }

}


@end
