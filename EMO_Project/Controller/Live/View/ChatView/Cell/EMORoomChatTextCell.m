//
//  EMORoomChatTextCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMORoomChatTextCell.h"
#import "EMOUserLevelView.h"

@interface EMORoomChatTextCell ()

/** 头像  */
@property (nonatomic, strong) UIImageView   * avatarView;
@property (nonatomic, strong) UIImageView   * avatarBoxView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * nameLab;
/** 聊天气泡  */
@property (nonatomic, strong) UIImageView   * bubblesView;
/** <#statements#>  */
@property (nonatomic, strong) UILabel   * titleLab;

/** <#statements#>  */
@property (nonatomic, strong) UIImageView   * sexView;

/** 等级图标  */
@property (nonatomic, strong) EMOUserLevelView   * charmView;

//贵族
@property (nonatomic, strong) UIImageView   * nobleView;

/** <#statements#>  */
@property (nonatomic, strong) EMORoomChatModel   * model;

@end

@implementation EMORoomChatTextCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    
    if (self) {
        
        self.backgroundColor = UIColor.clearColor;
        
        _avatarView = [[UIImageView alloc]initWithImage:IMAGE(DEFAULT_USERHEAD)];
        _avatarView.contentMode = 2;
        _avatarView.yy_radius = 15;
        _avatarView.userInteractionEnabled = YES;
        [self.contentView addSubview:_avatarView];
        
        _avatarBoxView = [[UIImageView alloc]init];
        _avatarBoxView.contentMode = 2;
        _avatarBoxView.userInteractionEnabled = YES;
        [self.contentView addSubview:_avatarBoxView];

        UILongPressGestureRecognizer *longPgr = [[UILongPressGestureRecognizer alloc]initWithTarget:self action:@selector(longPressGestureAction:)];
        longPgr.minimumPressDuration = 1;
        [_avatarBoxView addGestureRecognizer:longPgr];
        
        [_avatarBoxView addTarget:self action:@selector(avatarAction)];
        
        _nameLab = [UILabel labelWithText:@"昵称最长七个字" font:PFSCRegular(10) textColor:@"#ffffff" textAlignment:0];
        _nameLab.textColor = RGBS(0xffffff, 0.5);
        [self.contentView addSubview:_nameLab];
        
        
        UIEdgeInsets edgeInsets = UIEdgeInsetsMake(15, 15, 15, 15);
        UIImageResizingMode mode = UIImageResizingModeStretch;
        UIImage *newImage = [IMAGE(@"mychattextbk") resizableImageWithCapInsets:edgeInsets resizingMode:mode];
        _bubblesView = [[UIImageView alloc]initWithImage:newImage];
        [self.contentView addSubview:_bubblesView];
        
        _titleLab = [UILabel labelWithText:@"欢迎来到房间名称，有偿互动陪玩厅 10金*爆音 33金*高爆欢迎来到房间名称，有偿互动陪玩厅 10金*爆音 33金*高爆" font:PFSCMedium(13) textColor:@"#ffffff" textAlignment:0];
        _titleLab.numberOfLines = 0;
        [_bubblesView addSubview:_titleLab];

        _sexView = [[UIImageView alloc]initWithImage:IMAGE(@"EMO_boy_img_1")];
        [self.contentView addSubview:_sexView];
        
        _charmView = [[EMOUserLevelView alloc]init];
        [self.contentView addSubview:_charmView];
        
        _nobleView = [[UIImageView alloc]init];
        [self.contentView addSubview:_nobleView];
        
        [_avatarView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(30, 30));
            make.left.mas_equalTo(15);
            make.top.mas_equalTo(5);
        }];
        
        [_avatarBoxView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(45, 45));
            make.center.mas_equalTo(_avatarView);
        }];
        
        [_nameLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_avatarView.mas_right).offset(10);
            make.top.mas_equalTo(5);
            make.height.mas_equalTo(14);
        }];
        
        [_sexView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(16, 16));
            make.left.mas_equalTo(_nameLab.mas_right).offset(2);
            make.centerY.mas_equalTo(_nameLab);
        }];
        
        [_charmView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_sexView.mas_right).offset(2);
            make.centerY.mas_equalTo(_nameLab);
            make.size.mas_equalTo(SIZE(45, 20));
        }];
        
        [_nobleView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(_charmView.mas_right).offset(2);
            make.centerY.mas_equalTo(_nameLab);
            make.size.mas_equalTo(SIZE(20, 20));
        }];
        
        [_bubblesView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(55);
            make.top.mas_equalTo(_nameLab.mas_bottom).offset(10);
            make.bottom.mas_equalTo(-5);
            make.right.mas_lessThanOrEqualTo(-15);
        }];
        
        [_titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(11);
            make.right.mas_equalTo(-10);
            make.top.mas_equalTo(8);
            make.bottom.mas_equalTo(-8);
        }];
    }
    
    return self;
}

- (void)cellDataObj:(EMORoomChatModel *)model{
    
    _model = model;
    
    NSString *content;
    
    if (model.imType == TEXT_MSG) {
        
        content = model.content;
        
    }else if (model.imType == AT_TEXT_MSG){
        
        NSDictionary *dict = [model.content mj_JSONObject];
        content = dict[@"message"];
        
    }
    

    _titleLab.attributedText = [self formatMessageString:content];
    [_avatarView emo_AFImage:model.fromUserInfo.avatar placehoderImage:DEFAULT_USERHEAD];
    [_avatarBoxView emo_AFImage:model.fromUserInfo.dress_info.seat_url placehoderImage:@" "];
    
    
    _nameLab.text = model.fromUserInfo.nickname;
    _sexView.image = model.fromUserInfo.sex==1? IMAGE(@"EMO_boy_img_1"):IMAGE(@"EMO_girl_img_1");
    _charmView.levelUrl=model.fromUserInfo.level_info.icon_url;
    _charmView.levelNum=model.fromUserInfo.level_info.level;
    [_nobleView emo_AFImage:model.fromUserInfo.nobel_info.icon_url placehoderImage:@" "];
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

- (void)avatarAction{
    
    [self lookRoomUserCardRequest:self.model.fromUserInfo.user_id];
    
}

- (void)longPressGestureAction:(UILongPressGestureRecognizer *)longPressRecognizer{
    
    if (longPressRecognizer.state != UIGestureRecognizerStateBegan) return ;
    
    if (self.model.fromUserInfo.user_id == USER.info.user_id) {
        HUD(@"爱生活，爱自己");
        return;
    }
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomAtUserAction, @{@"name":self.model.fromUserInfo.nickname});
    
}

// 查看用户资料卡
- (void)lookRoomUserCardRequest:(NSInteger)user_id{
    
    EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomLookUserDetail, @{@"userId":@(user_id)});
}

@end
