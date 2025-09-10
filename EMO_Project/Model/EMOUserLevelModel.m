//
//  EMOUserLevelModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMOUserLevelModel.h"

@implementation EMOUserLevelModel

+ (NSDictionary *)mj_replacedKeyFromPropertyName {
    return @{@"leverId":@"id"};
}
- (void)mj_didConvertToObjectWithKeyValues:(NSDictionary *)keyValues
{
    self.level_num_exp =[NSMutableArray array];
    
    NSDictionary * optionDic =keyValues[@"level_num_exp"];

    if (!CheckDictNull(optionDic))
    {
        NSMutableArray * keys =[NSMutableArray arrayWithArray:[optionDic allKeys]];
        
        [self bubbleAscSortWithArray:keys];

        for (NSString * md5Key in keys)
        {
            NSString * valueStr =[optionDic valueForKey:md5Key];
            
            NSString * keyValue =FORMAT(@"%@:%@",md5Key,valueStr);
            [self.level_num_exp addObject:keyValue];
        }
    }
    
}

- (void)bubbleAscSortWithArray:(NSMutableArray *)array
{
    for (int i = 0; i < array.count; i++) {
        for (int j = 0; j < array.count - i-1; j++) {
            if ([array[j] intValue] > [array[j + 1] intValue]) {
                int tmp = [array[j] intValue];
                array[j] = array[j + 1];
                array[j + 1] = IntToString(tmp);
            }
        }
    }
}

@end
