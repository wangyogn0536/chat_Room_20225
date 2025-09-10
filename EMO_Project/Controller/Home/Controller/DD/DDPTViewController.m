//
//  DDPTViewController.m
//  EMO_Project
//
//  Created by 有事明天说 on 2025/9/10.
//

#import "DDPTViewController.h"
#import <GKPageScrollView/GKPageScrollView.h>
#import "EMOPageViewController.h"

@interface DDPTViewController ()<GKPageScrollViewDelegate, WMPageControllerDataSource, WMPageControllerDelegate,GKWBPageViewControllDelegate>

@end

@implementation DDPTViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = UIColor.greenColor;

}



@end
