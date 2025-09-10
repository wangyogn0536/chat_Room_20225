//
//  EMORoomMusicListCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/17.
//

#import "EMORoomMusicListCell.h"

@interface EMORoomMusicListCell ()

/** 声波  */
@property (nonatomic, strong) SVGAPlayer   * voiceView;
@property (nonatomic, strong) SVGAParser   * parser;

@property(nonatomic,strong)UILabel *sortLab;

@property(nonatomic,strong)UILabel *titleLab;
@property(nonatomic,strong)UILabel *nameLab;

@property(nonatomic,strong)UIButton *rightBtn;

@end
@implementation EMORoomMusicListCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier
{
    self = [super initWithStyle:style reuseIdentifier:reuseIdentifier];
    if (self) {
        [self setSeparatorInset:UIEdgeInsetsMake(0, 0, 0, KSCREEN_W)];
        [self setSelectionStyle:UITableViewCellSelectionStyleNone];
        self.contentView.backgroundColor=KClearColor;
        self.backgroundColor=KClearColor;
        [self setupSubViews];
    }
    return self;
}

-(void)setupSubViews
{
    [self.contentView addSubview:self.sortLab];
    [self.contentView addSubview:self.voiceView];
    [self.contentView addSubview:self.titleLab];
    [self.contentView addSubview:self.nameLab];
    [self.contentView addSubview:self.rightBtn];
    
    self.sortLab.sd_layout
    .leftSpaceToView(self.contentView, 0)
    .centerYEqualToView(self.contentView)
    .widthIs(37)
    .heightIs(20);
    
    self.voiceView.sd_layout
    .leftSpaceToView(self.contentView, 11)
    .centerYEqualToView(self.contentView)
    .widthIs(15)
    .heightIs(15);

    self.titleLab.sd_layout
    .leftSpaceToView(self.contentView, 37)
    .topSpaceToView(self.contentView, 12)
    .heightIs(22);

    [self.titleLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W-100];

    self.nameLab.sd_layout
    .leftSpaceToView(self.contentView, 37)
    .topSpaceToView(self.titleLab, 0)
    .heightIs(19);

    [self.nameLab setSingleLineAutoResizeWithMaxWidth:KSCREEN_W-100];
    
    
    self.rightBtn.sd_layout
    .rightSpaceToView(self.contentView, 20)
    .centerYEqualToView(self.contentView)
    .widthIs(32)
    .heightIs(32);
}

- (void)setMusicModel:(EMOMusicModel *)musicModel
{
    _musicModel=musicModel;
    
    self.sortLab.text=FORMAT(@"%ld",self.sd_indexPath.row+1);
    self.titleLab.text=musicModel.name;
    self.nameLab.text=musicModel.author;

    if (self.palyMusicId==musicModel.musicId)
    {
        [self.sortLab setHidden:YES];
        [self.voiceView setHidden:NO];

        [self playSVGAPlayerAnimation];
        
        self.titleLab.textColor=FCOLOR(@"#FF35D7");
        self.nameLab.textColor=FCOLOR(@"#FF35D7");
    }else
    {
        [self.sortLab setHidden:NO];
        [self.voiceView setHidden:YES];
        self.titleLab.textColor=FCOLOR(@"#ffffff");
        self.nameLab.textColor=FCOLOR(@"#666666");

    }
    if (self.isCollect)
    {
        [self.rightBtn setImage:IMAGE(@"music_delete") forState:0];
    }else
    {
        [self.rightBtn setImage:IMAGE(musicModel.is_collect?@"music_collect_s":@"music_collect") forState:0];
    }
}
-(void)playSVGAPlayerAnimation
{
    [[SVGAParser new] parseWithNamed:@"EMO_room_music" inBundle:[NSBundle mainBundle] completionBlock:^(SVGAVideoEntity * _Nonnull videoItem) {
        if (videoItem) {
            self.voiceView.videoItem = videoItem;
            [self.voiceView startAnimation];
        }
    } failureBlock:^(NSError * _Nonnull error) { }];

}
- (SVGAParser *)parser
{
    if (!_parser)
    {
        _parser = [[SVGAParser alloc]init];
    }
    return _parser;
}

- (SVGAPlayer *)voiceView
{
    if (!_voiceView) {
        _voiceView = [[SVGAPlayer alloc]initWithFrame:FRAME(0, 0, 80, 80)];
        _voiceView.loops = 0;
        _voiceView.clearsAfterStop = true;
        _voiceView.fillMode=@"Forward";
        _voiceView.userInteractionEnabled = NO;
        _voiceView.contentMode = UIViewContentModeScaleAspectFill;
    }
    return _voiceView;
}
- (UILabel *)nameLab
{
    if (!_nameLab)
    {
        _nameLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentLeft];
    }
    return _nameLab;
}

- (UILabel *)titleLab
{
    if (!_titleLab)
    {
        _titleLab=[UILabel labelWithFont:PFSCRegular(14) textColor:@"#666666" textAlignment:NSTextAlignmentLeft];
    }
    return _titleLab;
}

- (UILabel *)sortLab
{
    if (!_sortLab)
    {
        _sortLab=[UILabel labelWithFont:PFSCRegular(12) textColor:@"#ffffff" textAlignment:NSTextAlignmentCenter];
    }
    return _sortLab;
}
- (UIButton *)rightBtn
{
    if (!_rightBtn)
    {
        _rightBtn=[UIButton buttonWithType:UIButtonTypeCustom];
        WS(weakSelf);
        [_rightBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.actionBlock)
            {
                weakSelf.actionBlock(weakSelf.sd_indexPath);
            }
        }];
    }
    return _rightBtn;

}
- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
