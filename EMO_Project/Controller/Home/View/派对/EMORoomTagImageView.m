//
//  EMORoomTagImageView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORoomTagImageView.h"

@interface EMORoomTagImageView ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@end
@implementation EMORoomTagImageView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.scrollView];
        self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
    }
    return self;
}

- (void)setListArray:(NSArray *)listArray
{
    _listArray=listArray;
    [self creatSubViewWith:listArray];
}
-(void)creatSubViewWith:(NSArray *)listArray
{
    for (UIView * view in self.scrollView.subviews)
    {
        [view removeFromSuperview];
    }
    UIImageView *tempView;
    for (int a=0; a<listArray.count; a++)
    {
        UIImageView * singleView =[UIImageView new];
        singleView.contentMode=UIViewContentModeScaleAspectFill;
        singleView.userInteractionEnabled=YES;
        singleView.clipsToBounds=YES;
        [singleView emo_AFImage:listArray[a] placehoderImage:@" "];
        
        [self.scrollView addSubview:singleView];
        
        if (tempView)
        {
            singleView.sd_layout
            .leftSpaceToView(tempView, 10)
            .centerYEqualToView(self.scrollView)
            .widthIs(49)
            .heightIs(22);
        }else
        {
            singleView.sd_layout
            .leftSpaceToView(self.scrollView,0)
            .centerYEqualToView(self.scrollView)
            .widthIs(49)
            .heightIs(22);
        }
        singleView.circle=YES;
        
        tempView=singleView;
        
        [self.scrollView setupAutoContentSizeWithRightView:tempView rightMargin:0];
    }

}

- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        _scrollView.backgroundColor=KClearColor;
    }
    return _scrollView;
}

@end
