//
//  EMORoomUserView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORemUserView.h"

@interface EMORemUserView ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@end

@implementation EMORemUserView

-(instancetype)init
{
    if (self=[super init])
    {
        [self addSubview:self.scrollView];
        self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);
//        [self setNormalData];
    }
    return self;
}

- (void)setListArray:(NSArray *)listArray
{
    _listArray=listArray;
    [self creatSubViewWith:listArray];
}

- (void)setDataModel:(EMOBaseModel *)dataModel
{
    if ([dataModel isMemberOfClass:[EMOHomeRoomModel class]])
    {
        EMOHomeRoomModel * model =(EMOHomeRoomModel *)dataModel;

        if (model.tempPeople.count>0)
        {
            [self creatSubViewWith:model.tempPeople];
        }
    }
}
-(void)setNormalData
{
    NSMutableArray * tempArr =[NSMutableArray array];
    
    for (int a=0; a<5; a++)
    {
        NSInteger index = arc4random()%60;

        NSString * imgStr =FORMAT(@"image%d",index+1);
        
        if ([tempArr containsObject:imgStr])
        {
            if (index<=58)
            {
                imgStr =FORMAT(@"image%d",index+2);
            }else
            {
                imgStr =FORMAT(@"image%d",index-10);
            }
        }
        [tempArr addObject:imgStr];
    }
    [self creatSubViewWith:tempArr];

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
//        [singleView emo_AFImage:listArray[a] placehoderImage:@" "];
        [singleView setImage:IMAGE(listArray[a])];
        singleView.borderWidth=1;
        singleView.borderColor=WhiteColor;
        [self.scrollView addSubview:singleView];
        
        if (tempView)
        {
            singleView.sd_layout
            .leftSpaceToView(tempView, -4)
            .centerYEqualToView(self.scrollView)
            .widthIs(18)
            .heightIs(18);
        }else
        {
            singleView.sd_layout
            .leftSpaceToView(self.scrollView,0)
            .centerYEqualToView(self.scrollView)
            .widthIs(18)
            .heightIs(18);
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
