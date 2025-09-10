//
//  EMONewTJCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/11.
//

#import "EMONewTJCell.h"

#import "EMONewTJCollectionViewCell.h"

@interface EMONewTJCell ()<SDCycleScrollViewDelegate>

@property (nonatomic,strong) SDCycleScrollView* cycleScrollView;

@property(nonatomic,strong)UIImageView * bgImgView;

@end


@implementation EMONewTJCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        self.backgroundColor = KClearColor;
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.bgImgView];

    [self.bgImgView addSubview:self.cycleScrollView];

}

- (void)setDataArray:(NSArray *)dataArray
{
    _dataArray=dataArray;
    
    if (CheckArrayNull(dataArray))
    {
        self.bgImgView.sd_resetLayout
        .leftSpaceToView(self.contentView,15)
        .rightSpaceToView(self.contentView, 15)
        .topEqualToView(self.contentView)
        .heightIs(CGFLOAT_MIN);

        self.cycleScrollView.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .bottomSpaceToView(self.bgImgView,0)
        .rightEqualToView(self.bgImgView)
        .heightIs(CGFLOAT_MIN);
        [self setupAutoHeightWithBottomView:self.bgImgView bottomMargin:0];

    }else
    {
        self.bgImgView.sd_resetLayout
        .leftSpaceToView(self.contentView,15)
        .rightSpaceToView(self.contentView, 15)
        .topSpaceToView(self.contentView, 10)
        .heightIs((KSCREEN_W-30)*.391);

        self.cycleScrollView.sd_resetLayout
        .leftEqualToView(self.bgImgView)
        .bottomSpaceToView(self.bgImgView,10)
        .rightEqualToView(self.bgImgView)
        .heightIs(85);
        NSMutableArray * imgArr =[NSMutableArray array];
        for (EMOBaseModel *model in dataArray) {
            [imgArr addObject:@"1"];
        }
        [self.cycleScrollView setImageURLStringsGroup:imgArr];
        [self setupAutoHeightWithBottomView:self.bgImgView bottomMargin:5];

    }
    

}
/** 点击图片回调 */
- (void)cycleScrollView:(SDCycleScrollView *)cycleScrollView didSelectItemAtIndex:(NSInteger)index
{
    EMOHomeRoomModel *model=self.dataArray[index];
    
    if (EMOLiveManager.shared.roomIdStr.length >0)
    {
        if ([EMOLiveManager.shared.roomIdStr isEqualToString:IntToString(model.room_id)]) { // 同一间房间
            [[EMOLiveManager shared] bubblesAction];
        }else
        {
            [EMOCommenMethods showAlertTitle:@"提 示" message:@"您已在房间中，是否退出并加入新房间" cancelButtonTitle:@"取消" sureButtonTitle:@"确认进入" cancelBlock:^{ } sureBlock:^{

                [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
            }];
        }
    }else
    {
        [EMOLiveManager.shared joinRoomAction:IntToString(model.room_id) roomName:model.room_name pwd:@"" creat:NO];
    }

}
/** 如果你需要自定义cell样式，请在实现此代理方法返回你的自定义cell的class。 */
- (Class)customCollectionViewCellClassForCycleScrollView:(SDCycleScrollView *)view
{
 
    return [EMONewTJCollectionViewCell class];
}
/** 如果你自定义了cell样式，请在实现此代理方法为你的cell填充数据以及其它一系列设置 */
- (void)setupCustomCell:(UICollectionViewCell *)cell forIndex:(NSInteger)index cycleScrollView:(SDCycleScrollView *)view
{
    EMONewTJCollectionViewCell * tjCell =(EMONewTJCollectionViewCell *)cell;
    
    tjCell.dataModel=self.dataArray[index];
}



#pragma mark -- LazyLoad
- (SDCycleScrollView *)cycleScrollView {
    if (!_cycleScrollView) {
        _cycleScrollView = [[SDCycleScrollView alloc] init];
        _cycleScrollView.delegate = self;
        _cycleScrollView.backgroundColor = UIColor.clearColor;
        _cycleScrollView.pageControlStyle = SDCycleScrollViewPageContolStyleClassic;
        _cycleScrollView.autoScroll = YES;
        _cycleScrollView.infiniteLoop = YES;
        _cycleScrollView.showPageControl = NO;
        _cycleScrollView.scrollDirection = UICollectionViewScrollDirectionVertical;
        _cycleScrollView.autoScrollTimeInterval = 5;
    }
    return _cycleScrollView;
}
- (UIImageView *)bgImgView
{
    if (!_bgImgView)
    {
        _bgImgView =[[UIImageView alloc]initWithImage:IMAGE(@"newTJBg")];
        _bgImgView.contentMode=UIViewContentModeScaleAspectFit;
        _bgImgView.clipsToBounds=YES;
        _bgImgView.userInteractionEnabled=YES;
    }
    return _bgImgView;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
