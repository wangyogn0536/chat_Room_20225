//
//  EMOMainEditUserInfoCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/23.
//

#import "EMOMainEditUserInfoCell.h"
#import "EMOUserEditPhotoCell.h"

#import "EMOEditUserIndividualityVC.h"
#import "EMOSoundTemperamentVC.h"


@interface EMOMainEditUserInfoCell ()<UICollectionViewDelegate,UICollectionViewDataSource,UITextFieldDelegate>
@property (weak, nonatomic) IBOutlet UIImageView *avatarView;
@property (weak, nonatomic) IBOutlet UITextField *nameTF;
@property (weak, nonatomic) IBOutlet UILabel *birthdayLab;
@property (weak, nonatomic) IBOutlet UILabel *cityLab;
@property (weak, nonatomic) IBOutlet UILabel *detailLab;
@property (weak, nonatomic) IBOutlet UIView *view;
@property (weak, nonatomic) IBOutlet UIButton *voiceBtn;
@property (weak, nonatomic) IBOutlet UICollectionView *collectionView;
@property (nonatomic, strong) NSMutableArray   * imgArr;

/** 是否形象照  */
@property (nonatomic, assign) BOOL    isPhotos;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * soundPath;
@property (weak, nonatomic) IBOutlet UILabel *timeLab;
@property (weak, nonatomic) IBOutlet UIButton *girlBtn;
@property (weak, nonatomic) IBOutlet UIButton *boyBtn;
@property (weak, nonatomic) IBOutlet UILabel *sexLab;

@end

@implementation EMOMainEditUserInfoCell

- (void)cellDataObj:(EMOUserInfoModel *)model{
    
    self.nickname = model.nickname;
    
    [_avatarView emo_AFImage:model.avatar placehoderImage:DEFAULT_USERHEAD];
    _nameTF.text = model.nickname;
    _birthdayLab.text = model.birth;
    _cityLab.text = model.city;
    self.province=model.province;
    self.city=model.city;
    _detailLab.text = model.autograph;
//    _timeLab.text = FORMAT(@"%d''",model.voice_time);
//    _soundPath = model.voice_sign;
    

    [self.imgArr addObjectsFromArray:model.album_url];
    [self.collectionView reloadData];
    
    if (model.sex_lock) {
        
        _boyBtn.hidden = YES;
        _girlBtn.hidden = YES;
        
        _sexLab.hidden = NO;
        _sexLab.text = model.sex == 1? @"男":@"女";
    }else{
        
        if (model.sex == 2) {
            _boyBtn.selected = NO;
            _girlBtn.selected = YES;
        }else{
            _girlBtn.selected = NO;
            _boyBtn.selected = YES;
        }
        
    }
    
    [self uplodPhotoServer];
    
    self.isEdit = NO;
    
}
- (IBAction)genderEditAction:(UIButton *)sender {
    
    self.isEdit = YES;

    _boyBtn.selected = NO;
    _girlBtn.selected = NO;

    sender.selected = YES;
    
    self.sex = sender.tag;

}


- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    _sexLab.hidden = YES;
    
    self.contentView.backgroundColor = FCOLOR(@"#F7F7F7");

    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.itemSize = SIZE(90, 90);
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumLineSpacing = 10;
    layout.minimumInteritemSpacing = 0;
    
    _collectionView.collectionViewLayout = layout;
    _collectionView.delegate = self;
    _collectionView.dataSource = self;
    _collectionView.contentInset = UIEdgeInsetsMake(0, 15, 0, 15);
    [_collectionView registerNib:[UINib nibWithNibName:@"EMOUserEditPhotoCell" bundle:nil] forCellWithReuseIdentifier:@"EMOUserEditPhotoCell"];
    _collectionView.showsVerticalScrollIndicator = NO;
    _nameTF.delegate = self;
    
    [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];

    _imgArr = @[].mutableCopy;
}

- (void)dealloc{
    [NOTIFICATIONCENTER removeObserver:self];
    
    [EMORecordPlayManager instance].currentPlayUrl = @"";
    [[EMORecordPlayManager instance] stop];
    [EMORecordPlayManager instance].imgView = nil;
}

-(void)textEditChanged:(NSNotification *)notification{
    
    UITextField *textField = (UITextField *)notification.object;

    NSString *toBeString = textField.text;
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage]; // 键盘输入模式
    if ([lang isEqualToString:@"zh-Hans"]) { //简体中文输入，包括简体拼音，健体五笔，简体手写
        UITextRange *selectedRange = [textField markedTextRange];
        //获取高亮部分
        UITextPosition *position = [textField positionFromPosition:selectedRange.start offset:0];
        //没有高亮选择的字，则对已输入的文字进行字数统计和限制
        if (!position) {
            if(toBeString.length > 10) {
                textField.text = [toBeString substringToIndex:10];
                HUD(@"昵称不能超过10个字符");
            }

        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 10) {
            textField.text= [toBeString substringToIndex:10];
            HUD(@"昵称不能超过10个字符");
        }
    }
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];;

}

- (void)textFieldDidEndEditing:(UITextField *)textField{
    
    if (textField.text.length < 2) {
        HUD(@"昵称长度不得小于两位");
        return;
    }
    
    if (textField.text.length>1) {

        self.nickname = textField.text;
        self.isEdit = YES;
    }
    
}


- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOUserEditPhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOUserEditPhotoCell" forIndexPath:indexPath];
    
    if (indexPath.section == 0) {
        
        cell.imgView.image = IMAGE(@"EMO_mine_18");
        cell.deleteBtn.hidden = YES;
        
    }else{
        
        cell.deleteBtn.hidden = NO;

        NSString *imgStr = self.imgArr[indexPath.row];
        
        [cell.imgView emo_AFImage:imgStr placehoderImage:@""];
        
    }
    
    WeakSelf
    cell.deleteCallBack = ^(EMOUserEditPhotoCell * _Nonnull deleteCell) {
        NSIndexPath *deletePath = [weakSelf.collectionView indexPathForCell:deleteCell];
        
        [weakSelf.imgArr removeObjectAtIndex:deletePath.row];
        [weakSelf.collectionView reloadData];
        
        [weakSelf uplodPhotoServer];
    };
    
    return cell;
}



- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (section==0) {
        return 1;
    }
    return self.imgArr.count;
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    return 2;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (indexPath.section == 0) {
        
        if (self.imgArr.count>=10)
        {
            HUD(@"最多上传十张照片");
            return;
        }
        self.isPhotos = YES;
        
        [self choosePhotoAction];
    }
    
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section{
    if (section == 0) {
        return CGSizeMake(0.01, 90);
    }
    return CGSizeMake(10, 90);
}

- (IBAction)playAudioAction:(UIButton *)sender {
    if (_soundPath.length == 0) {
        HUD(@"未上传声音签名");
        return;
    }
    
    if (_voiceBtn.selected == YES) {
        [[EMORecordPlayManager instance] stop];
        [EMORecordPlayManager instance].currentPlayUrl = @"";
        self.voiceBtn.selected = NO;
        return;
    }
    
    WeakSelf
    [[EMORecordPlayManager instance] playWithUrlStr:_soundPath success:^(BOOL success) {
        
        weakSelf.voiceBtn.selected = YES;
        [EMORecordPlayManager instance].currentPlayUrl = weakSelf.soundPath;

    } complete:^(NSError * _Nonnull error) {
        
        [EMORecordPlayManager instance].currentPlayUrl = @"";
        weakSelf.voiceBtn.selected = NO;
        
    }];
    
}


- (IBAction)buttonAction:(UIButton *)sender {
    
    WS(weakSelf);

    if (sender.tag == 1) {
        
        self.isPhotos = NO;

        [self choosePhotoAction];
        
    }else if (sender.tag == 2){
        
        [self chooseDateAction];
        
    }else if (sender.tag == 3){
        
        [self chooseCithAction];
        
    }else if (sender.tag == 4){
        
        EMOEditUserIndividualityVC *vc = [EMOEditUserIndividualityVC new];
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        vc.saveAutographBack = ^(NSString * _Nonnull autograph) {
                        
            weakSelf.autograph = autograph;
            
            weakSelf.isEdit = YES;
            
            weakSelf.detailLab.text = autograph;
        };
        
    }else if (sender.tag == 5){
        
        EMOSoundTemperamentVC *vc = [EMOSoundTemperamentVC new];
        [EMOCommenMethods.currentVC.navigationController pushViewController:vc animated:YES];
        vc.saveSoundIdentificationBack = ^(NSString * _Nonnull soundPath, int time) {
            weakSelf.timeLab.text = FORMAT(@"%d‘’",time);
            weakSelf.soundPath = soundPath;
            
            weakSelf.voice_time = time;
            weakSelf.voice_sign = soundPath;
            
            weakSelf.isEdit = YES;
        };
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

    [EMOCommenMethods.currentVC presentViewController:vc animated:YES completion:nil];
    
    WS(weakSelf);
    [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

        UIImage *image = photos[0];
               
        [weakSelf uploadImage:image];
        
        if (!weakSelf.isPhotos) {
            weakSelf.avatarView.image = image;
        }
        
    }];
    

}

- (void)uploadImage:(UIImage *)image{
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":self.isPhotos?@"album":@"avatar"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc) {
            
            if (weakSelf.isPhotos) {
                
                [weakSelf.imgArr insertObject:response.data[@"file"] atIndex:0];
                // 上传后台
                [weakSelf uplodPhotoServer];
                
                // 更新UI
                [weakSelf.collectionView reloadData];
                
            }else{
                
                weakSelf.avatar = response.data[@"file"];
                weakSelf.isEdit = YES;
            }
            
        }
        
    }];
    
}

- (void)uplodPhotoServer{
    
    NSString *photoStr = @"";
    
    for (int i=0; i<self.imgArr.count; i++) {
        if (i==0) {
            photoStr = self.imgArr[i];
        }else{
            photoStr = FORMAT(@"%@,%@",photoStr,self.imgArr[i]);
        }
    }
    
    self.img_list = photoStr;
    self.isEdit = YES;
}


- (void)chooseDateAction{
    
    // 1.创建日期选择器
    BRDatePickerView *datePickerView = [[BRDatePickerView alloc]init];
    // 2.设置属性
    datePickerView.pickerMode = BRDatePickerModeYMD;
    datePickerView.title = @"选择日期";
    datePickerView.selectDate = [NSDate br_setYear:1996 month:6 day:1];
    datePickerView.minDate = [NSDate br_setYear:1960 month:1 day:1];
    datePickerView.maxDate = [NSDate br_setYear:2022 month:12 day:31];
    datePickerView.isAutoSelect = YES;
    datePickerView.pickerStyle = [self customStyle];;
    [datePickerView show];
    
    WeakSelf
    datePickerView.resultBlock = ^(NSDate *selectDate, NSString *selectValue) {
        NSLog(@"选择的值：%@", selectValue);
        
        weakSelf.birth = selectValue;
        
        weakSelf.birthdayLab.text = selectValue;
        
        weakSelf.isEdit = YES;
    };
    

}

- (void)chooseCithAction{
    
    /// 地址选择器
    BRAddressPickerView *addressPickerView = [[BRAddressPickerView alloc]init];
    addressPickerView.pickerMode = BRAddressPickerModeCity;
    addressPickerView.title = @"选择地区";
    addressPickerView.isAutoSelect = YES;
    addressPickerView.selectValues = @[KIFISNULL(self.province), KIFISNULL(self.city)];
    addressPickerView.pickerStyle = [self customStyle];
    [addressPickerView show];
    
    WeakSelf
    addressPickerView.resultBlock = ^(BRProvinceModel *province, BRCityModel *city, BRAreaModel *area) {
        
        weakSelf.city = city.name;
        
        weakSelf.province = province.name;
        
        weakSelf.cityLab.text = city.name;
        
        weakSelf.isEdit = YES;
    };
    
}

- (BRPickerStyle *)customStyle{
    // 设置自定义样式
    BRPickerStyle *customStyle = [[BRPickerStyle alloc]init];
    
    customStyle.maskColor = RGBS(0x000000, 0.4);
    customStyle.topCornerRadius = 15;
    customStyle.alertViewColor = UIColor.whiteColor;
    customStyle.hiddenShadowLine = YES;
    customStyle.paddingBottom = kTabBottomHeight;
    customStyle.titleBarColor = UIColor.whiteColor;
    customStyle.titleBarHeight = 60;
    customStyle.hiddenTitleLine = YES;
    
    customStyle.titleTextColor = UIColor.blackColor;
    customStyle.titleTextFont = PFSCMedium(15);
    
    customStyle.cancelTextColor = FCOLOR(@"#929292");
    customStyle.cancelTextFont = PFSCMedium(15);
    customStyle.cancelBtnFrame = FRAME(0, 0, 80, 60);
    
    customStyle.doneTextColor = FCOLOR(@"#8886FF");
    customStyle.doneTextFont = PFSCMedium(15);
    customStyle.doneBtnFrame = FRAME(KSCREEN_W-80, 0, 80, 60);
    
    customStyle.pickerHeight = 310+kTabBottomHeight;
    customStyle.pickerTextColor = FCOLOR(@"#989898");
    customStyle.pickerColor = UIColor.whiteColor;
    customStyle.selectRowTextColor = [UIColor blackColor];
    customStyle.selectRowTextFont = PFSCBold(16);
    customStyle.separatorColor = [UIColor clearColor];
    return customStyle;
}



@end
