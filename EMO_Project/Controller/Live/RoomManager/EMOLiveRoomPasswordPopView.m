//
//  EMOLiveRoomPasswordPopView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/22.
//

#import "EMOLiveRoomPasswordPopView.h"

#import "CRBoxInputView.h"

@interface EMOLiveRoomPasswordPopView ()

/** <#statements#>  */
@property (nonatomic, assign) BOOL    isEdit;
/** <#statements#>  */
@property (nonatomic, copy) NSString   * pwdStr;

@end


@implementation EMOLiveRoomPasswordPopView

- (instancetype)initWithFrame:(CGRect)frame edit:(BOOL)isEdit
{
    self = [super initWithFrame:frame];
    if (self) {
        
        self.isEdit = isEdit;

        self.touchNoRespod=YES;
        self.backgroundColor = [FCOLOR(@"#000000") colorWithAlphaComponent:0.6];
        self.mainView.backgroundColor = FCOLOR(@"#242237");
        self.hiddenHeight=-((KSCREEN_H-230)/2);

        [self.mainView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.equalTo(self);
            make.bottom.equalTo(self.mas_bottom).offset(self.hiddenHeight);
            make.height.mas_equalTo(230);
        }];
        self.mainView.cornerRadius=15;
        
        UILabel *titleLab = [UILabel labelWithText:isEdit? @"设置密码" : @"输入房间密码" font:PFSCRegular(14) textColor:@"#FFFFFF" textAlignment:NSTextAlignmentCenter];
        [self.mainView addSubview:titleLab];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(10);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(37);
        }];
        
        UIButton * cancleBtn =[UIButton buttonWithTitle:@"取消" titleColor:@"#999999" font:PFSCRegular(12)];
        WS(weakSelf);
        [cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf closeView];
        }];
        [self.mainView addSubview:cancleBtn];
        [cancleBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.centerY.mas_equalTo(titleLab);
            make.right.mas_equalTo(-10);
            make.size.mas_equalTo(SIZE(40, 30));
        }];

        UIView * lineView1 =[UIView new];
        lineView1.backgroundColor=FCOLOR(@"#413F57");
        
        [self.mainView addSubview:lineView1];
        [lineView1 mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(46);
            make.right.left.mas_equalTo(self.mainView);
            make.height.mas_equalTo(.5);
        }];

        
        
        CRBoxInputCellProperty *cellProperty = [CRBoxInputCellProperty new];
        cellProperty.showLine = YES; //必需
        cellProperty.cellBorderColorNormal = UIColor.clearColor;
        cellProperty.cellBorderColorSelected = UIColor.clearColor;
        cellProperty.cellBorderColorFilled = UIColor.clearColor;
        cellProperty.cellCursorColor = FCOLOR(@"#916BFE");
        cellProperty.cellCursorHeight = 25;
        cellProperty.cellFont = PFSCRegular(21);
        cellProperty.cellTextColor = FCOLOR(@"#333333");
        
        cellProperty.customLineViewBlock = ^CRLineView * _Nonnull{
        CRLineView *lineView = [CRLineView new];
        lineView.underlineColorNormal = FCOLOR(@"#999999");
        lineView.underlineColorSelected = FCOLOR(@"#999999");
        lineView.underlineColorFilled = FCOLOR(@"#8886FF");
            
        [lineView.lineView mas_remakeConstraints:^(MASConstraintMaker *make) {
            make.height.mas_equalTo(2);
            make.left.right.bottom.offset(0);
        }];

        lineView.selectChangeBlock = ^(CRLineView * _Nonnull lineView, BOOL selected) {
            if (selected) {
                [lineView.lineView mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.height.mas_equalTo(2);
                }];
            } else {
                [lineView.lineView mas_updateConstraints:^(MASConstraintMaker *make) {
                    make.height.mas_equalTo(2);
                }];
            }
        };
            
            return lineView;
        }; //可选

        CRBoxInputView *boxInputView = [[CRBoxInputView alloc] initWithCodeLength:4];
        boxInputView.customCellProperty = cellProperty;
        [boxInputView loadAndPrepareViewWithBeginEdit:YES];
        boxInputView.frame = FRAME(60, 77, KSCREEN_W-120, 50);
        [self.mainView addSubview:boxInputView];
        boxInputView.textDidChangeblock = ^(NSString * _Nullable text, BOOL isFinished) {
          
            if (isFinished) {
                NSLog(@"------------- %@",text);
                weakSelf.pwdStr = text;
            }
            
        };
        
        UIButton * commitBtn =[UIButton buttonWithTitle:@"确定" titleColor:@"#ffffff" font:PFSCRegular(16)];
        [commitBtn setBackgroundColor:FCOLOR(@"#916BFE")];
        [commitBtn addTouchHandler:^(UIButton * _Nonnull button) {
            [weakSelf saveRoomDetailAction];
        }];
        [self.mainView addSubview:commitBtn];

        [commitBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-30);
            make.left.mas_equalTo(self.mainView).offset(15);
            make.right.mas_equalTo(self.mainView).offset(-15);
            make.height.mas_equalTo(44);
        }];

        commitBtn.circle=YES;
    }
    return self;
}

- (void)saveRoomDetailAction{
        
    if (!self.isEdit)
    {
        if (self.pwdStr.length == 4) {
            [self closeView];

            if (self.passwordCallBack) {
                self.passwordCallBack(self.pwdStr);
            }
        }

    }else
    {
        if (self.pwdStr.length <4)
        {
            HUD(@"请输入密码");
            return;
        }
        
        NSMutableDictionary *dict = @{}.mutableCopy;
        [dict setValue:@(self.roomDetailModel.room_id) forKey:@"room_id"];

        [dict setValue:KIFISNULL(self.pwdStr) forKey:@"pwd"];
        WS(weakSelf);
        [EMONetWork emo_post:api_room_update param:dict succ:^(EMOResponse * _Nonnull response) {
            if (response.isSucc) {
            
                weakSelf.roomDetailModel.pwd = weakSelf.pwdStr;
                [EMOLiveManager.shared reportRoomActionEvent:@"3" UserId:@"" Wheat:@""];

                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomEditAction, @{@"model":weakSelf.roomDetailModel});
                [weakSelf closeView];
            }
        }];
        

    }
}
- (void)startAnimation
{
    
    [UIView animateWithDuration:0.2 animations:^{
        self.hidden = NO;
//        [self layoutIfNeeded];
    } completion:^(BOOL finished) { }];
}

@end
