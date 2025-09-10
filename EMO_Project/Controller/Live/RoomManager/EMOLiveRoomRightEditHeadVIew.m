//
//  EMOLiveRoomRightEditHeadVIew.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomRightEditHeadVIew.h"

#import "EMOLiveMenuSingleView.h"

@implementation EMOLiveRoomRightEditHeadVIew

-(instancetype)initWithFrame:(CGRect)frame
{
    if (self=[super initWithFrame:frame])
    {
        [self creatSubListView];
    }
    return self;
}

-(void)creatSubListView
{
    NSArray *array =@[@"收起房间",@"退出房间",@"分享房间",@"举报房间"];
    for (UIView * view in self.subviews)
    {
        [view removeFromSuperview];
    }
    WS(weakSelf);
    EMOLiveMenuSingleView * tempView;
    for (int a=0; a<array.count; a++)
    {
        EMOLiveMenuSingleView * view =[EMOLiveMenuSingleView new];
        view.contentStr=array[a];
        [view setTagHidden:YES];
        [view addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (weakSelf.actionTapBlock)
            {
                EMOLiveMenuSingleView*topView =(EMOLiveMenuSingleView *)gesture.view;
                
                weakSelf.actionTapBlock(topView.contentStr);
            }
        }];
        [self addSubview:view];
        CGFloat viewWidth=KSCREEN_W*.667;
        CGFloat itemW =(viewWidth)/4;
        
        if (!tempView)
        {
            view.frame=CGRectMake(0, 0, itemW, 75);
            
        }else
        {
            view.frame=CGRectMake(tempView.right, 0, itemW, 75);
        }
        tempView=view;
    }
}
@end
