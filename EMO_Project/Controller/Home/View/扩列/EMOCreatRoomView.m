//
//  EMOCreatRoomView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/7.
//

#import "EMOCreatRoomView.h"

#import "UICollectionViewLeftAlignedLayout.h"

#import "EMOBaseCreatRoomCell.h"

#import "EMOCreatRoomCollectionHeadView.h"

#import "EMOCreatRoomCollectionFooterView.h"

#import "EMOUserAuthPopView.h"

@interface EMOCreatRoomView ()<UICollectionViewDelegateFlowLayout,UICollectionViewDataSource>

@property (nonatomic, strong)UICollectionView *collectionView;


@property (nonatomic, strong) NSIndexPath*    selectIndex;

@property (nonatomic, strong) EMOCreatRoomCollectionFooterView * inputView;

@property (nonatomic, assign) BOOL isChooseModel;

@end

@implementation EMOCreatRoomView



- (instancetype)initWithFrame:(CGRect)frame isChooseModel:(BOOL)isChoose
{
    self = [super initWithFrame:frame];
    if (self) {
        self.isChooseModel=isChoose;
        self.touchNoRespod=NO;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#FFFFFF");

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(380);
            make.height.mas_equalTo(380);
        }];
        
        UIImageView * closeImgView =[UIImageView new];
        closeImgView.userInteractionEnabled=YES;
        closeImgView.contentMode=UIViewContentModeCenter;
        [self.mainView addSubview:closeImgView];

        [self.mainView addSubview:self.collectionView];


        if (!isChoose)
        {
            UILabel * titleLab =[UILabel labelWithFont:PFSCMedium(14) textColor:@"#333333" textAlignment:NSTextAlignmentCenter];
            titleLab.text=@"请选择房间类型";
            [self.mainView addSubview:titleLab];
            
            [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
                make.centerX.mas_equalTo(self.mainView);
                make.height.mas_equalTo(20);
                make.top.mas_equalTo(self.mainView).offset(10);
            }];
            
            closeImgView.image=IMAGE(@"close");

            [closeImgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.right.mas_equalTo(self.mainView).offset(-5);
                make.centerY.mas_equalTo(titleLab);
                make.size.mas_equalTo(CGSizeMake(30, 30));
            }];

            UIButton *submitBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCBold(14) title:@"创建房间"];

            [submitBtn addTarget:self action:@selector(creatAction) forControlEvents:UIControlEventTouchUpInside];
            submitBtn.yy_radius = 22;
            submitBtn.backgroundColor = FCOLOR(@"#916BFE");
            [self.mainView addSubview:submitBtn];
            
            [submitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
                make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-kTabBottomHeight);
                make.left.mas_equalTo(15);
                make.right.mas_equalTo(-15);
                make.height.mas_equalTo(44);
                
            }];
            [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.mas_equalTo(0);
                make.top.mas_equalTo(titleLab.mas_bottom).offset(15);
                make.bottom.mas_equalTo(submitBtn.mas_top).offset(-20);
            }];

        }else
        {
            closeImgView.image=IMAGE(@"downArrow");

            [closeImgView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.top.mas_equalTo(self.mainView).offset(10);
                make.centerX.mas_equalTo(self.mainView);
                make.size.mas_equalTo(CGSizeMake(30, 30));
            }];

            [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
                make.left.right.mas_equalTo(0);
                make.top.mas_equalTo(closeImgView.mas_bottom).offset(15);
                make.bottom.mas_equalTo(self.mainView.mas_bottom).offset(-kTabBottomHeight);
            }];

        }
        WS(weakSelf);
        [closeImgView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf closeView];
        }];
                
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:13];
        
        [NOTIFICATIONCENTER addObserver:self selector:@selector(textEditChanged:) name:UITextFieldTextDidChangeNotification object:nil];
        
        [self getChannelRequest];
    }
    return self;
}

- (void)getChannelRequest{
    WS(weakSelf);
    
    [EMONetWork emo_get:api_channel_list param:@{@"type":@"1"} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.dataArr = [EMOHomeChannelModel mj_objectArrayWithKeyValuesArray:response.data];
            
            [weakSelf.collectionView reloadData];
        }
    }];
    
}

-(NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    if (self.isChooseModel)
    {
        return 2;
    }
    return 1;
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (self.isChooseModel)
    {
        if (section==0)
        {
            return 1;
        }
        return self.dataArr.count;
    }
    return self.dataArr.count;
}
-(__kindof UICollectionViewCell*)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    EMOBaseCreatRoomCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"item" forIndexPath:indexPath];

    if (self.isChooseModel&&indexPath.section==0)
    {
        cell.labelStr=@"不限";
    }else
    {
        if (!CheckArrayNull(self.dataArr))
        {
            EMOHomeChannelModel *model = self.dataArr[indexPath.row];
             
            cell.labelStr = model.name;

        }
    }

    
    if (self.selectIndex == indexPath) {
        cell.lab_standard.backgroundColor = FCOLOR(@"#916BFE");
        cell.lab_standard.textColor = WhiteColor;
    }else{
        cell.lab_standard.backgroundColor = FCOLOR(@"#F5F6F8");
        cell.lab_standard.textColor = FCOLOR(@"#081250");
    }
    
    return cell;
}
-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(KSCREEN_W, 40);
}
-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForFooterInSection:(NSInteger)section
{
    if (!self.isChooseModel)
    {
        return CGSizeMake(KSCREEN_W, 93);
    }
    return CGSizeMake(KSCREEN_W, CGFLOAT_MIN);
}
-(UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath
{
    UICollectionReusableView * reusableView=nil;

    if (kind==UICollectionElementKindSectionHeader)
    {
        EMOCreatRoomCollectionHeadView * headView = (EMOCreatRoomCollectionHeadView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header" forIndexPath:indexPath];
        headView.isChoose=self.isChooseModel;
        if (self.isChooseModel)
        {
            if (indexPath.section==0)
            {
                headView.titleLab.text=@"今天玩什么";
            }else
            {
                headView.titleLab.text=@"听听歌，扯会闲";
            }
        }else
        {
            headView.titleLab.text=@"扩列";
        }
        reusableView=headView;
    }

    if (kind==UICollectionElementKindSectionFooter)
    {
        if (!self.isChooseModel)
        {
            EMOCreatRoomCollectionFooterView * footerView = (EMOCreatRoomCollectionFooterView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:@"footer" forIndexPath:indexPath];
            self.inputView=footerView;

            reusableView=footerView;
        }else
        {
            reusableView = [collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:@"nomalFooter" forIndexPath:indexPath];
        }
    }
    return reusableView;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    CGFloat itemWidth = (KSCREEN_W-60)/4;
    return CGSizeMake(itemWidth, 40);
}


-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
   
    if (self.isChooseModel)
    {
        
        if (indexPath.section==0) {
            if (self.chooseBlock)
            {
                self.chooseBlock(@"",@"不限");
            }
        }else
        {
            EMOHomeChannelModel *selectM = self.dataArr[indexPath.item];
            if (self.chooseBlock)
            {
                self.chooseBlock(selectM.channleId,selectM.name);
            }
        }

        [self closeView];

        return;
    }

    _selectIndex = indexPath;
    [collectionView reloadData];
    
}



- (void)closeView{
    [super closeView];
        
}

- (void)creatAction{
    
    WS(weakSelf);

    [EMONetWork emo_get:api_bind_check param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            EMOUserBindModel *bindModel = [EMOUserBindModel mj_objectWithKeyValues:response.data[@"user"]];

            if (bindModel.is_real_name == 1) {
                [weakSelf creatRoom];
                
            }else{
                if (bindModel.is_real_name == 3) {
                    HUD(@"实名审核中，请稍后再试。");
                    return;
                }
                HUD(@"请先实名认证");
                [weakSelf closeView];

                EMOUserAuthPopView *authView = [[EMOUserAuthPopView alloc]initWithFrame:RootVC.view.bounds];
                [RootVC.view addSubview:authView];
                [authView startAnimation];
            }
        }
    }];

    
    
}

-(void)creatRoom
{
    WS(weakSelf);

    if (self.inputView.nameTF.text.length == 0) {
        HUD(@"请输入房间名称");
        return;
    }
    if (self.inputView.nameTF.text.length > 20) {
        HUD(@"房间名称不可大于20位");
        return;
    }
    
    if (!_selectIndex) {
        HUD(@"请选择房间模式");
        return;
    }
    

    
    EMOHomeChannelModel *selectM = self.dataArr[_selectIndex.item];
//    NSInteger channel_id = [dict[@"id"] integerValue];
    
    [EMONetWork emo_post:api_create_room param:@{@"channel_id":selectM.channleId,@"name":self.inputView.nameTF.text} succ:^(EMOResponse * _Nonnull response) {

        if (response.isSucc)
        {
            if (!CheckDictNull(response.data))
            {
                NSString * room_id = FORMAT(@"%@",response.data[@"room_id"]);

                [EMOLiveManager.shared joinRoomAction:room_id roomName:weakSelf.inputView.nameTF.text pwd:@"" creat:YES];
            }

        }else{
            HUD(response.msg);

            if (response.code==1001)
            {
                EMOUserAuthPopView *authView = [[EMOUserAuthPopView alloc]initWithFrame:RootVC.view.bounds];
                [RootVC.view addSubview:authView];
                [authView startAnimation];

                return;
            }
        }
    }];
    
    [self closeView];

}

-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.sectionInset = UIEdgeInsetsMake(0, 15, 0, 15);
        layout.minimumLineSpacing=10;
        layout.minimumInteritemSpacing=10;
        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        [_collectionView registerClass:[EMOBaseCreatRoomCell class] forCellWithReuseIdentifier:@"item"];
        [_collectionView registerClass:[EMOCreatRoomCollectionHeadView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header"];
        [_collectionView registerClass:[EMOCreatRoomCollectionFooterView class] forSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:@"footer"];
        [_collectionView registerClass:[UICollectionReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionFooter withReuseIdentifier:@"nomalFooter"];

        _collectionView.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:_collectionView];
    }
    return _collectionView;
}

- (void)dealloc{
    
    [NOTIFICATIONCENTER removeObserver:self];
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


@end
