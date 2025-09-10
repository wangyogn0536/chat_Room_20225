//
//  EMONobleVipItemCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/5/14.
//

#import "EMONobleVipItemCell.h"

@interface EMONobleVipItemCell ()

@property (weak, nonatomic) IBOutlet UIView *view;


@end

@implementation EMONobleVipItemCell

- (void)awakeFromNib {
    [super awakeFromNib];

    [self.view az_backgroundWithVerticalColors:@[FCOLOR(@"#222222"),FCOLOR(@"#3A3C3B")]];

}


- (void)setPrivilege:(NSArray *)privilege{
    
    //图片的宽高
    CGFloat width  = (KSCREEN_W-30) / 3;
    CGFloat height = 105;
    //距离边框的距离
    CGFloat marign = 3;
    
    for (int i=0; i<privilege.count; i++) {
        EMOPrivilegeModel *model = privilege[i];
        
        NSInteger col = i % 3;//第几列
        NSInteger row = i / 3;//第几行
        CGFloat x =  col * (width  + marign);
        CGFloat y =  37 + row * (height + marign);
        
        UIView *bView = [[UIView alloc]init];
        bView.frame = FRAME(x, y, width, height);
        [_view addSubview:bView];
        
        UIImageView *imgView = [[UIImageView alloc]init];
        [bView addSubview:imgView];
        [imgView emo_AFImage:model.icon_url placehoderImage:@" "];
        
        UILabel *titleLab = [UILabel labelWithText:model.name font:PFSCMedium(12) textColor:@"#FDD3AA" textAlignment:NSTextAlignmentCenter];
        titleLab.textColor = model.is_have?FCOLOR(@"#FDD3AA"):RGBS(0xFDD3AA, 0.5);
        [bView addSubview:titleLab];
        
        UILabel *detailLab = [UILabel labelWithText:model.msgContent font:PFSCMedium(10) textColor:@"#FDD3AA" textAlignment:NSTextAlignmentCenter];
        detailLab.numberOfLines = 2;
        detailLab.textColor = model.is_have?RGBS(0xFDD3AA, 0.5):RGBS(0xFDD3AA, 0.25);
        [bView addSubview:detailLab];
        
        [imgView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.size.mas_equalTo(SIZE(55, 55));
            make.centerX.mas_equalTo(0);
            make.top.mas_equalTo(0);
        }];
        
        [titleLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(imgView.mas_bottom).offset(10);
            make.centerX.mas_equalTo(0);
            make.height.mas_equalTo(12);
        }];
        
        [detailLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.mas_equalTo(titleLab.mas_bottom).offset(5);
            make.centerX.mas_equalTo(0);
            make.width.mas_equalTo(65);
        }];
        
    }
    
    
    
}


@end
