//
//  EMOReportImgView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOReportImgView.h"

#import "EMOImageAndVideoCell.h"

#import "EMOImageVideoModel.h"


@interface EMOReportImgView()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic,strong) UILabel *titleLabel;

@property (nonatomic,strong) UICollectionView *collectionView;

@property (nonatomic, strong) NSMutableArray *selectArray;



@end


@implementation EMOReportImgView



-(instancetype)initWithFrame:(CGRect)frame{
    self = [super initWithFrame: frame];
    if (self) {
        [self setupUI];
    }
    return self;
}


-(void)setupUI{
    
    [self addSubview:self.titleLabel];
    [self addSubview:self.collectionView];
    
    self.titleLabel.sd_layout
    .topSpaceToView(self, 5)
    .leftSpaceToView(self, 15)
    .heightIs(33);
    [self.titleLabel setSingleLineAutoResizeWithMaxWidth:100];
    
    self.collectionView.sd_layout
    .leftSpaceToView(self, 15)
    .rightSpaceToView(self, 15)
    .topSpaceToView(self.titleLabel, 0)
    .heightIs(69);
    [self setupAutoHeightWithBottomView:self.collectionView bottomMargin:10];

}


- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    
    if(3==self.selectArray.count){
        return self.selectArray.count;
    }

    return self.selectArray.count+1;
}

- (UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{
    
    EMOImageAndVideoCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOImageAndVideoCell" forIndexPath:indexPath];

    cell.sd_indexPath=indexPath;
    
    if (indexPath.item>=self.selectArray.count)
    {
        cell.model=[EMOBaseModel new];
    }else
    {
        cell.model =self.selectArray[indexPath.item];
    }
    WS(weakSelf);
    cell.cancleBlock = ^(NSIndexPath * _Nonnull path) {
        [weakSelf.selectArray removeObjectAtIndex:indexPath.item];
        
        [weakSelf.collectionView reloadData];
        if (weakSelf.dataArrayBlock)
        {
            weakSelf.dataArrayBlock(weakSelf.selectArray);
        }
    };
    return cell;
}

-(void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    
    if (indexPath.item>=self.selectArray.count)
    {
        NSArray * array;
        if ([self isHaveVideo])
        {
            array =@[@"图像"];
        }else
        {
            array =@[@"图像",@"视频"];
        }
        WS(weakSelf);
        EMOCustomActionSheet *optionsView = [[EMOCustomActionSheet alloc]initWithOptionsArr:array cancelTitle:@"取消" selectedBlock:^(NSString *title) {
            
            if ([title isEqualToString:@"图像"]) {
                [weakSelf chooseAction:2];
            }else if ([title isEqualToString:@"视频"]){
                [weakSelf chooseAction:1];
            }
        } cancelBlock:^{ }];
        
        [RootVC.view addSubview:optionsView];
    }else
    {
        EMOImageVideoModel * model =self.selectArray[indexPath.item];
        if (model.type==1)
        {
            EMOMoviePlayerView *playerView = [[EMOMoviePlayerView alloc] init];
            playerView.movieURL = [NSURL URLWithString:FORMAT(@"file://%@", model.pathStr)];
            playerView.coverView = [[UIImageView alloc]initWithImage:model.coverImage];
            [playerView show];

        }else
        {
            NSMutableArray *photos = [NSMutableArray new];
            [self.selectArray enumerateObjectsUsingBlock:^(id  _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
                EMOImageVideoModel * model =(EMOImageVideoModel *)obj;
                if (model.type==2)
                {
                    GKPhoto *photo = [GKPhoto new];
                    photo.image = model.coverImage;
                    [photos addObject:photo];
                }
            }];

            GKPhotoBrowser *browser = [GKPhotoBrowser photoBrowserWithPhotos:photos currentIndex:0];
            browser.showStyle = GKPhotoBrowserShowStyleNone;
            browser.loadStyle = GKPhotoBrowserLoadStyleDeterminate;
            browser.hideStyle = GKPhotoBrowserHideStyleZoomScale;   // 缩放隐藏
            browser.loadStyle = GKPhotoBrowserLoadStyleIndeterminateMask; // 不明确的加载方式带阴影
            browser.maxZoomScale = 20.0f;
            browser.doubleZoomScale = 2.0f;
            [browser showFromVC:[EMOCommenMethods currentVC]];
        }
    }

}

-(BOOL)isHaveVideo
{
    BOOL isHave =NO;
    for (EMOImageVideoModel * model in self.selectArray)
    {
        if (model.type==1)
        {
            isHave=YES;
        }
    }
    return isHave;
}
-(NSInteger)canChooseImageCount
{
    NSInteger isHave =0;
    BOOL isHaveVideo =NO;
    for (EMOImageVideoModel * model in self.selectArray)
    {
        if (model.type==2)
        {
            isHave++;
        }else{
            isHaveVideo=YES;
        }
    }
    
    if (isHaveVideo)
    {
        isHave=2-isHave;
    }else
    {
        isHave=3-isHave;
    }
    return isHave;
}
- (void)chooseAction:(NSInteger)selectType{
    
    TZImagePickerController *vc = [[TZImagePickerController alloc]init];
    vc.alwaysEnableDoneBtn = NO;
    vc.allowPickingGif = YES;
    vc.showSelectBtn = NO;
    vc.allowCrop = NO;
    vc.cropRect = FRAME(0, (KSCREEN_H-KSCREEN_W)/2, KSCREEN_W, KSCREEN_W);
    vc.scaleAspectFillCrop = YES;
    vc.modalPresentationStyle = UIModalPresentationFullScreen;
    if (selectType == 2) {
        vc.allowTakePicture = NO ;
        vc.maxImagesCount = [self canChooseImageCount];
        vc.allowPickingVideo = NO;

    }else{
        vc.allowPickingImage = NO;
        vc.allowPickingVideo = YES;
        vc.maxCropVideoDuration = 60;
    }
    vc.allowCameraLocation = NO;
    [EMOCommenMethods.currentVC presentViewController:vc animated:YES completion:nil];
    
    WS(weakSelf);
    if (selectType == 2) {
        [vc setDidFinishPickingPhotosHandle:^(NSArray<UIImage *> *photos, NSArray *assets, BOOL isSelectOriginalPhoto) {
            
            for (int a=0; a<photos.count; a++)
            {
                UIImage * img=photos[a];
                PHAsset * imgAsset=assets[a];
                EMOImageVideoModel *model =[EMOImageVideoModel new];
                model.coverImage=img;
                model.videoAsset=imgAsset;
                model.type=2;
                [weakSelf.selectArray addObject:model];
            }
            [weakSelf.collectionView reloadData];
            if (weakSelf.dataArrayBlock)
            {
                weakSelf.dataArrayBlock(weakSelf.selectArray);
            }
        }];
    }else{
        WS(weakSelf);
        [vc setDidFinishPickingVideoHandle:^(UIImage *coverImage, PHAsset *asset) {
            
            [EMOHUDManager.shareInstance show];

            [[TZImageManager manager] getVideoOutputPathWithAsset:asset presetName:AVAssetExportPresetHighestQuality success:^(NSString *outputPath) {

                EMOImageVideoModel *model =[EMOImageVideoModel new];
                model.pathStr=outputPath;
                model.videoAsset=asset;
                model.coverImage=coverImage;
                model.type=1;
                [weakSelf.selectArray addObject:model];
                [EMOHUDManager.shareInstance hide];
                [weakSelf.collectionView reloadData];
                if (weakSelf.dataArrayBlock)
                {
                    weakSelf.dataArrayBlock(weakSelf.selectArray);
                }
            } failure:^(NSString *errorMessage, NSError *error) {
                
                HUD(@"视频导出失败");
                [EMOHUDManager.shareInstance hide];
            }];
            
        }];
        
    }
    
}




- (UILabel *)titleLabel
{
    if (!_titleLabel)
    {
        _titleLabel=[UILabel labelWithFont:PFSCRegular(13) textColor:@"#999999" textAlignment:NSTextAlignmentLeft];
        _titleLabel.text=@"上传举报证据";
    }
    return _titleLabel;
}
- (UICollectionView *)collectionView
{
    if (!_collectionView)
    {
        UICollectionViewFlowLayout * layout = UICollectionViewFlowLayout.new;
        layout.itemSize = CGSizeMake(69, 69);
        layout.minimumLineSpacing = 10;
        layout.minimumInteritemSpacing = 10;
        
        _collectionView = [[UICollectionView alloc] initWithFrame:CGRectZero collectionViewLayout:layout];
        _collectionView.showsVerticalScrollIndicator = NO;
        _collectionView.backgroundColor = UIColor.whiteColor;
        _collectionView.delegate=self;
        _collectionView.dataSource=self;
        [_collectionView registerClass:[EMOImageAndVideoCell class] forCellWithReuseIdentifier: @"EMOImageAndVideoCell"];
        
    }
    return _collectionView;
}
-(NSMutableArray *)selectArray{
    if (!_selectArray) {
        _selectArray = [NSMutableArray array];
    }
    return _selectArray;
}

@end
