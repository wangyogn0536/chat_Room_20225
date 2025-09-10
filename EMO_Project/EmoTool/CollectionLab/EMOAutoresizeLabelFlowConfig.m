//
//  EMOAutoresizeLabelFlowConfig.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMOAutoresizeLabelFlowConfig.h"

@implementation EMOAutoresizeLabelFlowConfig

+ (EMOAutoresizeLabelFlowConfig *)shareConfig {
    static EMOAutoresizeLabelFlowConfig *config;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        config = [[self alloc]init];
    });
    return config;
}

// default

- (instancetype)init {
    self = [super init];
    if (self) {
        self.contentInsets = UIEdgeInsetsMake(0, 0, 0, 0);
        self.lineSpace = 15;
        self.itemHeight = 30;
        self.itemSpace = 10;
        self.itemCornerRaius = 15;
        self.itemColor = RGBS(0xFFFFFF, 0.05);
        self.textMargin = 24;
        self.textColor = [UIColor whiteColor];
        self.textFont = PFSCMedium(14);
        self.backgroundColor = [UIColor blackColor];
    }
    return self;
}

@end
