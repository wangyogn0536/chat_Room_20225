//
//  EMOFaceEmojiModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOFaceEmojiModel : EMOBaseModel

/** <#statements#>  */
@property (nonatomic, copy) NSString   * face_name;
/** <#statements#>  */
@property (nonatomic, assign) NSInteger    face_id;

@end

NS_ASSUME_NONNULL_END
