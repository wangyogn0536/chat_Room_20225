//
//  NSObject+EMONotifiEvent.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "NSObject+EMONotifiEvent.h"

@implementation NSObject (EMONotifiEvent)

- (void)EMOAddNotifiCationEvent{
        
    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(__EMO_notifyEvent:) name:EMOClassNameNotifi(self.class) object:nil];
}
 
- (void)EMORemoveNotificationEvent{
    [[NSNotificationCenter defaultCenter] removeObserver:self name:EMOClassNameNotifi(self.class) object:nil];

}

- (void)__EMO_notifyEvent:(NSNotification *)notify
{
    NSDictionary *dict = notify.userInfo;
    if([dict isKindOfClass:[NSDictionary class]] && [[dict objectForKey:@"_notify_event_type"] intValue] == 1){
        if([self respondsToSelector:@selector(EMONotificationEvent:param:)]){
            NSInteger event = [[dict objectForKey:@"_notify_event_event"] integerValue];
            NSDictionary *param = dict[@"_notify_event_param"];
            void (*EMO_msgsend)(id, SEL, NSInteger , NSDictionary *) = (void (*)(id, SEL, NSInteger , NSDictionary *))objc_msgSend;
            EMO_msgsend(self, @selector(EMONotificationEvent:param:), event, param);
        }
    }
}

@end
