//
//  EMOMineController+EMOMine.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/21.
//

#import "EMOMineController+EMOMine.h"

@implementation EMOMineController (EMOMine)

- (NSMutableArray *)items{
    return  @[
        
          @{
              @"title":@"礼物明细",
              @"image":@"EMO_mine_108"
          },
          @{
              @"title":@"红包明细",
              @"image":@"EMO_mine_106"
          },

          @{
              @"title":@"设置",
              @"image":@"EMO_mine_item_13"
          }
        
    ].mutableCopy;

}

- (void)didSelectItemAtIndexTitle:(NSString *)title{
    
    EMOBaseController *vc ;
    
    if ([title isEqualToString:@"我的钱包"]) {
        
        vc = [NSClassFromString(@"EMOMainWalletVC") new];

    }else if ([title isEqualToString:@"我的魅力值"]){
        
        vc = [NSClassFromString(@"EMOCharmCalueVC") new];
 
    }else if ([title isEqualToString:@"个性商城"]){
        
        vc = [NSClassFromString(@"EMOPersonalityMallVC") new];
        
    }else if ([title isEqualToString:@"会员中心"]){
        
        vc = [NSClassFromString(@"EMOMemberCenterVC") new];
        
    }else if ([title isEqualToString:@"红包明细"]){
        
        vc = [NSClassFromString(@"EMORedPakgDetailVC") new];
        

    }else if ([title isEqualToString:@"声音鉴定"]){
        
        vc = [NSClassFromString(@"EMOSoundIdentificationVC") new];

    }else if ([title isEqualToString:@"积分中心"]){
        
        vc = [NSClassFromString(@"EMOIntegralCenterVC") new];
        
    }else if ([title isEqualToString:@"家族广场"]){
        
        vc = [NSClassFromString(@"EMOFamilySquareVC") new];
        
    }else if ([title isEqualToString:@"收藏房间"]){
        
        vc = [NSClassFromString(@"EMOCollectionRoomsVC") new];

    }else if ([title isEqualToString:@"房间管理"]){
        
        vc = [NSClassFromString(@"EMOMineRoomsVC") new];
        
    }else if ([title isEqualToString:@"帮助"]){
        
        [EMOAPPTool toWebController:@"帮助中心" url:EMO_Help navi:YES];
        
    }else if ([title isEqualToString:@"关于我们"]){
        
        vc = [NSClassFromString(@"EMOAboutOurController") new];
        
    }else if ([title isEqualToString:@"设置"]){
        
        vc = [NSClassFromString(@"EMOSettingController") new];
        
    }else if ([title isEqualToString:@"礼物明细"]){
        
        vc = [NSClassFromString(@"EMOGiftDetailController") new];
        
    }
    
    if (vc) {
        
        vc.hidesBottomBarWhenPushed = YES;
        [self.navigationController pushViewController:vc animated:YES];

    }
    
}

@end
