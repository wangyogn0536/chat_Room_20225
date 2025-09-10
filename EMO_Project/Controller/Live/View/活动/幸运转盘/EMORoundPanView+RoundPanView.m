//
//  EMORoundPanView+RoundPanView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMORoundPanView+RoundPanView.h"

@implementation EMORoundPanView (RoundPanView)

- (void)requestLotteryInfo{
    WS(weakSelf);
    [EMONetWork emo_get:api_egg_info param:@{@"egg_tag":EMOAPPTool.shared.gameStr} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            weakSelf.dataArr = [EMOLotteryModel mj_objectArrayWithKeyValuesArray:response.data[@"reward_list"]];
            
            weakSelf.dataArr = (NSMutableArray *)[[weakSelf.dataArr reverseObjectEnumerator] allObjects];
            
            if (weakSelf.dataArr.count >= 0) {

//                EMOLotteryModel *model = EMOLotteryModel.new;
//                model.key_id=10010;
//                model.icon = @"EMO_chou_super_19";
//                [weakSelf.dataArr insertObject:model atIndex:0];
                
                NSInteger priceCount = [response.data[@"price"] integerValue];
                weakSelf.priceLab1.text = FORMAT(@"%zd",priceCount);
                weakSelf.priceLab2.text = FORMAT(@"%zd",priceCount * 10);
                weakSelf.priceLab3.text = FORMAT(@"%zd",priceCount * 100);

//                if ([EMOAPPTool.shared.gameStr isEqualToString:@"plp"])
//                {
//                    weakSelf.priceLab3.text = FORMAT(@"%zd",priceCount * 100);
//                }
                weakSelf.rule = response.data[@"rule"];
                
//                for (int i=0; i<8; i++) {
//
//                    EMOLotteryModel *model = weakSelf.dataArr[i];
//                    EMORoundItemView *item = weakSelf.itemArr[i];
//                    item.model = model;
//                }

            }else{
                HUD(@"客户端获取配置信息有误");
                return;
            }
            
        }
    }];
    
}


- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSInteger coin = [response.data[@"coin"] integerValue];
            weakSelf.totlaPriceLab.text = IntToString(coin);
            
        }
    }];
    
}




@end
