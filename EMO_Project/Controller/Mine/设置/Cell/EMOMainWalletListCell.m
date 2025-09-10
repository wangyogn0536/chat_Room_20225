//
//  EMOMainWalletListCell.m
//  iOS_Project
//
//  Created by 张维 on 2021/8/24.
//

#import "EMOMainWalletListCell.h"
#import "EMOMainWalletCell.h"
#import "EMOWXPayModel.h"

@interface EMOMainWalletListCell ()<UICollectionViewDelegate,UICollectionViewDataSource>


@property (weak, nonatomic) IBOutlet UICollectionView *collectView;
@property (weak, nonatomic) IBOutlet UITextField *textTF;
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UILabel *numLab2;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *collect_cons_h;
@property (weak, nonatomic) IBOutlet NSLayoutConstraint *view_h;
@property (weak, nonatomic) IBOutlet UIView *view;
@property (weak, nonatomic) IBOutlet UIButton *btn_1;
@property (weak, nonatomic) IBOutlet UIButton *btn_2;
/** 支付方式  */
@property (nonatomic, assign) NSInteger    payType;
/** 选中状态  */
@property (nonatomic, assign) NSInteger    selectIndex;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;

@end

@implementation EMOMainWalletListCell

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.itemSize = SIZE(115, 90);
    layout.minimumLineSpacing = 10;
    layout.minimumInteritemSpacing = (KSCREEN_W-30 - 345)/2;
    _collectView.collectionViewLayout = layout;
    _collectView.delegate = self;
    _collectView.dataSource = self;
    
    [_collectView registerNib:[UINib nibWithNibName:@"EMOMainWalletCell" bundle:nil] forCellWithReuseIdentifier:@"EMOMainWalletCell"];
    
    self.view.backgroundColor = UIColor.whiteColor;
    _numLab.hidden = YES;
    _numLab2.hidden = YES;

    _textTF.tintColor = [UIColor clearColor];
    
    [_textTF addTarget:self action:@selector(textFieldDidChangeValue:) forControlEvents:UIControlEventEditingChanged];

    self.payType = 2;
    
    _dataArr = @[
    
        @{
            @"price":@"6",
            @"num":@"60"
        },
        @{
            @"price":@"30",
            @"num":@"300"
        },
        @{
            @"price":@"100",
            @"num":@"1000"
        },
        @{
            @"price":@"200",
            @"num":@"2000"
        },
        @{
            @"price":@"300",
            @"num":@"3000"
        },
        @{
            @"price":@"500",
            @"num":@"5000"
        },
        @{
            @"price":@"1000",
            @"num":@"10000"
        },
        @{
            @"price":@"3000",
            @"num":@"30000"
        },
        @{
            @"price":@"5000",
            @"num":@"50000"
        },
        
        
    ].mutableCopy;
    
    _btn_2.selected = YES;

}

- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOMainWalletCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMainWalletCell" forIndexPath:indexPath];
    
    cell.dict = _dataArr[indexPath.row];
    cell.isCellSelect = (indexPath.row == _selectIndex)? YES:NO;
    
    return cell;
}

- (NSInteger)collectionView:(nonnull UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section {
    return _dataArr.count;
}

- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{
    _selectIndex = indexPath.row;
    [collectionView reloadData];
    
    [self endEditing:YES];
    _textTF.text = @"";
    _numLab.hidden = YES;
    _numLab2.hidden = YES;
}

//这里可以通过发送object消息获取注册时指定的UITextField对象
- (void)textFieldDidChangeValue:(UITextField *)textfield
{
    UITextField *sender = textfield;
    NSInteger num = [sender.text integerValue];
    
    if (num > 9999) {
        sender.text = @"9999";
        num = 9999;
    }
    
    if (num <= 0) {
        sender.text = @"";
        _numLab.hidden = YES;
        _numLab2.hidden = YES;
        
        _selectIndex = 0;
        
    }else{
        
        _selectIndex = -1;
        
        sender.text = IntToString(num);
        _numLab.hidden = NO;
        _numLab2.hidden = NO;
        
    }

    _numLab.text = IntToString(num);
    _numLab2.text = FORMAT(@"(%zd金币)",num*10);
    
    [_collectView reloadData];

}


- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag < 3) {
        _btn_1.selected = NO;
        _btn_2.selected = NO;
        sender.selected = YES;
        self.payType = sender.tag;
    }
    
    if (sender.tag == 3) {
        
//        [EMOAPPTool toWebController:@"用户充值协议" url:EMO_protocal navi:YES];
        
    }else if (sender.tag == 4){
        
        NSString *title = @"TOTALK";
        UIPasteboard *pasteboard = [UIPasteboard generalPasteboard];
        pasteboard.string = title;
        
        if (pasteboard == nil) {
            HUD(@"复制失败");
        } else {
            HUD(@"复制成功");
        }
        
    }else if (sender.tag == 5){
        
        NSMutableDictionary *dict = @{}.mutableCopy;
        [dict setObject:@(_payType) forKey:@"pay_type"];
        if (_selectIndex == -1) {
            NSInteger priceNum = [_numLab.text integerValue];
            if (priceNum < 9) {
                HUD(@"充值金额不得小于9元");
                return;
            }
            
            [dict setObject:_numLab.text forKey:@"money"];
        }else{
            NSDictionary *dataDic = _dataArr[_selectIndex];
            [dict setObject:dataDic[@"price"] forKey:@"money"];
        }
        
        [EMONetWork emo_post:api_third_recharge param:dict succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
                
                NSString *order_no = response.data[@"order_no"];
                if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
                    [self.delegate _tableviewSelect:order_no index:0];
                }
                
                if (self.payType == 2) { // 微信
                    EMOWXPayModel *payModel = [EMOWXPayModel mj_objectWithKeyValues:[response.data[@"content"] mj_JSONObject]];
                    //调起微信支付
                    
                    PayReq* req             = [[PayReq alloc] init];
                    req.partnerId           = payModel.partnerid;
                    req.prepayId            = payModel.prepayid;
                    req.nonceStr            = payModel.noncestr;
                    req.timeStamp           = payModel.timestamp;
                    req.package             = payModel.package;
                    req.sign                = payModel.sign;
                    
                    [WXApi sendReq:req completion:^(BOOL success) {

                    }];
                }else{
//                    NSString * url = response.data[@"content"];
//                    [[AlipaySDK defaultService] payOrder:url fromScheme:@"" callback:^(NSDictionary *resultDic) {
//
//                    }];
                    
                }
                
            }
        }];
        
        
    }
    
    
}

- (void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
