//
//  EMORoomChatModel.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMORoomChatModel.h"

@implementation EMORoomChatModel

- (EMOIMMSGType)imType{
    
    if ([self.opt isEqualToString:@"TEXT_MSG"]) {
        
        return TEXT_MSG;
        
    }else if ([self.opt isEqualToString:@"GIFT"]){
        
        return GIFT;
        
    }else if ([self.opt isEqualToString:@"GiftRecord"]){
        
        return GIFTRECORD;
        
    }else if ([self.opt isEqualToString:@"ROOM_GIFT"]){
        
        return ROOM_GIFT;
        
    }else if ([self.opt isEqualToString:@"JOIN_CHAT"]){
        
        return JOIN_CHAT;
        
    }else if ([self.opt isEqualToString:@"UP_TO_MIC"]){
        
        return UP_TO_MIC;
        
    }else if ([self.opt isEqualToString:@"DOWN_FROM_MIC"]){
        
        return DOWN_FROM_MIC;
        
    }else if ([self.opt isEqualToString:@"CLOSE_SCREEN"]){
        
        return CLOSE_SCREEN;
        
    }else if ([self.opt isEqualToString:@"LOCK_WHEAT"]){
        
        return LOCK_WHEAT;
        
    }else if ([self.opt isEqualToString:@"UN_LOCK_WHEAT"]){
        
        return UN_LOCK_WHEAT;
        
    }else if ([self.opt isEqualToString:@"CLOSE_ROOM"]){
        
        return CLOSE_ROOM;
        
    }else if ([self.opt isEqualToString:@"KICKING_DOWN_MIC"]){
        
        return KICKING_DOWN_MIC;
        
    }else if ([self.opt isEqualToString:@"CLOSE_CHARM"]){
        
        return CLOSE_CHARM;
        
    }else if ([self.opt isEqualToString:@"OPEN_CHARM"]){
        
        return OPEN_CHARM;
        
    }else if ([self.opt isEqualToString:@"CLOSE_COUNTDOWN"]){
        
        return CLOSE_COUNTDOWN;
        
    }else if ([self.opt isEqualToString:@"COUNTDOWN"]){
        
        return COUNTDOWN;
        
    }else if ([self.opt isEqualToString:@"EXIT_ROOM"]){
        
        return EXIT_ROOM;
        
    }else if ([self.opt isEqualToString:@"CUSTOM_FACE_MSG"]){
        
        return CUSTOM_FACE_MSG;
        
    }else if ([self.opt isEqualToString:@"CLEAR_CHARM"]){
        
        return CLEAR_CHARM;
        
    }else if ([self.opt isEqualToString:@"AT_TEXT_MSG"]){
        
        return AT_TEXT_MSG;
        
    }else if ([self.opt isEqualToString:@"HOLD_WHEAT"]){
        
        return HOLD_WHEAT;
        
    }else if ([self.opt isEqualToString:@"APPLY_ROOM_COUNT"]){
        
        return APPLY_ROOM_COUNT;
        
    }else if ([self.opt isEqualToString:@"WHEAT_TYPE"]){
        
        return WHEAT_TYPE;
        
    }else if ([self.opt isEqualToString:@"WHEAT_MIKE"]){
        
        return WHEAT_MIKE;
        
    }else if ([self.opt isEqualToString:@"MANAGER_OPERATE"]){
        
        return MANAGER_OPERATE;
        
    }else if ([self.opt isEqualToString:@"KICK_ROOM"]){
        
        return KICK_ROOM;
        
    }else if ([self.opt isEqualToString:@"SWITCH_MIC"]){
        
        return SWITCH_MIC;
        
    }else if ([self.opt isEqualToString:@"ROOM_EDIT"]){
        
        return ROOM_EDIT;
        
    }else if ([self.opt isEqualToString:@"COLLECT_ROOM"]){
        
        return COLLECT_ROOM;
        
    }else if ([self.opt isEqualToString:@"NOTE"]){
        
        return NOTE;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_SMALL_GIFT"]){
        
        return FULL_SERVICE_SMALL_GIFT;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_RED_PAKG"]){
        
        return FULL_SERVICE_RED_PAKG;
        
    }else if ([self.opt isEqualToString:@"RED_PAKG_EMPTY"]){
        
        return RED_PAKG_EMPTY;
        
    }else if ([self.opt isEqualToString:@"ROOM_HEAT_UPDATE"]){
        
        return ROOM_HEAT_UPDATE;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_LOTTERY_NOTICE"]){
        
        return FULL_SERVICE_LOTTERY_NOTICE;
        
    }else if ([self.opt isEqualToString:@"ROOM_LOTTERY"]){
        
        return ROOM_LOTTERY;
        
    }else if ([self.opt isEqualToString:@"USER_INFO_UPDATE"]){
        
        return USER_INFO_UPDATE;
        
    }else if ([self.opt isEqualToString:@"IM_USER_INFO_UPDATE"]){
        
        return IM_USER_INFO_UPDATE;
        
    }else if ([self.opt isEqualToString:@"CUSTOM_GAME_FACE_MSG"]){
        
        return CUSTOM_GAME_FACE_MSG;
        
    }else if ([self.opt isEqualToString:@"MANGHE_GIFT"]){
        
        return MANGHE_GIFT;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_SMALL_VERSION"]){
        
        return FULL_SERVICE_SMALL_VERSION;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_ROTOR_NOTICE"]){
        
        return FULL_SERVICE_ROTOR_NOTICE;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_GASHAPON_NOTICE"]){
        
        return FULL_SERVICE_GASHAPON_NOTICE;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_GASHAPONSENIOR_NOTICE"]){
        
        return FULL_SERVICE_GASHAPONSENIOR_NOTICE;
        
    }else if ([self.opt isEqualToString:@"FULL_MSG_CQ"]){
        
        return FULL_MSG_CQ;
        
    }else if ([self.opt isEqualToString:@"FULL_MSG_QMCQ"]){
        
        return FULL_MSG_QMCQ;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_PROPHESYGUESSING_START"]){
        
        return FULL_SERVICE_PROPHESYGUESSING_START;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_PROPHESYGUESSING_OPEN_END"]){
        
        return FULL_SERVICE_PROPHESYGUESSING_OPEN_END;
        
    }else if ([self.opt isEqualToString:@"FULL_SERVICE_PROPHESYGUESSING_OPEN"]){
        
        return FULL_SERVICE_PROPHESYGUESSING_OPEN;
        
    }else if ([self.opt isEqualToString:@"FULL_MSG_PARTICIPATE"]){
        
        return FULL_MSG_PARTICIPATE;
        
    }else if ([self.opt isEqualToString:@"USER_SEATURL_UPDATE"]){
        
        return USER_SEATURL_UPDATE;
        
    }
    
    
    return DEFAULT;
    
}


@end
