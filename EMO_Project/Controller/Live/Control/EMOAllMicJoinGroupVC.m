//
//  EMOAllMicJoinGroupVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/27.
//

#import "EMOAllMicJoinGroupVC.h"
#import "EMOScanGiftView.h"
#import "EMOWheatListView.h"

@interface EMOAllMicJoinGroupVC ()<EMOBaseViewDelegate>

@property (weak, nonatomic) IBOutlet UITextField *giftTF;
@property (weak, nonatomic) IBOutlet UITextField *micsTF;
@property (weak, nonatomic) IBOutlet UIImageView *imgView;
@property (weak, nonatomic) IBOutlet UISwitch *switchBtn;
@property (weak, nonatomic) IBOutlet UISwitch *registerBtn;
@property (weak, nonatomic) IBOutlet UIButton *saveBtn;
@property (weak, nonatomic) IBOutlet UIButton *updateBtn;

/** 选择礼物面板  */
@property (nonatomic, strong) EMOScanGiftView   * scanGiftView;
/** 选择麦位面板  */
@property (nonatomic, strong) EMOWheatListView   * wheatListView;

/** <#statements#>  */
@property (nonatomic, strong) EMOGiftModel   * giftModel;
/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * selectArr;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * imageStr;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isSwitch;
@property (nonatomic, assign) BOOL    isRegister;

@end

@implementation EMOAllMicJoinGroupVC

- (EMOScanGiftView *)scanGiftView{
    if (!_scanGiftView) {
        _scanGiftView = [[EMOScanGiftView alloc]initWithFrame:self.view.bounds];
        _scanGiftView.delegate = self;
        [self.view addSubview:_scanGiftView];
    }
    return _scanGiftView;
}

- (EMOWheatListView *)wheatListView{
    if (!_wheatListView) {
        _wheatListView = [[EMOWheatListView alloc]initWithFrame:self.view.bounds];
        _wheatListView.delegate = self;
        [self.view addSubview:_wheatListView];
    }
    return _wheatListView;
}

- (void)_viewSelect:(id)view obj:(id)obj index:(NSInteger)index{
    
    if (index == 0) {
        
        _giftModel = obj;
        
        _giftTF.text = FORMAT(@"%@(%zd金币)",_giftModel.name,_giftModel.price);
        
    }else{
        
        self.selectArr = obj;
        if (self.selectArr.count == self.dataArr.count) {
            _micsTF.text = @"全部麦位";
            return;
        }
        
        NSString *titleStr = @"";
        for (int i=0; i<self.selectArr.count; i++) {
            
            NSDictionary *dict = self.selectArr[i];
            
            if (i==0) {
                titleStr = dict[@"name"];
            }else{
                titleStr = FORMAT(@"%@、%@",titleStr,dict[@"name"]);
            }
            
        }
        _micsTF.text = titleStr;
        
    }
    
}

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"全麦加群";
    self.view.backgroundColor = FCOLOR(@"#F8F9FC");
    
    self.updateBtn.hidden = YES;
    
    self.imgView.userInteractionEnabled = YES;
    [self.imgView addTarget:self action:@selector(choosePhotoAction)];
    
    self.isSwitch = YES;
    
    self.registerBtn.on = NO;
    
    self.dataArr = @[
        @{
            @"name":@"房主麦位",
            @"wheat":@"0"
        },
        @{
            @"name":@"1号麦位",
            @"wheat":@"1"
        },
        @{
            @"name":@"2号麦位(贵宾位)",
            @"wheat":@"2"
        },
        @{
            @"name":@"3号麦位",
            @"wheat":@"3"
        },
        @{
            @"name":@"4号麦位",
            @"wheat":@"4"
        },
        @{
            @"name":@"5号麦位",
            @"wheat":@"5"
        },
        @{
            @"name":@"6号麦位",
            @"wheat":@"6"
        },
        @{
            @"name":@"7号麦位",
            @"wheat":@"7"
        },
        @{
            @"name":@"8号麦位",
            @"wheat":@"8"
        },
    
    ].mutableCopy;
    
    self.selectArr = @[].mutableCopy;
    [self requestEwnActivity];
    
}

- (void)requestEwnActivity{
    WS(weakSelf);
    [EMONetWork emo_post:api_ewm_activity param:@{@"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSDictionary *dict = response.data;
            if (dict.count > 0) {
                NSInteger ID = [response.data[@"gift_id"] integerValue];

                if (ID == 0) {
                    return;
                }
                
                weakSelf.switchBtn.on = [dict[@"status"] boolValue];
                weakSelf.isSwitch = [dict[@"status"] boolValue];

                NSArray *wheat = dict[@"wheat"];
                NSString *micStr = @"";

                for (int i=0; i<wheat.count; i++) {
                    NSInteger mic = [wheat[i] integerValue];
                    NSDictionary *wheatDic = weakSelf.dataArr[mic];

                    if (i==0) {
                        micStr = wheatDic[@"name"];
                    }else{
                        micStr = FORMAT(@"%@、%@",micStr,wheatDic[@"name"]);
                    }
                    
                    [weakSelf.selectArr addObject:wheatDic];
                }
                
                weakSelf.micsTF.text = micStr;
                
                weakSelf.imageStr = response.data[@"img_url"];
                [weakSelf.imgView emo_AFImage:weakSelf.imageStr placehoderImage:@""];
                weakSelf.updateBtn.hidden = YES;
                
                weakSelf.giftTF.text = FORMAT(@"%@(%zd金币)",dict[@"gift_name"],[dict[@"gift_price"] integerValue]);
                
                weakSelf.giftModel = EMOGiftModel.new;
                weakSelf.giftModel.id = ID;
                
            }
            
        }
    }];
    
}



- (IBAction)buttonClickAction:(UIButton *)sender {
    
    if (sender.tag == 1) {
        
        [self.scanGiftView startAnimation];
        
    }else if (sender.tag == 2){
        
        [self.wheatListView startAnimation];

    }else if (sender.tag == 3){
        
        [self choosePhotoAction];
        
    }else if (sender.tag == 4){
        
        if (!_giftModel) {
            HUD(@"请选择礼物");
            return;
        }
        
        if (self.selectArr.count == 0) {
            HUD(@"请选择麦位");
            return;
        }
        
        if (self.imageStr.length == 0) {
            HUD(@"请选择二维码");
            return;
        }
        
        
        NSString *titleStr = @"";
        for (int i=0; i<self.selectArr.count; i++) {
            
            NSDictionary *dict = self.selectArr[i];
            
            if (i==0) {
                titleStr = dict[@"wheat"];
            }else{
                titleStr = FORMAT(@"%@,%@",titleStr,dict[@"wheat"]);
            }
            
        }
        
        NSDictionary *dict = @{
            @"room_id":KIFISNULL(EMOLiveManager.shared.roomIdStr),
            @"gift_id":@(_giftModel.id),
            @"status":@(self.isSwitch),
            @"reset":@(self.isRegister),
            @"img_url":self.imageStr,
            @"wheat":titleStr
        };
        WS(weakSelf);
        [EMONetWork emo_post:api_ewm_activity_update param:dict succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
                
                HUD(@"操作成功");
                
                [weakSelf.navigationController popViewControllerAnimated:YES];
                
//                [EMOIMMSGProcess sendGroupCustomMessage:@"MSG_QMJQ" content:@"" groupID:[EMOAPPTool chatUserID:EMOLiveManager.shared.roomIdStr] fromUser:EMOUserInfo.new toUser:EMOUserInfo.new];

                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomHostUpdateActivity, @{});
                
            }
        }];
        
    }
}


- (void)choosePhotoAction{
    
    TZImagePickerController *vc = [[TZImagePickerController alloc]init];
    vc.maxImagesCount = 1;
    vc.alwaysEnableDoneBtn = NO;
    vc.allowPickingVideo = NO;
    vc.allowPickingGif = YES;
    vc.showSelectBtn = NO;
    vc.allowCrop = YES;
    vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
    vc.scaleAspectFillCrop = YES;
    vc.modalPresentationStyle = UIModalPresentationFullScreen;
    vc.allowTakePicture = YES;
    vc.allowCameraLocation = NO;
    [self presentViewController:vc animated:YES completion:nil];
    
    WeakSelf
    [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

        UIImage *image = photos[0];
        [weakSelf uploadImage:image];
        
    }];
    
}


- (void)uploadImage:(UIImage *)image{
    
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"image"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            NSString *imgUrl = response.data[@"file"];
            
            [self.imgView emo_AFImage:imgUrl placehoderImage:@""];
            
            self.updateBtn.hidden = YES;
            
            self.imageStr = imgUrl;
        }
        
    }];
    
}

- (IBAction)switchAction:(UISwitch *)sender {
    if (sender.tag == 0) {
        
        self.isSwitch = sender.on;

    }else{
        
        self.isRegister = sender.on;
        
    }
    
}

@end
