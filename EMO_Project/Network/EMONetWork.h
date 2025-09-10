//
//  EMONetWork.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import <Foundation/Foundation.h>

@class EMOResponse;
NS_ASSUME_NONNULL_BEGIN

typedef void (^EMONetworkSucc)(EMOResponse * response);
typedef void (^EMOTimesTamp)(NSInteger timestamp);

@interface EMONetWork : NSObject

+ (void)emo_get:(NSString *)path param:(NSDictionary*)param succ:(EMONetworkSucc)succ;

+ (void)emo_post:(NSString*)path param:(NSDictionary*)param succ:(EMONetworkSucc)succ;

+ (void)EMO_updateImage:(NSMutableArray *)images api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ;

+ (void)EMO_updateAudio:(NSData *)audioData api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ;

+ (void)EMO_updateVideo:(NSData *)audioData api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ;


@end

NS_ASSUME_NONNULL_END
