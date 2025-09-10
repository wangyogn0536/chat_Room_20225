//
//  EMONobleModel.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMOBaseModel.h"

NS_ASSUME_NONNULL_BEGIN
@class EMOPrivilegeModel;

@interface EMONobleModel : EMOBaseModel


@property (nonatomic, copy) NSString   * nobleId;
@property (nonatomic, copy) NSString   * noble_id;

@property (nonatomic, copy) NSString   * name;

@property (nonatomic, copy) NSString   * icon_url;

@property (nonatomic, copy) NSString   * price;

@property (nonatomic, copy) NSString   * return_num;

@property (nonatomic, copy) NSString   * renew_price;

@property (nonatomic, copy) NSString   * renew_return_num;

@property (nonatomic, copy) NSString   * created_at;
@property (nonatomic, copy) NSString   * updated_at;
@property (nonatomic, copy) NSString   * end_time;

@property (nonatomic, assign) NSInteger   is_buy;

@property (nonatomic, assign) NSInteger    status;

@property (nonatomic, copy) NSArray <EMOPrivilegeModel *>  *  privilege_list;

@end

@interface EMOPrivilegeModel : EMOBaseModel
@property (nonatomic, copy) NSString   * icon_url;
@property (nonatomic, copy) NSString   * name;
@property (nonatomic, copy) NSString   * msgContent;
@property (nonatomic, copy) NSString   * is_have;

/** 特权未获得提示  */
@property (nonatomic, copy) NSString   * mg;
/** 特权说明  */
@property (nonatomic, copy) NSString   * content;
/** 特权开启图  */
@property (nonatomic, copy) NSString   * open;
/** 特权关闭图  */
@property (nonatomic, copy) NSString   * close;
/** 特权动效  */
@property (nonatomic, copy) NSString   * icon;

@end


NS_ASSUME_NONNULL_END

