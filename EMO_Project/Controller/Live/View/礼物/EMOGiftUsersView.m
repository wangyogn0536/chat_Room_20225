//
//  EMOGiftUsersView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/28.
//

#import "EMOGiftUsersView.h"
#import "EMOGiftUserItemCell.h"

@interface EMOGiftUsersView () <UICollectionViewDelegate,UICollectionViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * backGBtn;
/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * avatarView;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * typeBtn;
/** 全麦  */
@property (nonatomic, strong) UIButton   * allMicBtn;

@property (nonatomic, strong) EMOUserInfo   * hostInfo;

/** <#statements#>  */
@property (nonatomic, strong) UICollectionView   * collectView;

@end

@implementation EMOGiftUsersView

- (instancetype)initUser:(EMOUserInfo *)hostUser
{
    self = [super init];
    if (self) {
        
        _hostInfo = hostUser;
        _selectArr = @[].mutableCopy;
        
        self.backgroundColor = RGBS(0x000000, 0.8);
        self.yy_radius = 10;
        
        UILabel *titleLab = [UILabel labelWithText:@"送给：" font:PFSCBold(15) textColor:@"#ffffff" textAlignment:0];
        [self addSubview:titleLab];
        
        
        _backGBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_backGBtn setBackgroundImage:IMAGE(@" ") forState:0];
        [_backGBtn setBackgroundImage:IMAGE(@"EMO_room_img_49") forState:UIControlStateSelected];
        [_backGBtn addTarget:self action:@selector(ownersAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:_backGBtn];
        
        _avatarView = [UIImageView new];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 23;
        _avatarView.backgroundColor = UIColor.grayColor;
        [_backGBtn addSubview:_avatarView];
        
        _typeBtn = [UIButton buttonWithType:UIButtonTypeCustom];
        [_typeBtn setBackgroundImage:IMAGE(@"EMO_room_img_45") forState:UIControlStateNormal];
        [_typeBtn setBackgroundImage:IMAGE(@"EMO_room_img_44") forState:UIControlStateSelected];
        [_typeBtn setTitleColor:UIColor.whiteColor forState:0];
        _typeBtn.titleLabel.font = PFSCBold(9);
        [self addSubview:_typeBtn];
        
        [_backGBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(50, 50));
            make.centerY.mas_equalTo(0);
            make.left.mas_equalTo(60);
        }];
        
        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(46, 46));
            make.center.mas_equalTo(_backGBtn);
        }];
        
        [_typeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(28, 12));
            make.centerX.mas_equalTo(_backGBtn.mas_centerX);
            make.top.mas_equalTo(_backGBtn.mas_bottom).offset(-10);
        }];
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(45, 59);
        layout.minimumLineSpacing = 6;
        layout.minimumInteritemSpacing = 0;
        layout.scrollDirection = UICollectionViewScrollDirectionHorizontal;
        
        UICollectionView *collectView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        collectView.showsHorizontalScrollIndicator = NO;
        collectView.delegate = self;
        collectView.dataSource = self;
        collectView.backgroundColor = UIColor.clearColor;
        [self addSubview:collectView];
        _collectView = collectView;
        
        [collectView registerNib:[UINib nibWithNibName:@"EMOGiftUserItemCell" bundle:nil] forCellWithReuseIdentifier:@"EMOGiftUserItemCell"];
        
        UIButton *micBtn = [UIButton buttonWithImage:@"EMO_room_btn_28"];
        [micBtn setImage:IMAGE(@"EMO_room_btn_28_1") forState:UIControlStateSelected];
        [micBtn addTarget:self action:@selector(selectAllMicsAction:) forControlEvents:UIControlEventTouchUpInside];
        [self addSubview:micBtn];
        _allMicBtn = micBtn;
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.centerY.mas_equalTo(0);
        }];
        
        [collectView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.mas_equalTo(0);
            make.left.mas_equalTo(112);
            make.right.mas_equalTo(-60);
        }];
        
        [micBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(45, 45));
            make.right.mas_equalTo(-10);
            make.centerY.mas_equalTo(0);
        }];
        
        [_avatarView emo_AFImage:hostUser.avatar placehoderImage:DEFAULT_USERHEAD];
        
    }
    return self;
}


- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOGiftUserItemCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOGiftUserItemCell" forIndexPath:indexPath];
    
    EMOUserInfo *info = self.dataArr[indexPath.row];
    
    cell.isSelectUser = NO;
    if ([self.selectArr containsObject:info]) {
        cell.isSelectUser = YES;
    }
    
    cell.userInfo = info;
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOUserInfo *info = self.dataArr[indexPath.row];
    
    if (![self.selectArr containsObject:info]) {
        [self.selectArr addObject:info];
    }else{
        [self.selectArr removeObject:info];
    }
    
    [_collectView reloadData];
    
    self.allMicBtn.selected = (self.dataArr.count+1) == self.selectArr.count?YES:NO;
    
}


- (void)selectAllMicsAction:(UIButton *)sender{
    
    sender.selected = !sender.selected;

    
    _backGBtn.selected = sender.selected;
    [self ownerSelect:sender.selected];
    
    if (sender.selected) {
        
        if (![self.selectArr containsObject:_hostInfo]) {
            [self.selectArr addObject:_hostInfo];
        }
        
        for (EMOUserInfo *info in self.dataArr) {
            if (![self.selectArr containsObject:info]) {
                [self.selectArr addObject:info];
            }
        }
        
    }else{
        _backGBtn.selected = NO;
        [self ownerSelect:NO];
    
        [self.selectArr removeAllObjects];
    }

    [_collectView reloadData];
    
}

- (void)ownersAction:(UIButton *)sender{
    
    if (self.userModel) {
        return;
    }
    
    
    sender.selected = !sender.selected;
    
    [self ownerSelect:sender.selected];
    
    if (sender.selected) {
        
        [self.selectArr addObject:_hostInfo];
        
    }else{
        
        [self.selectArr removeObject:_hostInfo];

    }
    
    self.allMicBtn.selected = (self.dataArr.count+1) == self.selectArr.count?YES:NO;

}

- (void)ownerSelect:(BOOL)isSelect{
    
    _backGBtn.selected = isSelect;
    _typeBtn.selected  = isSelect;
    
    [_typeBtn setBackgroundImage:IMAGE(@"EMO_room_img_45") forState:UIControlStateNormal];
    [_typeBtn setBackgroundImage:IMAGE(@"EMO_room_img_44") forState:UIControlStateSelected];

    [_typeBtn setTitle:@"" forState:0];
}


- (void)refreshWheatUsersAction{
    
    [self.selectArr removeAllObjects];
    
    if (_userModel == nil) {
        
        [self.selectArr addObject:_hostInfo];
        
        [_avatarView emo_AFImage:_hostInfo.avatar placehoderImage:DEFAULT_USERHEAD];

        _backGBtn.selected = YES;
        [self ownerSelect:YES];
        
        _allMicBtn.hidden = NO;
        _collectView.hidden = NO;
        WS(weakSelf);
        [[RCVoiceRoomEngine sharedInstance] getLatestSeatInfo:^(NSArray<RCVoiceSeatInfo *> * _Nonnull arr) {
            
            NSMutableArray * seatUserArray =[NSMutableArray array];

            NSArray *seatArray=[NSArray arrayWithArray:arr];
            for (int a=0; a<seatArray.count; a++)
            {
                RCVoiceSeatInfo * seatInfo =seatArray[a];
                if (seatInfo.status==1)
                {
                    NSString * userIdStr =[EMOAPPTool chatToUserID:seatInfo.userId];
                    
                    EMOUserInfo *  userInfo =[self wheatUserListGetUser:userIdStr.integerValue];
                    userInfo.wheat=a;
                    if (userInfo)
                    {
                        if (userInfo.user_id!=weakSelf.hostInfo.user_id)
                        {
                            [seatUserArray addObject:userInfo];
                        }else{
                            weakSelf.hostInfo.wheat=a;
                        }
                    }
                }

            }
            dispatch_async(dispatch_get_main_queue(), ^{
                weakSelf.allMicBtn.selected = !seatUserArray.count;
                weakSelf.dataArr=seatUserArray.mutableCopy;
                if (weakSelf.userModel == nil) {
                    [weakSelf.collectView reloadData];
                }else{
                    [weakSelf dealWithUser];
                }


            });
        } error:^(RCVoiceRoomErrorCode code, NSString * _Nonnull msg) {

        }];


        
    }else{
        
        _allMicBtn.hidden = YES;
        _collectView.hidden = YES;
        [self dealWithUser];

    }


}

-(EMOUserInfo *)wheatUserListGetUser:(NSInteger)userId
{
    EMOUserInfo * tempInfo =nil;
    
    for (EMOUserInfo *userInfo in self.wheatUserArray)
    {
        if (userInfo.user_id==userId)
        {
            tempInfo=userInfo;
        }
    }
    return tempInfo;
}

- (void)dealWithUser{
    
    if (self.userModel.user_id == _hostInfo.user_id) {

        [self.selectArr addObject:_hostInfo];

        [self ownerSelect:YES];

//        _allMicBtn.hidden = NO;
//        _collectView.hidden = NO;
//
//        return;
    }else{
        
        
        _backGBtn.selected = YES;
        _typeBtn.selected  = YES;
        [_typeBtn setBackgroundImage:IMAGE(@"EMO_room_img_47") forState:UIControlStateSelected];
        [_avatarView emo_AFImage:self.userModel.avatar placehoderImage:DEFAULT_USERHEAD];
        
        EMOUserInfo *userInfo;
        
        for (EMOUserInfo *info in self.dataArr) {
            
            if (self.userModel.user_id == info.user_id) {
                
                userInfo = info;
                
            }
            
        }
        
        if (userInfo) {
            
            
            [_typeBtn setTitle:FORMAT(@"%@",userInfo.manager==1?@"主持":@"用户") forState:0];
            
            [self.selectArr addObject:userInfo];
            
        }else{
            
            [_typeBtn setTitle:@"用户" forState:0];

            NSDictionary *dict = [self.userModel mj_keyValues];
            
            EMOUserInfo *infoModel = [EMOUserInfo mj_objectWithKeyValues:dict];
            
            [self.selectArr addObject:infoModel];
            
        }
        
    }
    
    
    
}



@end
