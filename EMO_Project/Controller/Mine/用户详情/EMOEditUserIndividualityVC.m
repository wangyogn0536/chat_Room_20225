//
//  EMOEditUserIndividualityVC.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/24.
//

#import "EMOEditUserIndividualityVC.h"

@interface EMOEditUserIndividualityVC ()<UITextViewDelegate>

@property (weak, nonatomic) IBOutlet UITextView *qianTextView;
@property (weak, nonatomic) IBOutlet UILabel *numLab;

@end

@implementation EMOEditUserIndividualityVC

- (void)viewDidLoad {
    [super viewDidLoad];

    self.fd_prefersNavigationBarHidden = NO;
    self.navigationItem.title = @"个性签名";

    _qianTextView.placeholder = @"输入签名更容易得到互动呦~";
    _qianTextView.placeholderColor = FCOLOR(@"#CBCBCB");
    _qianTextView.delegate = self;
}


- (void)textViewDidChange:(UITextView *)textView{

    int num = 20;
    
    NSString *lang = [[UITextInputMode currentInputMode] primaryLanguage];
    if ([lang isEqualToString:@"zh-Hans"]) {
        UITextRange *selectedRange = [textView markedTextRange];
        UITextPosition *position = [textView positionFromPosition:selectedRange.start offset:0];
        if (!position) {
            if(textView.text.length > num) {
                textView.text = [textView.text substringToIndex:num];
                HUD(FORMAT(@"文字不得超过%d个字",num));
            }
        }else{
            return;
        }
    }else{
        if (textView.text.length > num) {
            textView.text= [textView.text substringToIndex:num];
            HUD(FORMAT(@"文字不得超过%d个字",num));
        }
    }
    
    _numLab.text = FORMAT(@"%zd/20",textView.text.length);
    
    
}

- (IBAction)submitAction:(UIButton *)sender {
    
    if (_qianTextView.text.length == 0) {
        return;
    }
    
    if (self.saveAutographBack) {
        self.saveAutographBack(_qianTextView.text);
    }
    
    [self.navigationController popViewControllerAnimated:YES];
}

@end
