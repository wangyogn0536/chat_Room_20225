//
//  EMOLiveRoomBottomManageView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/19.
//

#import "EMOLiveRoomBottomManageView.h"

#import "EMOLiveRoomBottomManageCell.h"

#import "EMOLiveRoomBottomManageHeadReusableView.h"

@interface EMOLiveRoomBottomManageView ()<UICollectionViewDelegateFlowLayout,UICollectionViewDataSource>

@property (nonatomic, strong)UICollectionView *collectionView;

@property (nonatomic, strong) NSMutableArray   * listArray;

@property (nonatomic, assign) BOOL  isHost;

@property (nonatomic,assign) BOOL isShow;

@end

@implementation EMOLiveRoomBottomManageView


- (instancetype)initWithFrame:(CGRect)frame isHost:(BOOL)isHost roomTemplateType:(EMORoomTemplateType)template_type
{
    self = [super initWithFrame:frame];
    if (self) {
//        self.touchNoRespod=YES;
        self.isHost=isHost;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");

        if (isHost)
        {
            self.hiddenHeight=387+kSafeBottomSpace;
        }else
        {
            self.hiddenHeight=245+kSafeBottomSpace;
        }
//        self.hiddenHeight=387+kSafeBottomSpace;
        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
            make.height.mas_equalTo(self.hiddenHeight);
        }];
        
        UIButton *closeBtn = [UIButton buttonWithImage:@"downArrow"];

        [closeBtn addTarget:self action:@selector(closeView) forControlEvents:UIControlEventTouchUpInside];
        [self.mainView addSubview:closeBtn];
        
        [closeBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(self.mainView);
            make.left.right.mas_equalTo(0);
            make.height.mas_equalTo(35);
        }];
        
        [self.mainView addSubview:self.collectionView];

        [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.mas_equalTo(0);
            make.top.mas_equalTo(closeBtn.mas_bottom).offset(0);
            make.bottom.mas_equalTo(-kSafeBottomSpace);
        }];
        
        [self layoutIfNeeded];
        [self.mainView cornerRadius:EMOCornerRadiusTop radius:15];
                
        NSArray * sectionArr1 =@[@"房间公屏",@"自由上麦",@"音乐库",@"成员管理",@"编辑房间",@"房间上锁",@"房间壁纸"];
        NSArray * sectionArr2;
        if (template_type==1) {
            sectionArr2 =@[@"关闭房间",@"房主位"];
        }else
        {
            sectionArr2 =@[@"关闭房间"];
        }
        
        [self.listArray addObject:sectionArr1];

        if (isHost)
        {
            [self.listArray addObject:sectionArr2];
        }
        [self.collectionView reloadData];
    }
    return self;
}
- (void)setRoomModel:(EMORoomModel *)roomModel
{
    _roomModel=roomModel;
    [self.collectionView reloadData];
}
- (void)setRcRoomModel:(EMORCRoomInfoModel *)rcRoomModel
{
    _rcRoomModel=rcRoomModel;
    [self.collectionView reloadData];
}
-(NSInteger)numberOfSectionsInCollectionView:(UICollectionView *)collectionView
{
    return self.isHost?2:1;
}

-(NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    if (!CheckArrayNull(self.listArray))
    {
        NSArray * tempArr =self.listArray[section];
        return tempArr.count;
    }
    return  0;
}
-(__kindof UICollectionViewCell*)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    EMOLiveRoomBottomManageCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"item" forIndexPath:indexPath];

    [cell setTagHidden:YES];
    if (!CheckArrayNull(self.listArray))
    {
        NSArray * tempArr =self.listArray[indexPath.section];

        NSString * titleStr =tempArr[indexPath.item];
        cell.contentStr =titleStr;
        
        if (self.roomModel)
        {
            if ([titleStr isEqualToString:@"房间公屏"])
            {
                [cell setTagHidden:self.rcRoomModel.is_close_screen==0?NO:YES];
            }else if ([titleStr isEqualToString:@"自由上麦"])
            {
                [cell setTagHidden:self.roomInfo.isFreeEnterSeat?YES:NO];
            }else if ([titleStr isEqualToString:@"房间上锁"])
            {
                [cell setTagHidden:self.roomModel.pwd.length>2?NO:YES];
            }else if ([titleStr isEqualToString:@"房主位"])
            {
                [cell setTagHidden:self.rcRoomModel.showOwnerSeat==0?NO:YES];
            }
            
        }

    }
        
    return cell;
}
-(CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout referenceSizeForHeaderInSection:(NSInteger)section
{
    return CGSizeMake(KSCREEN_W, 40);
}
-(UICollectionReusableView *)collectionView:(UICollectionView *)collectionView viewForSupplementaryElementOfKind:(NSString *)kind atIndexPath:(NSIndexPath *)indexPath
{
    UICollectionReusableView * reusableView=nil;
    
    if (kind==UICollectionElementKindSectionHeader)
    {
        EMOLiveRoomBottomManageHeadReusableView * headView = (EMOLiveRoomBottomManageHeadReusableView *)[collectionView dequeueReusableSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header" forIndexPath:indexPath];
        if (indexPath.section==0)
        {
            headView.titleLab.text=@"基础功能";
        }else
        {
            headView.titleLab.text=@"房主功能";
        }
        reusableView=headView;
    }
    return reusableView;
}

- (CGSize)collectionView:(UICollectionView *)collectionView layout:(UICollectionViewLayout *)collectionViewLayout sizeForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    CGFloat itemWidth = (KSCREEN_W-30)/4;
    return CGSizeMake(itemWidth, 80);
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath
{
    if (!CheckArrayNull(self.listArray))
    {
        NSArray * tempArr =self.listArray[indexPath.section];

        NSString * titleStr =tempArr[indexPath.item];
        if ([titleStr isEqualToString:@"房间公屏"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomScreenClose, @{});

        }else if ([titleStr isEqualToString:@"自由上麦"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomWheatType, @{});

        }else if ([titleStr isEqualToString:@"房主位"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomHostSeat, @{});

        }else if ([titleStr isEqualToString:@"编辑房间"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEdit, @{});

        }else if ([titleStr isEqualToString:@"房间上锁"])
        {
            
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditPwd, @{});

        }else if ([titleStr isEqualToString:@"房间壁纸"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditBackImg, @{});

        }else if ([titleStr isEqualToString:@"关闭房间"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomClose, @{});

        }else if ([titleStr isEqualToString:@"成员管理"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomManager, @{});
            
        }else if ([titleStr isEqualToString:@"音乐库"])
        {
            EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomMusicLibrary, @{});
        }
        

        [self closeView];
    }
    
}



- (void)closeView
{
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset((self.mainView.getHeight - self.hiddenHeight));
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) {
        self.hidden = YES;
        self.isShow = NO;
    }];
}

- (void)startAnimation
{
    self.hidden = NO;
    self.isShow = YES;
    
    [UIView animateWithDuration:0.2 animations:^{
        [self.mainView mas_updateConstraints:^(MASConstraintMaker *make) {
            make.bottom.equalTo(self.mas_bottom).offset(0);
        }];
        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}


-(UICollectionView *)collectionView{
    if (!_collectionView) {
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        layout.sectionInset = UIEdgeInsetsMake(0, 15, 0, 15);
        layout.minimumLineSpacing=0;
        layout.minimumInteritemSpacing=0;
        _collectionView = [[UICollectionView alloc]initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        [_collectionView registerClass:[EMOLiveRoomBottomManageCell class] forCellWithReuseIdentifier:@"item"];
        [_collectionView registerClass:[EMOLiveRoomBottomManageHeadReusableView class] forSupplementaryViewOfKind:UICollectionElementKindSectionHeader withReuseIdentifier:@"header"];

        _collectionView.backgroundColor = UIColor.clearColor;
        [self.mainView addSubview:_collectionView];
    }
    return _collectionView;
}
- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray=[NSMutableArray array];
    }
    return _listArray;
}
@end
