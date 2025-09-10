//
//  EMOSingleChatVC.h
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOBaseController.h"
#import "EMORecordButton.h"
#import "EMORecordShowManager.h"
#import "EMOBaseGiftView.h"
#import "EMOChatGiftMessage.h"

NS_ASSUME_NONNULL_BEGIN

@interface EMOSingleChatVC : EMOBaseController<AVAudioRecorderDelegate,EMOBaseViewDelegate>

@property (weak, nonatomic) IBOutlet UIButton *voiceBtn;
@property (weak, nonatomic) IBOutlet UITextView *textView;
@property (weak, nonatomic) IBOutlet EMORecordButton *recordBtn;
@property (nonatomic, assign) EMORecordState currentRecordState;
/** <#statements#>  */
@property (nonatomic, strong) EMORecordShowManager   * voiceRecordCtrl;

@property (nonatomic, assign) long long lastMsgTimestamp;

@property (nonatomic, assign) long long lastMineMsgTimestamp;

@property (nonatomic, assign) BOOL    isSend;

@property (nonatomic, strong) RCMessage  * lastMsg;

@property (nonatomic, assign) long  oldMsgId;

@property (nonatomic, strong) NSDate *recordStartTime;
@property (nonatomic, strong) AVAudioRecorder *recorder;
@property (nonatomic, strong) NSTimer *recordTimer;

@property (nonatomic, strong) EMOUserInfo   * toUserInfo;

/** 礼物视图  */
@property (nonatomic, strong) EMOBaseGiftView   * giftsView;

@property (nonatomic, copy) NSString   * recommentId;

/** user id  */
@property (nonatomic, copy) NSString   * user_id;
/** name  */
@property (nonatomic, copy) NSString   * nickName;
/** 是否房间进入  */
@property (nonatomic, assign) BOOL    isRoomCome;

@property (nonatomic, strong) EMOOrderModel *  orderModel;

- (void)sendRecordFile:(NSString *)file duration:(int)duration;

-(void)uploadTagMessage;

@end

NS_ASSUME_NONNULL_END
