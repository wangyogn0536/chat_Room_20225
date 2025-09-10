//
//  EMORoomEditOtherCell.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMOBaseTableCell.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMORoomEditOtherCell : EMOBaseTableCell

/** 房间详情  */
@property (nonatomic, strong) EMORoomModel   * roomDetailModel;

/** 房间公告  */
@property (nonatomic, copy) NSString   * noteStr;

@property (weak, nonatomic) IBOutlet UITextView *textView;


@end

NS_ASSUME_NONNULL_END
