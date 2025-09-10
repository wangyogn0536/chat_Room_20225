//
//  DDTableViewCell.h
//  EMO_Project
//
//  Created by 有事明天说 on 2025/9/10.
//

#import <UIKit/UIKit.h>
#import "EMOHomeRoomModel.h"

NS_ASSUME_NONNULL_BEGIN

@interface DDTableViewCell : UITableViewCell
@property (nonatomic, strong) EMOHomeRoomModel * model;

@end

NS_ASSUME_NONNULL_END
