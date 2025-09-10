//
//  EMOYuJianSkillViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/21.
//

#import "EMOYuJianSkillViewController.h"

#import "EMOYujianTextChooseView.h"

#import "EMOYujianShowTextView.h"

#import "EMOYuJianRecordView.h"

#import "EMOYuJianChoosePickView.h"

#import "IQKeyboardManager.h"

#import "EMOSkillVoiceModel.h"

#import "EMOLameTool.h"


@interface EMOYuJianSkillViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)EMOYujianTextChooseView * typeView;

@property(nonatomic,strong)EMOYujianShowTextView * inputView;

@property(nonatomic,strong)EMOYuJianRecordView * voiceView;

@property(nonatomic, strong) NSMutableArray * listArray;

@property(nonatomic,strong)UIButton * agreedBtn;

@property(nonatomic,strong)UIButton * commitBtn;

@property(nonatomic,strong)EMOSkillVoiceModel * selectM;


@end

@implementation EMOYuJianSkillViewController

-(void)viewWillAppear:(BOOL)animated
{
    [super viewWillAppear:animated];
    [[IQKeyboardManager sharedManager] setEnable:YES];
}
-(void)viewWillDisappear:(BOOL)animated
{
    [super viewWillDisappear:animated];
    [[IQKeyboardManager sharedManager] setEnable:NO];
}
- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    id traget = self.navigationController.interactivePopGestureRecognizer.delegate;
    UIPanGestureRecognizer * pan = [[UIPanGestureRecognizer alloc]initWithTarget:traget action:nil];
    [self.view addGestureRecognizer:pan];
    
    [self.view endEditing:YES];
    [self initUI];
    [self requestSkillVoiceTypeList];
}

- (void)backBtnClick
{
    [self.voiceView invalidateRecord];
    [self.navigationController popViewControllerAnimated:YES];
}

-(void)changeOldData
{
    if (self.isUpdate)
    {
        self.selectM=[EMOSkillVoiceModel new];
        self.selectM.voiceId=self.model.voice_id;
        self.selectM.name=[self getVoiceName];
        
        self.typeView.contentStr=self.selectM.name;
        
        self.inputView.contentStr=self.model.notice;
        
        self.voiceView.pathStr=self.model.voice_url;
        
        self.agreedBtn.selected=YES;
    }
}
-(NSString *)getVoiceName
{
    NSString * voiceName;
    for (EMOSkillVoiceModel * model in self.listArray)
    {
        if (model.voiceId==self.model.voice_id)
        {
            voiceName=model.name;
        }
    }
    return voiceName;
}
#pragma makr network

-(void)requestSkillVoiceTypeList
{
    WS(weakSelf);
    [[EMOHUDManager shareInstance] show];
    [EMONetWork emo_get:api_verify_voice_list param:@{} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];
        
        if (response.isSucc&&!CheckArrayNull(response.data))
        {
            NSMutableArray *datas = [EMOSkillVoiceModel mj_objectArrayWithKeyValuesArray:response.data];
            weakSelf.listArray=[NSMutableArray arrayWithArray:datas];
            [weakSelf changeOldData];
        }
    }];
}

-(void)changeSkillIsUpdate:(BOOL)isUpdate
{
    if (!self.selectM) {
        HUD(@"请选择音色");
        return;
    }
    if (KStringIsNull(self.inputView.inputStr)) {
        HUD(@"请输入展示文案");
        return;
    }
    //    if (self.inputView.inputStr.length<10) {
    //        HUD(@"请十位数以上的展示文案");
    //        return;
    //    }
    
    
    
    if (KStringIsNull(self.voiceView.pathStr)) {
        HUD(@"请录入声音资料");
        return;
    }
//    if (!self.agreedBtn.selected)
//    {
//        HUD(@"请阅读并勾选同意《EMO开播协议》");
//        return;
//    }
    if ([self.voiceView.pathStr containsString:@"http"])
    {
        if (self.isUpdate)
        {
            [self changeSkillVer:self.voiceView.pathStr];
        }else
        {
            [self commitSkillVer:self.voiceView.pathStr];
        }
    }else
    {
        WS(weakSelf);
        [self uploadAudio:self.voiceView.pathStr Succes:^(NSString *path) {
            
            NSLog(@"path____%@",path);
            if (weakSelf.isUpdate)
            {
                [weakSelf changeSkillVer:path];
            }else
            {
                [weakSelf commitSkillVer:path];
            }
        }];
    }
}
-(void)changeSkillVer:(NSString *)voiceUrl
{
    NSDictionary * dict =@{@"voice_id":KIFISNULL(self.selectM.voiceId),
                           @"notice":KIFISNULL(self.inputView.inputStr),
                           @"voice_url":KIFISNULL(voiceUrl),
                           @"id":KIFISNULL(self.model.skillId),
    };
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    
    [EMONetWork emo_post:api_verify_skill_edit param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];
        
        if (response.isSucc)
        {
            HUD(@"修改成功");
            
            [weakSelf pushWithName:@"EMOSkillStatusViewController" params:@{@"skillid":KIFISNULL(weakSelf.model.skill_id),@"skillcategoryid":KIFISNULL(weakSelf.model.skill_category_id),@"titleStr":KIFISNULL(weakSelf.titleStr)}];
        }
    }];
}

-(void)commitSkillVer:(NSString *)voiceUrl
{
    NSDictionary * dict =@{@"voice_id":KIFISNULL(self.selectM.voiceId),
                           @"notice":KIFISNULL(self.inputView.inputStr),
                           @"voice_url":KIFISNULL(voiceUrl),
                           @"skill_id":KIFISNULL(self.model.skillId),
                           @"skill_category_id":KIFISNULL(self.model.skill_category_id)
    };
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    
    //
    [EMONetWork emo_post:api_verify_skill_verify param:dict succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];
        
        if (response.isSucc)
        {
            HUD(@"提交成功");
            
            [weakSelf pushWithName:@"EMOSkillStatusViewController" params:@{@"skillid":KIFISNULL(weakSelf.model.skillId),@"skillcategoryid":KIFISNULL(weakSelf.model.skill_category_id),@"titleStr":KIFISNULL(weakSelf.titleStr)}];
            
        }
    }];
    
}
- (void)uploadAudio:(NSString *)path Succes:(void(^)(NSString *path))succ{
    
    NSString *tempPath = [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES) lastObject];
    NSString *filePath = [tempPath stringByAppendingPathComponent:@"audioSource.MP3"];

    if (![EMOLameTool audioPCMtoMP3:path mp3FilePath:filePath]) {
        return;
    }
    NSURL *url = [NSURL fileURLWithPath:filePath];

    NSData *data = [NSData dataWithContentsOfURL:url];
    
    if (data) {
        [EMOHUDManager.shareInstance show];
        [EMONetWork EMO_updateAudio:data api:api_system_upload param:@{@"path":@"other"} succ:^(EMOResponse * _Nonnull response) {
            
            if (response.isSucc) {
                NSString * path =FORMAT(@"%@",response.data[@"file"]);
                succ(path);
            }
            [EMOHUDManager.shareInstance hide];
        }];
    }
}

-(void)initUI
{
    self.title=self.titleStr;
    
    self.fd_prefersNavigationBarHidden=NO;
    
    [self.view addSubview:self.scrollView];
    [self.view addSubview:self.commitBtn];
    
    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace+44+40+40, 0));
    
    self.commitBtn.sd_layout
        .leftSpaceToView(self.view, 15)
        .rightSpaceToView(self.view, 15)
        .bottomSpaceToView(self.view, kSafeBottomSpace+40)
        .heightIs(44);
    
    self.commitBtn.circle=YES;
    YYLabel * protocolLab = [[YYLabel alloc]init];
    protocolLab.textAlignment = NSTextAlignmentCenter;
    protocolLab.text = @"阅读并同意《EMO开播协议》";
    protocolLab.font = PFSCRegular(10);
    NSDictionary *attributes = @{NSForegroundColorAttributeName: FCOLOR(@"#999999")};
    NSMutableAttributedString * attribute = [[NSMutableAttributedString alloc] initWithString:protocolLab.text attributes:attributes];
    
    [attribute setTextHighlightRange:[[attribute string] rangeOfString:@"《EMO开播协议》"] color:FCOLOR(@"#333333") backgroundColor:[UIColor whiteColor] tapAction:^(UIView * _Nonnull containerView, NSAttributedString * _Nonnull text, NSRange range, CGRect rect)
     {
        [EMOAPPTool toWebController:@"EMO开播协议" url:EMO_SKILL navi:YES];
    }];
    protocolLab.attributedText = attribute;
    
    
//    [self.view addSubview:protocolLab];
//    protocolLab.sd_layout
//        .centerXEqualToView(self.view)
//        .bottomSpaceToView(self.commitBtn, 10)
//        .heightIs(26)
//        .widthIs(160);
//
//    [self.view addSubview:self.agreedBtn];
//
//    self.agreedBtn.sd_layout
//        .centerYEqualToView(protocolLab)
//        .rightSpaceToView(protocolLab, 5)
//        .heightIs(30)
//        .widthIs(30);
    
    
    
    [self.scrollView addSubview:self.typeView];
    [self.scrollView addSubview:self.inputView];
    [self.scrollView addSubview:self.voiceView];
    
    
    
    self.typeView.sd_layout
        .topSpaceToView(self.scrollView, 15)
        .leftSpaceToView(self.scrollView, 0)
        .rightSpaceToView(self.scrollView, 0)
        .heightIs(44);
    
    self.inputView.sd_layout
        .leftSpaceToView(self.scrollView, 0)
        .rightSpaceToView(self.scrollView, 0)
        .topSpaceToView(self.typeView, 0)
        .heightIs(165);
    
    self.voiceView.sd_layout
        .leftSpaceToView(self.scrollView, 0)
        .rightSpaceToView(self.scrollView, 0)
        .topSpaceToView(self.inputView, 10)
        .heightIs(180);
    
    [self.scrollView setupAutoContentSizeWithBottomView:self.voiceView bottomMargin:10];
    
}

#pragma mark lazy

- (UIScrollView *)scrollView
{
    if (!_scrollView)
    {
        _scrollView =[UIScrollView new];
        _scrollView.showsVerticalScrollIndicator=NO;
    }
    return _scrollView;
}
- (EMOYujianTextChooseView *)typeView
{
    if (!_typeView){
        _typeView=[EMOYujianTextChooseView new];
        _typeView.titleStr=@"音色选择";
        _typeView.contentStr=@"选择音色";
        
        WS(weakSelf);
        [_typeView addTapGestureWithAction:^(UITapGestureRecognizer * _Nonnull gesture) {
            [weakSelf.view endEditing:YES];
            EMOYuJianChoosePickView *chooseView = [[EMOYuJianChoosePickView alloc]initWithFrame:RootVC.view.bounds];
            chooseView.titleStr=@"选择音色";
            
            if (!CheckArrayNull(weakSelf.listArray)) {
                chooseView.listArray=weakSelf.listArray.mutableCopy;
            }
            chooseView.chooseBlock = ^(EMOSkillVoiceModel * _Nonnull selectM) {
                weakSelf.typeView.contentStr=selectM.name;
                weakSelf.selectM=selectM;
            };
            [RootVC.view addSubview:chooseView];
            [chooseView startAnimation];
        }];
    }
    return _typeView;
}
- (EMOYujianShowTextView *)inputView
{
    if (!_inputView){
        _inputView=[EMOYujianShowTextView new];
    }
    return _inputView;
}
- (EMOYuJianRecordView *)voiceView
{
    if (!_voiceView){
        _voiceView=[EMOYuJianRecordView new];
        WS(weakSelf);
        _voiceView.actionBlock = ^{
            [weakSelf.view endEditing:YES];
        };
    }
    return _voiceView;
}
- (UIButton *)commitBtn
{
    if (!_commitBtn)
    {
        _commitBtn=[UIButton buttonWithTitle:@"提交申请" titleColor:@"#FFFFFF" font:PFSCRegular(16)];
        [_commitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_commitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf changeSkillIsUpdate:weakSelf.isUpdate];
        }];
        
    }
    return _commitBtn;
}
- (UIButton *)agreedBtn
{
    if (!_agreedBtn)
    {
        _agreedBtn=[UIButton buttonWithImage:@"未选中"];
        [_agreedBtn setImage:IMAGE(@"选中") forState:UIControlStateSelected];
        WS(weakSelf);
        [_agreedBtn addTouchHandler:^(UIButton * _Nonnull button) {
            weakSelf.agreedBtn.selected=!weakSelf.agreedBtn.selected;
        }];
    }
    return _agreedBtn;
}
- (NSMutableArray *)listArray
{
    if (!_listArray)
    {
        _listArray =[NSMutableArray array];
    }
    return _listArray;
}


@end
