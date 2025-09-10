//
//  EMOChatGiftRecordCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/12.
//

#import "EMOChatGiftRecordCell.h"

@implementation EMOChatGiftRecordCell

 
- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        self.view.backgroundColor=KClearColor;
        [self.unRedLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.right.mas_equalTo(self.view.mas_right).offset(0);
            make.bottom.mas_equalTo(0);
            make.top.mas_equalTo(self.view.mas_bottom);
        }];
        
        
    }
    return self;
}
- (void)onUserInfoUpdate:(NSNotification *)notification
{
    NSDictionary *userInfoDic = notification.object;

    NSLog(@"_获取到用户信息1__%@",userInfoDic);

    if (self.message.messageDirection==MessageDirection_RECEIVE)
    {
        if ([self.message.senderUserId isEqualToString:userInfoDic[@"userId"]])
        {
            [self updateUserInfoUI:userInfoDic[@"userInfo"]];
        }
    }
}
- (void)updateUserInfoUI:(RCUserInfo *)userInfo {
    __weak typeof(self) weakSelf = self;
    dispatch_async(dispatch_get_main_queue(), ^{
        if (userInfo.portraitUri.length > 0) {
            [weakSelf.avatarView setImageURL:[NSURL URLWithString:userInfo.portraitUri]];
        }
    });
}


- (void)cellDataObj:(EMOChatModel *)model{
    self.message = model.msg;
    RCMessage *msg = model.msg;

    RCTextMessage * content =(RCTextMessage *)msg.content;
        
    self.unRedLab.text = msg.sentStatus==SentStatus_READ?@"已读":@"未读";
    if (self.time != 0) {
                
        if (self.time >= msg.sentTime) {
            self.unRedLab.text = FORMAT(@"已读");
        }
    }

    UIEdgeInsets edgeInsets = UIEdgeInsetsMake(15, 15, 15, 15);
    UIImageResizingMode mode = UIImageResizingModeStretch;
    UIImage *newImage = [IMAGE(@"mygiftrecorditembk") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
    [self.bubblesView setImage:IMAGE(@"mygiftrecorditembk")];

    if (msg.messageDirection==MessageDirection_SEND)
    {

        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:YES];
        self.userID = USER.info.user_id;

    }else
    {
        RCUserInfo * userInfo =[RCIM.sharedRCIM getUserInfoCache:model.msg.targetId];

        [self.avatarView emo_AFImage:userInfo.portraitUri placehoderImage:DEFAULT_USERHEAD];
        [self makeConstraints:NO];
        self.userID=[[EMOAPPTool chatToUserID:model.msg.targetId] integerValue];
    }
    self.titleLab.attributedText = [self formatMessageString:content.content];



    if (msg.sentStatus == SentStatus_FAILED || model.type == 1) {
        self.unRedLab.text = @"发送失败";
    }

    if ([self.unRedLab.text isEqualToString:@"已读"]) {
        self.unRedLab.textColor = FCOLOR(@"#929292");
    }else{
        self.unRedLab.textColor = FCOLOR(@"#8886FF");
    }
}

- (void)makeConstraints:(BOOL)isSelf{
    
    if (isSelf) {
        [self.avatarView emo_AFImage:USER.info.avatar placehoderImage:DEFAULT_USERHEAD];
        self.unRedLab.hidden = NO;
//        self.view.backgroundColor = FCOLOR(@"#8886F7");
        self.titleLab.textColor = FCOLOR(@"#ffffff");
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.right.mas_equalTo(-60);
            make.left.mas_greaterThanOrEqualTo(60);
            make.bottom.mas_equalTo(-20);
        }];
        [self.bubblesView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(UIEdgeInsetsZero);
        }];
        [self.titleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.right.mas_equalTo(-16);
            make.top.mas_equalTo(14);
            make.bottom.mas_equalTo(-14);
            make.height.mas_greaterThanOrEqualTo(15);
        }];
        
    }else{
                
        self.unRedLab.hidden = YES;
//        self.view.backgroundColor = FCOLOR(@"#ffffff");
        self.titleLab.textColor = FCOLOR(@"#ffffff");
        
        [self.avatarView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(10);
            make.size.mas_equalTo(SIZE(40, 40));
        }];
        
        [self.view mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.left.mas_equalTo(60);
            make.right.mas_lessThanOrEqualTo(-60);
            make.bottom.mas_equalTo(-10);
        }];
        [self.bubblesView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.edges.mas_equalTo(UIEdgeInsetsZero);
        }];

        [self.titleLab mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(16);
            make.right.mas_equalTo(-16);
            make.top.mas_equalTo(14);
            make.bottom.mas_equalTo(-14);
            make.height.mas_greaterThanOrEqualTo(15);
        }];
        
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


@end
