//
//  EMORoomEditOtherCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/19.
//

#import "EMORoomEditOtherCell.h"
#import "UICollectionViewLeftAlignedLayout.h"

@interface EMORoomEditOtherCell ()<UITextViewDelegate>

@property (weak, nonatomic) IBOutlet UILabel *numLab;

/** <#statements#>  */
@property (nonatomic, assign) NSInteger    selectIndex;

/** <#statements#>  */
@property (nonatomic, copy) NSArray   * imgArr;

@end

@implementation EMORoomEditOtherCell

- (void)awakeFromNib {
    [super awakeFromNib];

    self.backgroundColor = KClearColor;
    self.contentView.backgroundColor = KClearColor;
    
    _textView.placeholder = @"请输入房间公告";
    _textView.placeholderColor = RGBS(0xffffff, 0.5);

    _textView.delegate = self;
    
}



- (void)textViewDidChange:(UITextView *)textView{

    int num = 300;
    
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
    
    _numLab.text = FORMAT(@"%zd/300",textView.text.length);
    CGFloat height = [textView.text heightWithFont:PFSCRegular(13) lineSpace:0 size:SIZE(KSCREEN_W-60, MAXFLOAT)] + 25;

    _noteStr = textView.text;
    
    if (self.delegate && [self.delegate respondsToSelector:@selector(_tableviewSelect:index:)]) {
        [self.delegate _tableviewSelect:self index:2];
    }
}


- (void)setRoomDetailModel:(EMORoomModel *)roomDetailModel{
    
    _roomDetailModel = roomDetailModel;
    
    self.textView.text = roomDetailModel.note;
    
    
    self.noteStr = roomDetailModel.note;
    
    self.numLab.text = FORMAT(@"%zd/300",_textView.text.length);

}


@end
