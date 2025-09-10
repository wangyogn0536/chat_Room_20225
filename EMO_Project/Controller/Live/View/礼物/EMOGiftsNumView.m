//
//  EMOGiftsNumView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/29.
//

#import "EMOGiftsNumView.h"
#import "EMOGiftNumberCell.h"

@interface EMOGiftsNumView ()<UITableViewDelegate,UITableViewDataSource>

/** <#statements#>  */
@property (nonatomic, strong) UIView   * view;



@end

@implementation EMOGiftsNumView

- (instancetype)init
{
    self = [super init];
    if (self) {
        
        self.backgroundColor = RGBS(0xffffff, 0.01);
        
        UIView *view = UIView.new;
        view.backgroundColor = RGBS(0x000000, 0.9);
        view.yy_radius = 10;
        [self addSubview:view];
        _view = view;
        
        UITableView *tbView = [[UITableView alloc]init];
        tbView.rowHeight = 30;
        tbView.delegate = self;
        tbView.dataSource = self;
        tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        tbView.backgroundColor = UIColor.clearColor;
        tbView.bounces = NO;
        [view addSubview:tbView];
        [tbView registerCellNib:@"EMOGiftNumberCell"];
        
        tbView.frame = FRAME(0, 5, 134, 210);
        
        UIButton *button = [UIButton creatNormalButton:FCOLOR(@"#8A94FF") contentAlig:0 font:PFSCMedium(16) title:@"其他数量"];
        [button addTarget:self action:@selector(buttonAction) forControlEvents:UIControlEventTouchUpInside];
        [view addSubview:button];
        
        button.frame = FRAME(0, 215, 134, 40);
        
        self.dataArr = @[
        
            @{
                @"num":@"1",
                @"title":@"一心一意"
            },
            @{
                @"num":@"10",
                @"title":@"十全十美"
            },
            @{
                @"num":@"66",
                @"title":@"一切顺利"
            },
            @{
                @"num":@"99",
                @"title":@"长长久久"
            },
            @{
                @"num":@"188",
                @"title":@"要抱抱"
            },
            @{
                @"num":@"520",
                @"title":@"我爱你"
            },
            @{
                @"num":@"1314",
                @"title":@"一生一世"
            },
        
        ].mutableCopy;
        
        [view mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-kTabBottomHeight-47);
            make.right.mas_equalTo(-27);
            make.size.mas_equalTo(SIZE(134, 255));
        }];
    }
    return self;
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    EMOGiftNumberCell *cell = [tableView dequeueReusableCellWithIdentifier:@"EMOGiftNumberCell" forIndexPath:indexPath];
    
    NSDictionary *dict = self.dataArr[indexPath.row];
    
    cell.numLab.text = dict[@"num"];
    cell.titleLab.text = dict[@"title"];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataArr.count;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath{
    
    self.hidden = YES;

    if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
        
        NSDictionary *dict = self.dataArr[indexPath.row];
        NSString *numStr = dict[@"num"];
        
        [self.delegate _viewSelect:numStr index:0];
        
    }
    
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{

    for (UITouch * touch in touches) {

        if (touch.view != self) {
            return;
        }
    }

    self.hidden = YES;

}



- (void)buttonAction{
    
    // 1.创建UIAlertController
   UIAlertController *alertController = [UIAlertController alertControllerWithTitle:@"礼物数量" message:@"输入打赏数量，最大可输入9999" preferredStyle:UIAlertControllerStyleAlert];
   
   // 2.1 添加文本框
   [alertController addTextFieldWithConfigurationHandler:^(UITextField * _Nonnull textField) {

       [textField addTarget:self action:@selector(textFieldChanged:) forControlEvents:UIControlEventEditingChanged];

       textField.placeholder = @"请输入打赏数量";
       
       textField.keyboardType = UIKeyboardTypeNumberPad;
       textField.textColor = FCOLOR(@"#141414");
       textField.font = PFSCMedium(13);

   }];

    UIAlertAction *cancelAction = [UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) { }];
    [cancelAction setValue:[UIColor colorWithHexString:@"#141414"] forKey:@"titleTextColor"];

        UIAlertAction *
    okAction = [UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:^(UIAlertAction * _Nonnull action) {

        UITextField *envirnmentNameTextField = alertController.textFields.firstObject;
    
        if (self.delegate && [self.delegate respondsToSelector:@selector(_viewSelect:index:)]) {
            
            NSInteger num = [envirnmentNameTextField.text integerValue];
            
            if (num > 0) {
                [self.delegate _viewSelect:IntToString(num) index:0];
            }
            
        }
        
        
    }];
    [okAction setValue:[UIColor colorWithHexString:@"#8C95FF"] forKey:@"titleTextColor"];

    // 2.3 添加按钮
   [alertController addAction:cancelAction];
   [alertController addAction:okAction];
   
   // 3.显示警报控制器
   [EMOCommenMethods.currentVC presentViewController:alertController animated:YES completion:nil];
}



-(void)textFieldChanged:(UITextField *)textField{
    
    NSInteger num = [textField.text integerValue];
    if (num > 9999) {
        textField.text = @"9999";
    }

}

@end
