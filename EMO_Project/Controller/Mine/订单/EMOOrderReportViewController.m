//
//  EMOOrderReportViewController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOOrderReportViewController.h"

#import "EMOReportTagView.h"

#import "EMOOrderInputView.h"

#import "EMOReportImgView.h"

#import "EMOImageVideoModel.h"

@interface EMOOrderReportViewController ()

@property(nonatomic ,strong)UIScrollView * scrollView;

@property(nonatomic,strong)EMOReportTagView * tagView;
@property(nonatomic,strong)EMOOrderInputView * inputView;
@property(nonatomic,strong)EMOReportImgView * imageView;
@property(nonatomic,strong)UIButton * commitBtn;

@property(nonatomic,strong)NSString * inputStr;
@property(nonatomic,strong)NSMutableArray * selectArray;


@end

@implementation EMOOrderReportViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.title=@"投诉申请";
    self.fd_prefersNavigationBarHidden=NO;
    [self hbdbarShadowHidden];
    [self setupSubViews];

}


-(void)setupSubViews
{
    self.view.backgroundColor=WhiteColor;
    [self.view addSubview:self.scrollView];
    [self.view addSubview:self.commitBtn];

    self.scrollView.sd_layout.spaceToSuperView(UIEdgeInsetsMake(0, 0, kSafeBottomSpace+44, 0));

    self.commitBtn.sd_layout
    .leftSpaceToView(self.view, 15)
    .rightSpaceToView(self.view, 15)
    .bottomSpaceToView(self.view, kSafeBottomSpace+80)
    .heightIs(44);
    
    self.commitBtn.circle=YES;
    
//    [self.scrollView addSubview:self.tagView];
    [self.scrollView addSubview:self.inputView];
    [self.scrollView addSubview:self.imageView];

//    self.tagView.sd_layout
//    .leftEqualToView(self.scrollView)
//    .rightEqualToView(self.scrollView)
//    .topSpaceToView(self.scrollView, 0);


    self.inputView.sd_layout
    .leftSpaceToView(self.scrollView, 15)
    .rightSpaceToView(self.scrollView, 15)
    .topSpaceToView(self.scrollView, 10)
    .heightIs(120);
    
    self.inputView.cornerRadius=10;
    self.imageView.sd_layout
    .leftEqualToView(self.scrollView)
    .rightEqualToView(self.scrollView)
    .topSpaceToView(self.inputView, 0);

    [self.scrollView setupAutoContentSizeWithBottomView:self.imageView bottomMargin:10];

    
//    NSArray *array =@[@"三个字",@"三个字",@"三个字三个字",@"三三个字三个字个字",@"三个字",@"三个三个字三个字字",@"三个字",@"三个字",@"三个字",@"三个字",@"三三个字三个字三个字三个字个字",@"三个字",@"三三个字个字"];
//
//    self.tagView.tagArray=array;
    
}

-(void)commit
{
    if (KStringIsNull(self.inputStr))
    {
        HUD(@"请输入投诉原因");
        return;
    }
    if (!CheckArrayNull(self.selectArray))
    {
        [self uploadFiles];
    }else
    {
        [self reportOrder:@""];
    }
}


- (void)uploadFiles {
    NSMutableArray* result = [NSMutableArray array];
    
    [EMOHUDManager.shareInstance show];

    dispatch_group_t group = dispatch_group_create();
    
    for (NSInteger i = 0; i < self.selectArray.count; i++)
    {
        
        dispatch_group_enter(group);
        
        dispatch_group_async(group, dispatch_get_global_queue(DISPATCH_QUEUE_PRIORITY_DEFAULT, 0), ^{
            
            EMOImageVideoModel * model =self.selectArray[i];
            if (model.type==2)
            {
                [EMONetWork EMO_updateImage:@[model.coverImage].mutableCopy api:api_system_upload param:@{@"path":@"image"} succ:^(EMOResponse * _Nonnull response) {
                   
                    if (response.isSucc) {
                        
                        NSString *imgUrlStr = response.data[@"file"];
                        [result addObject:imgUrlStr];
                    }
                    dispatch_group_leave(group);

                }];

            }else
            {
                NSURL *url = [NSURL fileURLWithPath:model.pathStr];
                NSData *data = [NSData dataWithContentsOfURL:url];
                
                if (data) {
                    [EMONetWork EMO_updateAudio:data api:api_system_upload param:@{@"path":@"other"} succ:^(EMOResponse * _Nonnull response) {
                        
                        if (response.isSucc) {
                            NSString * path =FORMAT(@"%@",response.data[@"file"]);
                            [result addObject:path];
                        }
                        dispatch_group_leave(group);

                    }];
                }
            }
        });
       
    }
    
    dispatch_group_notify(group, dispatch_get_main_queue(), ^{
        NSLog(@"上传完成!");
        [EMOHUDManager.shareInstance hide];

        [self reportOrder:[result componentsJoinedByString:@","]];
    });
}

-(void)reportOrder:(NSString *)files
{
    [[EMOHUDManager shareInstance] show];
    WS(weakSelf);
    [EMONetWork emo_post:api_order_complaint_order param:@{@"order_id":self.orderId,@"content":KIFISNULL(self.inputStr),@"uploads_url":KIFISNULL(files)} succ:^(EMOResponse * _Nonnull response) {
        [[EMOHUDManager shareInstance] hide];

        if (response.isSucc)
        {
            [weakSelf.navigationController popViewControllerAnimated:YES];

            HUD(@"已成功提交投诉");
        }
    }];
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

- (EMOReportTagView *)tagView
{
    if (!_tagView)
    {
        _tagView=[EMOReportTagView new];
    }
    return _tagView;
}
- (EMOOrderInputView *)inputView
{
    if (!_inputView)
    {
        _inputView=[EMOOrderInputView new];
        _inputView.showNumLab=YES;
        _inputView.canInput=YES;
        _inputView.maxInputCount=20;
        _inputView.placeHolderStr=@"请填写投诉说明";
        WS(weakSelf);
        _inputView.inputBlock = ^(NSString * _Nonnull textStr) {
            weakSelf.inputStr=textStr;
        };

    }
    return _inputView;
}
- (EMOReportImgView *)imageView
{
    if (!_imageView)
    {
        _imageView=[EMOReportImgView new];
        WS(weakSelf);

        _imageView.dataArrayBlock = ^(NSMutableArray * _Nonnull dataArray) {
            weakSelf.selectArray=[NSMutableArray arrayWithArray:dataArray];
        };
    }
    return _imageView;
}
- (UIButton *)commitBtn
{
    if (!_commitBtn)
    {
        _commitBtn=[UIButton buttonWithTitle:@"提交申请" titleColor:@"#FFFFFF" font:PFSCRegular(16)];
        [_commitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        WS(weakSelf);
        [_commitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf commit];
        }];
    }
    return _commitBtn;
}

@end
