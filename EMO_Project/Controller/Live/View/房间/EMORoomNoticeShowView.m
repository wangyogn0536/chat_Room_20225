//
//  EMORoomNoticeShowView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/28.
//

#import "EMORoomNoticeShowView.h"

@interface EMORoomNoticeShowView ()

/** mynoticebk  */
@property (nonatomic, strong) UILabel   * textView;

@property (nonatomic, strong) UIImageView   * bkImgView;

@end

@implementation EMORoomNoticeShowView

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
//
        self.actionAnimations = EMOActionViewAnimationAlert;
        self.tapMaskDismiss = NO;
        self.backgroundColor = UIColor.clearColor;
        self.mask.backgroundColor=KClearColor;

        UIView * bkView =[UIView new];
        bkView.backgroundColor=KClearColor;
        [self addSubview:bkView];
        bkView.sd_layout.spaceToSuperView(UIEdgeInsetsZero);

        WS(weakSelf);
        [bkView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf dismiss];
        }];

        _bkImgView = [[UIImageView alloc] initWithImage:IMAGE(@"mynoticebk")];
        _bkImgView.contentMode=UIViewContentModeScaleToFill;
        _bkImgView.userInteractionEnabled=YES;
        [self addSubview:_bkImgView];
        
        _bkImgView.sd_layout
        .leftSpaceToView(self, 15)
        .topSpaceToView(self, kStatusBarHeight+85)
        .widthIs(205)
        .heightIs(135);
                
        UIScrollView *scrollView=UIScrollView.new;
        scrollView.backgroundColor=KClearColor;
        //开启横向弹动效果
        scrollView.alwaysBounceVertical = YES;
        //隐藏竖向滚动条
        scrollView.showsVerticalScrollIndicator = NO;
        [_bkImgView addSubview:scrollView];
        scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(20, 10, 10, 10));

        
        _textView = [[UILabel alloc]init];
        _textView.font = PFSCRegular(12);
        _textView.textColor = FCOLOR(@"#000000");
        _textView.text=@"暂无公告";
        _textView.isAttributedContent=YES;
        [scrollView addSubview:_textView];

        _textView.sd_layout
        .leftSpaceToView(scrollView, 0)
        .topSpaceToView(scrollView, 0)
        .rightSpaceToView(scrollView, 0)
        .autoHeightRatio(0);

        [_textView setMaxNumberOfLinesToShow:0];

        [scrollView setupAutoContentSizeWithBottomView:_textView bottomMargin:10];

        
    }
    return self;
}

- (void)updateDetail:(NSString *)detailStr
{
    if (!KStringIsNull(detailStr))
    {
//        _textView.text = detailStr;
        _textView.attributedText = [self formatMessageString:detailStr];

    }
}
- (NSAttributedString *)formatMessageString:(NSString *)text
{
    //先判断text是否存在
    if (text == nil || text.length == 0) {
        NSLog(@"TTextMessageCell formatMessageString failed , current text is nil");
        return [[NSMutableAttributedString alloc] initWithString:@""];
    }
    //1、创建一个可变的属性字符串
    NSMutableAttributedString *attributeString = [[NSMutableAttributedString alloc] initWithString:text];

    //2、通过正则表达式来匹配字符串
    NSString *regex_emoji = @"\\[[a-zA-Z0-9\\/\\u4e00-\\u9fa5]+\\]"; //匹配表情

    NSError *error = nil;
    NSRegularExpression *re = [NSRegularExpression regularExpressionWithPattern:regex_emoji options:NSRegularExpressionCaseInsensitive error:&error];
    if (!re) {
        NSLog(@"%@", [error localizedDescription]);
        return attributeString;
    }

    NSArray *resultArray = [re matchesInString:text options:0 range:NSMakeRange(0, text.length)];

    NSString *filename = [[NSBundle mainBundle]pathForResource:@"emoji111" ofType:@"plist"];
    NSMutableArray *datas = [NSMutableArray arrayWithContentsOfFile:filename];
    NSMutableArray *dataArr = [EMOFaceEmojiModel mj_objectArrayWithKeyValuesArray:datas];

    //3、获取所有的表情以及位置
    //用来存放字典，字典中存储的是图片和图片对应的位置
    NSMutableArray *imageArray = [NSMutableArray arrayWithCapacity:resultArray.count];
    //根据匹配范围来用图片进行相应的替换
    for(NSTextCheckingResult *match in resultArray) {
        //获取数组元素中得到range
        NSRange range = [match range];
        //获取原字符串中对应的值
        NSString *subStr = [text substringWithRange:range];

        for (EMOFaceEmojiModel *face in dataArr) {
            if ([face.face_name isEqualToString:subStr]) {
                //face[i][@"png"]就是我们要加载的图片
                //新建文字附件来存放我们的图片,iOS7才新加的对象
                NSTextAttachment *textAttachment = [[NSTextAttachment alloc] init];
                
                UIImage *image = IMAGE(face.face_name);
                
                //给附件添加图片
                textAttachment.image = image;
                //调整一下图片的位置,如果你的图片偏上或者偏下，调整一下bounds的y值即可
                textAttachment.bounds = CGRectMake(0, -(PFSCMedium(15).lineHeight-PFSCMedium(15).pointSize)/2 - 5, PFSCMedium(15).pointSize + 10, PFSCMedium(15).pointSize + 10);
                //把附件转换成可变字符串，用于替换掉源字符串中的表情文字
                NSAttributedString *imageStr = [NSAttributedString attributedStringWithAttachment:textAttachment];
                //把图片和图片对应的位置存入字典中
                NSMutableDictionary *imageDic = [NSMutableDictionary dictionaryWithCapacity:2];
                [imageDic setObject:imageStr forKey:@"image"];
                [imageDic setObject:[NSValue valueWithRange:range] forKey:@"range"];
                //把字典存入数组中
                [imageArray addObject:imageDic];
                break;
            }
        }
    }

    //4、从后往前替换，否则会引起位置问题
    for (int i = (int)imageArray.count -1; i >= 0; i--) {
        NSRange range;
        [imageArray[i][@"range"] getValue:&range];
        //进行替换
        [attributeString replaceCharactersInRange:range withAttributedString:imageArray[i][@"image"]];
    }

    [attributeString addAttribute:NSFontAttributeName value:PFSCMedium(15) range:NSMakeRange(0, attributeString.length)];

    return attributeString;
}


-(void)cancel
{
    [self dismiss];
}

@end
