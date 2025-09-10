//
//  EMOPageViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/9.
//

#import "EMOPageViewController.h"


@interface EMOPageViewController ()


@end

@implementation EMOPageViewController

-(void)viewDidLoad
{

    UIButton *submitBtn = [UIButton buttonWithImage:@"mypubu"];
    [submitBtn setImage:IMAGE(@"mylist") forState:UIControlStateSelected];

    [submitBtn setSelected:[EMOAPPTool homeListStyle]];
    [submitBtn addTarget:self action:@selector(submitAction:) forControlEvents:UIControlEventTouchUpInside];
    [self.view addSubview:submitBtn];
    [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(0);
        make.top.mas_equalTo(0);
        make.height.mas_equalTo(40);
        make.width.mas_equalTo(40);
    }];
    
    submitBtn.hidden = YES;


}
-(void)submitAction:(UIButton *)sender
{
    sender.selected = !sender.selected;

    [EMOAPPTool setHomeListStyle:sender.selected];

    if (self.menuActionBlock)
    {
        self.menuActionBlock(sender.selected);
    }
}

-(void)wm_adjustMenuViewFrame
{
    [super wm_adjustMenuViewFrame];
    self.menuView.frame=CGRectMake(0, 0, self.menuView.frame.size.width-40, self.menuView.frame.size.height);
    [self.menuView resetFrames];

}
#pragma mark - UIScrollViewDelegate
- (void)scrollViewWillBeginDragging:(UIScrollView *)scrollView {
    [super scrollViewWillBeginDragging:scrollView];

    if ([self.scrollDelegate respondsToSelector:@selector(pageScrollViewWillBeginScroll)]) {
        [self.scrollDelegate pageScrollViewWillBeginScroll];
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView {
    [super scrollViewDidEndDecelerating:scrollView];

    if ([self.scrollDelegate respondsToSelector:@selector(pageScrollViewDidEndedScroll)]) {
        [self.scrollDelegate pageScrollViewDidEndedScroll];
    }
}

- (void)scrollViewDidEndDragging:(UIScrollView *)scrollView willDecelerate:(BOOL)decelerate {
    [super scrollViewDidEndDragging:scrollView willDecelerate:decelerate];

    if ([self.scrollDelegate respondsToSelector:@selector(pageScrollViewDidEndedScroll)]) {
        [self.scrollDelegate pageScrollViewDidEndedScroll];
    }
}

@end
