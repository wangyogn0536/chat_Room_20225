//
//  EMOSkillPriceSettingViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/24.
//

#import "EMOSkillPriceSettingViewController.h"

#import "EMOYujianTextChooseView.h"

#import "EMOYuJianChoosePickView.h"

#import "EMOSkillModel.h"

@interface EMOSkillPriceSettingViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)UIImageView * tipImgView;

@property(nonatomic ,strong)EMOYujianTextChooseView * typeView;

@property(nonatomic ,strong)EMOYujianTextChooseView * priceSectionView;

@property(nonatomic ,strong)EMOYujianTextChooseView * priceView;

@property(nonatomic ,strong)NSMutableArray * priceArray;

@end

@implementation EMOSkillPriceSettingViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    [self initUI];
    [self requestSkillSeting];
}

-(void)requestSkillSeting
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];

    [EMONetWork emo_get:api_verify_my_verify_detail param:@{@"id":KIFISNULL(self.skillId)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data))
        {
            
            EMOSkillModel *model = [EMOSkillModel mj_objectWithKeyValues:response.data];
                        
            if (!CheckArrayNull(model.price_list)) {
                weakSelf.priceSectionView.contentStr=FORMAT(@"%@金币~%@金币",model.price_list.firstObject,model.price_list.lastObject);
                [weakSelf.priceArray addObjectsFromArray:model.price_list];

            }else
            {
                [weakSelf.priceArray removeAllObjects];
            }
            if (KStringIsNull(model.set_price))
            {
                weakSelf.priceView.contentStr=@"请选择接单价格";
            }else
            {
                weakSelf.priceView.contentStr=FORMAT(@"%@金币",model.set_price);
            }
        }
        [[EMOHUDManager shareInstance] hide];

    }];
}

-(void)changeSKillPirce:(NSString *)priceStr
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    
    NSDictionary * dict =@{@"skill_id":KIFISNULL(self.skill_Id),
                           @"id":KIFISNULL(self.skillId),
                           @"price":KIFISNULL(priceStr)
    };

    [EMONetWork emo_post:api_verify_my_set_price param:dict succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            weakSelf.priceView.contentStr=FORMAT(@"%@金币",priceStr);
        }
        [EMOHUDManager.shareInstance hide];
    }];

}

-(void)initUI
{
    self.title=@"价格设置";
    self.view.backgroundColor=FCOLOR(@"#F0F0F0");

    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 0, kSafeBottomSpace, 0));
    
    [self.scrollView addSubview:self.tipImgView];
    [self.scrollView addSubview:self.typeView];
    [self.scrollView addSubview:self.priceSectionView];
    [self.scrollView addSubview:self.priceView];

    [self.tipImgView emo_AFImage:self.skillIconStr placehoderImage:@" "];
    self.tipImgView.sd_layout
    .topSpaceToView(self.scrollView, 20)
    .centerXEqualToView(self.scrollView)
    .widthIs(122)
    .heightIs(110);

    self.typeView.sd_layout
    .topSpaceToView(self.tipImgView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        
    self.priceSectionView.sd_layout
    .topSpaceToView(self.typeView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        

    self.priceView.sd_layout
    .topSpaceToView(self.priceSectionView, 10)
    .leftSpaceToView(self.scrollView, 0)
    .rightSpaceToView(self.scrollView, 0)
    .heightIs(40);
        
        
    [self.scrollView setupAutoContentSizeWithBottomView:self.priceView bottomMargin:10];
}

- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
        _scrollView.backgroundColor=WhiteColor;
    }
    return _scrollView;
}

- (UIImageView *)tipImgView
{
    if (!_tipImgView)
    {
        _tipImgView =[UIImageView new];
        _tipImgView.contentMode=UIViewContentModeScaleAspectFill;
        _tipImgView.clipsToBounds=YES;
    }
    return _tipImgView;
}

- (EMOYujianTextChooseView *)typeView
{
    if (!_typeView){
        _typeView=[EMOYujianTextChooseView new];
        _typeView.titleStr=@"声音类型：";
        _typeView.contentStr=@"大叔音";
        _typeView.hiddenArrow=YES;
    }
    return _typeView;
}
- (EMOYujianTextChooseView *)priceSectionView
{
    if (!_priceSectionView){
        _priceSectionView=[EMOYujianTextChooseView new];
        _priceSectionView.titleStr=@"价格区间/小时：";
        _priceSectionView.hiddenArrow=YES;
    }
    return _priceSectionView;
}

- (EMOYujianTextChooseView *)priceView
{
    if (!_priceView){
        _priceView=[EMOYujianTextChooseView new];
        _priceView.titleStr=@"价格设置:";

        WS(weakSelf);
        [_priceView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            if (!CheckArrayNull(weakSelf.priceArray))
            {
                EMOYuJianChoosePickView *creatRoomView = [[EMOYuJianChoosePickView alloc]initWithFrame:RootVC.view.bounds];
                
                creatRoomView.listArray=weakSelf.priceArray;
                creatRoomView.titleStr=@"选择价格";
                
                creatRoomView.chooseTextBlock = ^(NSString * _Nonnull selectStr) {
                    [weakSelf changeSKillPirce:selectStr];
                };
                [RootVC.view addSubview:creatRoomView];
                [creatRoomView startAnimation];
            }
        }];
    }
    return _priceView;
}

- (NSMutableArray *)priceArray
{
    if (!_priceArray)
    {
        _priceArray=[NSMutableArray array];
    }
    return _priceArray;
}
@end


