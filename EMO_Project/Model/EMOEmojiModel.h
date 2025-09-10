//
//  EMOEmojiModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@class EMOEmojiList;

@interface EMOEmojiModel : EMOBaseModel


@property (nonatomic, copy) NSString   * static_url;
@property (nonatomic, copy) NSString   * name;
@property (nonatomic, strong) NSMutableArray<EMOEmojiList *>   * emoji;

@end

@interface EMOEmojiList : EMOBaseModel

@property (nonatomic, copy) NSString   * static_url;
@property (nonatomic, copy) NSString   * animation_url;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    emoji_id;
/** <#statements#>  */
@property (nonatomic, copy) NSArray   * game_img_url;
/** 是否是游戏  */
@property (nonatomic, assign) NSInteger    is_game;

@end


NS_ASSUME_NONNULL_END
