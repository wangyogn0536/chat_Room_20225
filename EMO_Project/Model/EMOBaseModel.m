//
//  EMOBaseModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOBaseModel.h"

@implementation EMOBaseModel

- (void)encodeWithCoder:(NSCoder *)aCoder{
    unsigned int count = 0;
    objc_property_t *propertys = class_copyPropertyList([self class], &count);
    for (int i = 0; i < count; i++) {
        const char *propertyName = property_getName(propertys[i]);
        NSString *name = [NSString stringWithUTF8String:propertyName];
        id value = [self valueForKey:name];
        [aCoder encodeObject:value forKey:name];
    }
    //class_copyPropertyList底层为C语言，所以我们一定要记得释放properties
    free(propertys);
}

- (id)initWithCoder:(NSCoder *)aDecoder{
    if (self = [super init]) {
        unsigned int count = 0;
        objc_property_t *propertys = class_copyPropertyList([self class], &count);
        for (int i = 0; i < count; i++) {
            const char *properName = property_getName(propertys[i]);
            NSString *name = [NSString stringWithUTF8String:properName];
            id value = [aDecoder decodeObjectForKey:name];
            [self setValue:value forKey:name];
        }
        //class_copyPropertyList底层为C语言，所以我们一定要记得释放properties
        free(propertys);
    }
    return self;
}

@end
