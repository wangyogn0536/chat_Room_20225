//
//  EMOCharmExchangeVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/24.
//

#import "EMOCharmExchangeVC.h"

@interface EMOCharmExchangeVC ()
@property (weak, nonatomic) IBOutlet UILabel *numLab;
@property (weak, nonatomic) IBOutlet UITextField *textTF;
@property (weak, nonatomic) IBOutlet UIButton *duiBtn;

/** <#statements#>  */
@property (nonatomic, copy) NSString   * charmValue;

@end

@implementation EMOCharmExchangeVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"魅力值兑换";
    self.view.backgroundColor = FCOLOR(@"#F7F7F7");

    [_textTF addTarget:self action:@selector(textFieldDidChangeValue:) forControlEvents:UIControlEventEditingChanged];

}

- (void)viewWillAppear:(BOOL)animated{
    [super viewWillAppear:animated];
    
    [self getWalletRequest];
}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)) {

            weakSelf.charmValue = FORMAT(@"%.2f",[response.data[@"diamond"] floatValue]);
            
            weakSelf.numLab.text = weakSelf.charmValue;
            
        }
        
    }];
    
}

- (IBAction)buttonAction:(UIButton *)sender {
    
    if (sender.tag == 0) { // 全部
        
        if ([self.charmValue integerValue] <= 0) {
            return;
        }
        
        _textTF.text = self.charmValue;
        
        [self textFieldDidChangeValue:_textTF];
    }else{
        
        if (_textTF.text.length > 0) {
            
            NSInteger num = [_textTF.text integerValue];
            
            if (num < 1) {
                HUD(@"发起兑换必须是大于0整数");
                return;
            }
            
//            if (num % 10 > 0) {
//                HUD(@"发起兑换必须是十的倍数");
//                return;
//            }
            WS(weakSelf);
            [EMONetWork emo_post:api_wallet_exchange param:@{@"diamond":_textTF.text} succ:^(EMOResponse * _Nonnull response) {

                HUD(@"兑换成功");
                
                [weakSelf getWalletRequest];
            }];
            
        }
        
        
    }
    
}

//这里可以通过发送object消息获取注册时指定的UITextField对象
- (void)textFieldDidChangeValue:(UITextField *)textfield
{
    UITextField *sender = textfield;
    NSInteger num = [sender.text integerValue];
    
    if (num > 999999) {
        sender.text = @"999999";
        num = 999999;
    }
    
    if (num <= 0) {
        
        sender.text = @"";
        
    }else{
        
        sender.text = IntToString(num);

    }
    
    if (num < 10) {
        
        [_duiBtn setTitle:@"兑换" forState:0];

    }else{
//        if (num % 10 > 0) {
//
//            [_duiBtn setTitle:@"兑换" forState:0];
//
//        }else if (num % 10 == 0){
            
            [_duiBtn setTitle:FORMAT(@"立即兑换%zd金币",num) forState:0];
            
//        }else{
//
//            [_duiBtn setTitle:@"兑换" forState:0];
//
//        }
    }
    

    
}



@end
