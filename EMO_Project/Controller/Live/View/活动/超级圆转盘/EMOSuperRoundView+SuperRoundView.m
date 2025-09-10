//
//  EMOSuperRoundView+SuperRoundView.m
//  iOS_Project
//
//  Created by 张维 on 2021/11/24.
//

#import "EMOSuperRoundView+SuperRoundView.h"

@implementation EMOSuperRoundView (SuperRoundView)

- (void)requestLotteryInfo{
    
    [EMONetWork emo_get:api_egg_info param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            self.dataArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
            
            if (self.dataArr.count >= 7) {
                NSInteger index = self.dataArr.count - 7;
                
                for (int i = 0; i<index; i++) {
                    [self.dataArr removeObjectAtIndex:0];
                }
                
            }else{
                HUD(@"客户端获取配置信息有误");
                return;
            }
            
            EMOLotteryModel *model = EMOLotteryModel.new;
            model.icon = @"EMO_chou_pan_20";
            [self.dataArr insertObject:model atIndex:0];
            
            NSInteger priceCount = [response.data[@"price"] integerValue];

            self.priceLab1.text = FORMAT(@"%zd金币/次",priceCount);
            self.priceLab2.text = FORMAT(@"%zd金币/次",priceCount * 10);
            self.priceLab3.text = FORMAT(@"%zd金币/次",priceCount * 100);
            
            self.rule = response.data[@"rule"];
            
            for (int i=0; i<8; i++) {
                
                EMOLotteryModel *model = self.dataArr[i];
                EMORoundItemView *item = self.itemArr[i];
                item.model = model;
            }
        }
    }];
    
}


- (void)getWalletRequest{
    
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            NSInteger coin = [response.data[@"coin"] integerValue];
            self.totlaPriceLab.text = IntToString(coin);
            
        }
    }];
    
}

@end
