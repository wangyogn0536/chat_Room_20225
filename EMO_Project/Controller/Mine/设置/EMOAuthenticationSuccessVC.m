//
//  EMOAuthenticationSuccessVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/25.
//

#import "EMOAuthenticationSuccessVC.h"

@interface EMOAuthenticationSuccessVC ()

@property (weak, nonatomic) IBOutlet UILabel *nameLab;
@property (weak, nonatomic) IBOutlet UILabel *cardLab;

@end

@implementation EMOAuthenticationSuccessVC

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view from its nib.
    
    self.nameLab.text = self.nameStr;
    self.cardLab.text = [NSString hidePartWithStr:self.cardStr holderSingleStr:@"*" location:4 length:12];
    
}


- (IBAction)buttonAction:(UIButton *)sender {
    
    [self.navigationController popViewControllerAnimated:YES];
    
}

@end
