//
//  EMOMainCharmCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOMainCharmCell.h"
#import "EMOMainCharmPriceCell.h"
#import "EMOBindUserInfoView.h"
#import "EMOBindThirdInfoView.h"
#import "EMOCharmWithdrawalVC.h"

@interface EMOMainCharmCell ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (weak, nonatomic) IBOutlet UILabel *totlaLab;
@property (weak, nonatomic) IBOutlet UICollectionView *collectView;
@property (weak, nonatomic) IBOutlet UITextField *textTF;

@property (weak, nonatomic) IBOutlet UIView *wechatView;
@property (weak, nonatomic) IBOutlet UIView *aliView;

@property (weak, nonatomic) IBOutlet UIButton *bindBtn;
@property (weak, nonatomic) IBOutlet UIButton *replaceBtn;
@property (weak, nonatomic) IBOutlet UILabel *wechatNameLab;
@property (weak, nonatomic) IBOutlet UILabel *aliNLabame;
@property (weak, nonatomic) IBOutlet UILabel *aliUserLab;

@property (weak, nonatomic) IBOutlet NSLayoutConstraint *cons_h;
@property (weak, nonatomic) IBOutlet UIButton *wechatBtn;
@property (weak, nonatomic) IBOutlet UIButton *aliBtn;
@property (weak, nonatomic) IBOutlet UILabel *tiLab;

/** 支付方式  */
@property (nonatomic, assign) NSInteger    payType;
/** 选中状态  */
@property (nonatomic, assign) NSInteger    selectIndex;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * dataArr;

/** <#statements#>  */
@property (nonatomic, strong) EMOBindUserInfoView   * bindView;
/** <#statements#>  */
@property (nonatomic, strong) EMOBindThirdInfoView   * thirdView;
@end

@implementation EMOMainCharmCell

- (void)dealloc{
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

- (EMOBindThirdInfoView *)thirdView{
    if (!_thirdView) {
        _thirdView = [[EMOBindThirdInfoView alloc]initWithFrame:EMOCommenMethods.currentVC.view.bounds];
        [EMOCommenMethods.currentVC.view addSubview:_thirdView];
    }
    
    _thirdView.bindModel = self.bindModel;
    
    return _thirdView;
}


- (EMOBindUserInfoView *)bindView{
    if (!_bindView) {
        _bindView = [[EMOBindUserInfoView alloc]initWithFrame:EMOCommenMethods.currentVC.view.bounds];
        [EMOCommenMethods.currentVC.view addSubview:_bindView];
    }
    
    _bindView.accountModel = self.accountModel;
    
    return _bindView;
}


- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
    
    UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
    layout.itemSize = SIZE(105, 65);
    layout.minimumLineSpacing = 10;
    layout.minimumInteritemSpacing = (KSCREEN_W-40 - 315)/2;
    _collectView.collectionViewLayout = layout;
    _collectView.delegate = self;
    _collectView.dataSource = self;
    
    [_collectView registerNib:[UINib nibWithNibName:@"EMOMainCharmPriceCell" bundle:nil] forCellWithReuseIdentifier:@"EMOMainCharmPriceCell"];
    
    [_textTF addTarget:self action:@selector(textFieldDidChangeValue:) forControlEvents:UIControlEventEditingChanged];
        
    self.payType = 0;
    
    _dataArr = @[
    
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
            @"price":@"5000",
            @"num":@"50000"
        },
        
    ].mutableCopy;

    _wechatView.hidden = YES;
    _aliView.hidden = YES;
    _replaceBtn.hidden = YES;
    
    _cons_h.constant = 47;
    
    _collectView.hidden = YES;

}


- (nonnull __kindof UICollectionViewCell *)collectionView:(nonnull UICollectionView *)collectionView cellForItemAtIndexPath:(nonnull NSIndexPath *)indexPath {
           EMOMainCharmPriceCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOMainCharmPriceCell" forIndexPath:indexPath];
    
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
    
    _textTF.text = @"";
    [self endEditing:YES];
}

//这里可以通过发送object消息获取注册时指定的UITextField对象
- (void)textFieldDidChangeValue:(UITextField *)textfield
{
//    UITextField *sender = textfield;
//    NSInteger num = [sender.text integerValue];
//
//    if (num > 9999) {
//        sender.text = @"9999";
//        num = 9999;
//    }
//
//    if (num <= 0) {
//
//        sender.text = @"";
//        _selectIndex = 0;
//
//    }else{
        
        _selectIndex = -1;
//        sender.text = IntToString(num);
//
//    }
    
    [_collectView reloadData];

}




- (IBAction)buttonAction:(UIButton *)sender {
    
    if (self.bindModel.is_real_name == 0 || self.bindModel.is_real_name == 2) {
        [self.thirdView startAnimation];
        return;
    }

    if (self.bindModel.is_real_name == 3) {
        HUD(@"实名认证审核中");
        return;
    }

    if (sender.tag == 0 || sender.tag == 1) { //更换绑定信息
        [self.bindView startAnimation];
        return;
    }


    if (sender.tag == 2 || sender.tag ==3 ) {
        
        _wechatBtn.selected = NO;
        _aliBtn.selected = NO;
        sender.selected = YES;
        
        if (sender.tag == 2) {
            self.payType = self.accountModel.tx_weixin_info.id;
        }else{
            self.payType = self.accountModel.tx_alipay_info.id;
        }
        
        return;
    }
    
    if (sender.tag == 4) { // 提现
        
        //HUD(@"收益提现") ; ///api/wallet/withdrawal
        
        NSInteger num = 0;
        if (_selectIndex == -1) {
            
            num = [_textTF.text integerValue];
            
            if (num < 100) {
                HUD(@"提现金额须大于等于100");
                return;
            }
            
        }else{
            
            NSDictionary *dict = _dataArr[_selectIndex];
            num = [dict[@"price"] integerValue];

        }
        
        if (self.payType == 0) {
            HUD(@"请选择提现平台");
            return;
        }
        WS(weakSelf);
        [EMONetWork emo_post:api_wellet_withdrawal param:@{@"tx_id":@(self.payType),@"money":@(num)} succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
                HUD(@"申请提现发起成功");
                
                if (weakSelf.delegate && [weakSelf.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
                    [weakSelf.delegate _tableviewSelect:weakSelf index:0];
                }
            }
        }];
        
    }
    
    
}

- (void)cellDataObj:(EMOBaseModel *)model{

    if (self.bindModel.is_real_name) {
        int count = 0;

        if (self.accountModel.is_tx_weixin) {
            count ++;
            _wechatView.hidden = NO;
            _bindBtn.hidden = YES;
            _replaceBtn.hidden = NO;
            
            _wechatNameLab.text = FORMAT(@"微信昵称：%@",self.accountModel.tx_weixin_info.name);
        }
        
        if (self.accountModel.is_tx_alipay) {
            count ++;
            _aliView.hidden    = NO;
            _bindBtn.hidden = YES;
            _replaceBtn.hidden = NO;
            
            _aliNLabame.text = FORMAT(@"支付宝实名：%@",self.accountModel.tx_alipay_info.name);
            _aliUserLab.text = FORMAT(@"支付宝账号：%@",self.accountModel.tx_alipay_info.account);
        }
        
        if (count == 2) {
            _cons_h.constant = 47*2 + 10;
        }
    }

    if (self.charmValue < 100) {
        _tiLab.text = @"（可提现：0元）";
    }else{
        
        _tiLab.text = FORMAT(@"（可提现：%.2f元）",self.charmValue/10.00);
        
    }
    
}

- (void)setCharmValue:(CGFloat)charmValue{
    _charmValue = charmValue;
    
    _totlaLab.text = FORMAT(@"%.2f",charmValue);
    
}


@end
