//
//  EMOBaseCreatRoomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/21.
//

#import "EMOBaseCreatRoomView.h"
#import "UICollectionViewLeftAlignedLayout.h"
#import "EMOBaseCreatRoomCell.h"

@interface EMOBaseCreatRoomView ()<UICollectionViewDelegateFlowLayout,UICollectionViewDataSource>
@property (nonatomic, strong)UICollectionView *collectionView;

/* <#statements#> **/
@property (nonatomic, strong) UITextField   * nameTF;
/* <#statements#> **/
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

@end

@implementation EMOBaseCreatRoomView

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewLeftAlignedLayout *layout = [[UICollectionViewLeftAlignedLayout alloc]init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.sectionInset = UIEdgeInsetsMake(0, 25, 0, 20);
        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        [_collectionView registerClass:[EMOBaseCreatRoomCell class] forCellWithReuseIdentifier:@"item"];
        _collectionView.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:_collectionView];
    }
    return _collectionView;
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
            if(toBeString.length > 20) {
                textField.text = [toBeString substringToIndex:20];
                HUD(@"不能超过20个字符");
            }

        }
        //有高亮选择的字符串，则暂不对文字进行统计和限制
        else{
            return;
        }
    }
    //中文输入法以外的直接对其统计限制即可，不考虑其他语种情况：emoji表情、en-US
    else{
        if (toBeString.length > 20) {
            textField.text= [toBeString substringToIndex:20];
            HUD(@"不能超过20个字符");
        }
    }
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];

}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(380 + kTabBottomHeight);
            make.height.mas_equalTo(380 + kTabBottomHeight);
        }];
        
        UILabel *typeLab = [UILabel labelWithText:@"选择房间类型" font:PFSCMedium(13) textColor:@"#9EA3BB" textAlignment:NSTextAlignmentLeft];
        [self.mainView addSubview:typeLab];
        
        UILabel *nameLab = [UILabel labelWithText:@"房间名称" font:PFSCMedium(13) textColor:@"#9EA3BB" textAlignment:NSTextAlignmentLeft];
        [self.mainView addSubview:nameLab];
        
        [typeLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(26);
            make.top.mas_equalTo(34);
            make.height.mas_equalTo(20);
        }];
        
        [nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(26);
            make.top.mas_equalTo(typeLab.mas_bottom).offset(160);
            make.height.mas_equalTo(20);
        }];
        
        UIView *view = [[UIView alloc]init];
        view.backgroundColor = FCOLOR(@"#F2F1FC");
        view.yy_radius = 25;
        [self.mainView addSubview:view];
        
        UITextField *nameTF = [[UITextField alloc]init];
        nameTF.attributedPlaceholder = [NSString attributed:@"请输入房间名称" color:FCOLOR(@"#C8CCDD") font:PFSCMedium(13)];
        nameTF.font = PFSCMedium(13);
        nameTF.textColor = UIColor.blackColor;
        [view addSubview:nameTF];
        _nameTF = nameTF;
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(25);
            make.right.mas_equalTo(-25);
            make.height.mas_equalTo(50);
            make.top.mas_equalTo(nameLab.mas_bottom).offset(13);
        }];
        
        [nameTF mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(15);
            make.right.mas_equalTo(-15);
            make.top.bottom.mas_equalTo(0);
        }];
        
        UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(14) title:@"开启房间"];
        [submitBtn setBackgroundImage:IMAGE(@"EMO_creat_back_btn") forState:0];
        [submitBtn addTarget:self action:@selector(creatAction) forControlEvents:UIControlEventTouchUpInside];
        submitBtn.yy_radius = 25;
        submitBtn.backgroundColor = FCOLOR(@"#8886FF");
        [self.mainView addSubview:submitBtn];
        
        [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(view.mas_bottom).offset(25);
        }];
        

        [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(typeLab.mas_bottom).offset(18);
            make.height.mas_equalTo(120);
        }];
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
        
        [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];
        
        self.selectIndex = -1;
        [self getChannelRequest];
    }
    return self;
}

- (void)getChannelRequest{
    WS(weakSelf);
    [EMONetWork emo_post:api_channel_list param:@{@"type":@"1"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.dataArr = response.data;
            
            [weakSelf.collectionView reloadData];
        }
    }];
    
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArr.count;
}
-(__kindof UICollectionViewCell*)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    EMOBaseCreatRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"item" forIndexPath:indexPath];

    if (!CheckArrayNull(self.dataArr))
    {
        NSDictionary *dict = self.dataArr[indexPath.row];
         
        cell.labelStr = dict[@"name"];

    }
    
    if (_selectIndex == indexPath.row) {
        cell.lab_standard.backgroundColor = [UIColor colorWithRed:250/255.0 green:200/255.0 blue:210/255.0 alpha:1];
    }else{
        cell.lab_standard.backgroundColor = FCOLOR(@"#F2F1FC");
    }
    
    return cell;
}
- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{

    NSDictionary *dict = self.dataArr[indexPath.row];
         
    CGFloat itemWidth = [dict[@"name"] widthWithFont:PFSCMedium(14) lineSpace:0 size:CGSizeMake(MAXFLOAT, 30)]+28;
    
    return CGSizeMake(itemWidth, 30);
}


-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
   
    _selectIndex = indexPath.row;
    [collectionView reloadData];
    
}



- (void)closeView{
    [super closeView];
    
    [self.nameTF resignFirstResponder];
    
}

- (void)creatAction{
    
    if (self.nameTF.text.length == 0) {
        HUD(@"请输入房间名称");
        return;
    }
    if (self.nameTF.text.length > 20) {
        HUD(@"房间名称不可大于20位");
        return;
    }
    
    if (_selectIndex == -1) {
        HUD(@"请选择房间模式");
        return;
    }
    
    NSDictionary *dict = self.dataArr[_selectIndex];
    NSInteger channel_id = [dict[@"id"] integerValue];
    WS(weakSelf);
    
    [EMONetWork emo_post:api_create_room param:@{@"channel_id":@(channel_id),@"name":self.nameTF.text} succ:^(EMOResponse * _Nonnull response) {
        
        if (response.isSucc&&!CheckDictNull(response.data)) {

            NSString * room_id = FORMAT(@"%@",response.data[@"room_id"]);
            
//            [EMOLiveManager.shared firstJoinRoomAction:room_id roomName:weakSelf.nameTF.text is];

        }else{
            HUD(response.msg);
        }
    }];
    
    
    [self closeView];
}

- (void)dealloc{
    
    [NOTIFICATIONCENTER removeObserver:self];
    
}

@end
