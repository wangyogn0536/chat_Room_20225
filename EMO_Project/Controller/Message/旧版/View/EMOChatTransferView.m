//
//  EMOChatTransferView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/5.
//

#import "EMOChatTransferView.h"

@interface EMOChatTransferView ()

@property (weak, nonatomic) IBOutlet UITextField *textTF;
@property (weak, nonatomic) IBOutlet UILabel *valueLab;


@end

@implementation EMOChatTransferView

- (instancetype)init
{
    self = [[NSBundle mainBundle]loadNibNamed:@"EMOChatTransferView" owner:self options:nil][0];
    if (self) {
        
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = YES;
        self.yy_radius = 5;
        
        self.frame = FRAME((KSCREEN_W-350)/2, (KSCREEN_H- 200)/2-30, 350, 200);
        
        [_textTF addTarget:self action:@selector(textFieldChanged:) forControlEvents:UIControlEventEditingChanged];

        [self getWalletRequest];
    }
    return self;
}

- (void)getWalletRequest{
    WS(weakSelf);
    [EMONetWork emo_get:api_my_wallet param:@{} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc&&!CheckDictNull(response.data)){

            NSInteger coin = [response.data[@"coin"] integerValue];
            
            weakSelf.valueLab.text = FORMAT(@"账户余额：%zd币",coin);
        }
        
    }];
    
}

-(void)textFieldChanged:(UITextField *)textField{
    
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@" " withString:@""];
    textField.text = [textField.text stringByReplacingOccurrencesOfString:@"." withString:@""];

    NSInteger num = [textField.text integerValue];
    if (num > 999999) {
        textField.text = @"999999";
    }
    
    if (num < 0) {
        textField.text = @"0";
    }

}

- (IBAction)submitClickAction:(UIButton *)sender {
    
    NSInteger num = [_textTF.text integerValue];

    if (num <= 0) {
        HUD(@"转账金额必须大于0");
        return;
    }
    

    WS(weakSelf);
    [EMOHUDManager.shareInstance show];
    [EMONetWork emo_post:api_transfer_account param:@{@"user_id":@(self.user_id),@"num":@(num)} succ:^(EMOResponse * _Nonnull response) {
        if (response.isSucc) {
            
            if (weakSelf.transferClcikBlock) {
                weakSelf.transferClcikBlock(num,weakSelf.user_id);
            }
            
        }else
        {
            HUD(@"转账异常，请联系管理员");
            [EMOHUDManager.shareInstance hide];
        }
        [weakSelf dismiss];
    }];
    
}

@end
