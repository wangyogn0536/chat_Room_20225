//
//  EMOReporTableCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/11.
//

#import "EMOReporTableCell.h"
#import "EMOReportPhotoCell.h"

@interface EMOReporTableCell ()<UITextViewDelegate,UICollectionViewDelegate,UICollectionViewDataSource>

/* <#statements#> **/
@property (nonatomic, strong) UIButton   * senderBtn;
@property (weak, nonatomic) IBOutlet UITextView *textView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;

@property (weak, nonatomic) IBOutlet UIButton *btn_1;
@property (weak, nonatomic) IBOutlet UIButton *btn_2;
@property (weak, nonatomic) IBOutlet UIButton *btn_3;
@property (weak, nonatomic) IBOutlet UIButton *btn_4;
@property (weak, nonatomic) IBOutlet UIButton *btn_5;
@property (weak, nonatomic) IBOutlet UIButton *submitBtn;

@property (weak, nonatomic) IBOutlet UILabel *titleLab;
@property (weak, nonatomic) IBOutlet UICollectionView *collectView;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * imgStr;

@end

@implementation EMOReporTableCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    self.backgroundColor = FCOLOR(@"#F7F7F7");
    
    _textView.placeholderColor = FCOLOR(@"#929292");
    _textView.placeholder = @"补充详细举报原因~";
    
    _textView.delegate = self;
    
    _submitBtn.selected = YES;
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.itemSize = SIZE(80, 90);
    layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
    layout.minimumLineSpacing = 0;
    layout.minimumInteritemSpacing = 0;
    self.collectView.collectionViewLayout = layout;
    self.collectView.delegate = self;
    self.collectView.dataSource = self;
    [self.collectView registerNib:[UINib nibWithNibName:@"EMOReportPhotoCell" bundle:nil] forCellWithReuseIdentifier:@"EMOReportPhotoCell"];
    
    _dataArr = @[].mutableCopy;
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

- (void)setTitleStr:(NSString *)titleStr{
    _titleStr = titleStr;
    if ([titleStr isEqualToString:@"踢出房间"]) {
        [_btn_1 setTitle:@" 10分钟" forState:0];
        [_btn_2 setTitle:@" 60分钟" forState:0];
        [_btn_3 setTitle:@" 24小时" forState:0];
        [_btn_4 setTitle:@" 7天" forState:0];
        [_btn_5 setTitle:@" 30天" forState:0];

        _titleLab.text = @"请选择踢出时长";
    }
    
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag < 6) {
        if (_senderBtn) {
            _senderBtn.selected = NO;
        }
        
        sender.selected = YES;
        _senderBtn = sender;
    }
    
    if (sender.tag == 7){ // 提交
        
        if (!_senderBtn) {
            if ([_titleLab.text isEqualToString:@"请选择踢出时长"]) {
                HUD(@"请选择踢出时长");
            }else{
                HUD(@"请选择举报原因");
            }
            return;
        }
        
        if (_imgStr == nil && _textView.text.length == 0) {
            if ([_titleLab.text isEqualToString:@"请选择踢出时长"]) {
                HUD(@"请输入踢出原因或者上传截图");
            }else{
                HUD(@"请输入举报原因或者上传截图");
            }
            return;
        }
        
        if ([_titleLab.text isEqualToString:@"请选择踢出时长"]) {
            [self requestAction];
        }else{
            HUD(@"操作成功");
            [EMOCommenMethods.currentVC.navigationController popViewControllerAnimated:YES];
        }
        
    }
    
    
}


- (void)requestAction{
    
    NSString *apiStr;
    NSDictionary *dict;
    
    for (NSString *titleStr in self.dataArr) {
        
        if (_imgStr.length == 0) {
            _imgStr = titleStr;
        }else{
            _imgStr = FORMAT(@"%@,%@",_imgStr,titleStr);
        }
        
    }
    
    if ([_titleStr isEqualToString:@"踢出房间"]) {
        
        apiStr = api_kick_our_room;
        
        dict = @{
            @"room_id": @(_room_id),
            @"user_id": @(_user_id),
            @"time" : @(_senderBtn.tag),
            @"reason": _textView.text.length == 0? @"" : _textView.text,
            @"screenshot":_imgStr == nil?  @"":_imgStr
        };
    }
    WS(weakSelf);
    [EMONetWork emo_post:apiStr param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            if ([weakSelf.titleStr isEqualToString:@"踢出房间"]) {

                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomKickOut, @{@"model":self.userModel});
            }else{
                
            }
            [EMOCommenMethods.currentVC.navigationController popViewControllerAnimated:YES];
        }
    }];
    
}


- (void)uploadImage:(UIImage *)image{
    WS(weakSelf);
    [EMONetWork EMO_updateImage:@[image].mutableCopy api:api_system_upload param:@{@"path":@"image"} succ:^(EMOResponse * _Nonnull response) {
       
        if (response.isSucc&&!CheckDictNull(response.data)) {
            
            [weakSelf.dataArr addObject:response.data[@"file"]];

            [weakSelf.collectView reloadData];
        }
        
    }];
    
}

- (void)textViewDidChange:(UITextView *)textView{

    int num = 200;
    
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage];
    if ([lang isEqualToString:@"zh-Hans"]) {
        UITextRange *selectedRange = [textView markedTextRange];
        UITextPosition *position = [textView positionFromPosition:selectedRange.start offset:0];
        if (!position) {
            if(textView.text.length > num) {
                textView.text = [textView.text substringToIndex:num];
                HUD(FORMAT(@"文字不得超过%d个字",num));
            }
        }else{
            return;
        }
    }else{
        if (textView.text.length > num) {
            textView.text= [textView.text substringToIndex:num];
            HUD(FORMAT(@"文字不得超过%d个字",num));
        }
    }
    
    _numLab.text = FORMAT(@"%zd/200",textView.text.length);
    
}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOReportPhotoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOReportPhotoCell" forIndexPath:indexPath];
    
    if (indexPath.section == 0) {
        
        cell.deleteBtn.hidden = YES;
        cell.imgView.image = IMAGE(@"EMO_update_img");
        
    }else{
        
        cell.deleteBtn.hidden = NO;
        [cell.imgView emo_AFImage:self.dataArr[indexPath.row] placehoderImage:@"EMO_update_img"];
        
    }
    
    WeakSelf
    cell.deleteButtonAction = ^(id  _Nonnull view) {
        [weakSelf deleteAction:(EMOReportPhotoCell *)view];
    };
    
    return cell;
}

- (void)deleteAction:(EMOReportPhotoCell *)cell{
    
    NSIndexPath *indexPath = [self.collectView indexPathForCell:cell];
    
    [self.dataArr removeObjectAtIndex:indexPath.row];
    
    [self.collectView reloadData];
    
}

- (NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView{
    
    return 2;
    
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    if (section == 0) {
        return self.dataArr.count == 3? 0:1;
    }
    return self.dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (indexPath.section == 0) {
     
        TZImagePickerController *vc = [[TZImagePickerController alloc]init];
        vc.maxImagesCount = 1;
        vc.alwaysEnableDoneBtn = NO;
        vc.allowPickingVideo = NO;
        vc.allowPickingGif = YES;
        vc.showSelectBtn = NO;
        vc.allowCrop = NO;
        vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
        vc.scaleAspectFillCrop = YES;
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        vc.allowTakePicture = YES;
        vc.allowCameraLocation = NO;
        [EMOCommenMethods.currentVC presentViewController:vc animated:YES completion:nil];
        
        WeakSelf
        [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {

            UIImage *image = photos[0];
            [weakSelf uploadImage:image];
            
        }];
        
    }
    
}

@end
