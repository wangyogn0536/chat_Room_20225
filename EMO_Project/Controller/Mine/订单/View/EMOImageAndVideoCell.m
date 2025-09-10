//
//  EMOImageAndVideoCell.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/6/20.
//

#import "EMOImageAndVideoCell.h"

#import "EMOImageVideoModel.h"

@implementation EMOImageAndVideoCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self setUI];
    }
    return self;
}

- (void)setUI {
     
    [self.contentView addSubview:self.imageV];
    [self.imageV addSubview:self.cancleBtn];
    [self.imageV addSubview:self.playIcon];

    self.imageV.sd_layout.spaceToSuperView(UIEdgeInsetsZero);

    self.imageV.cornerRadius=10;
    self.cancleBtn.sd_layout
    .rightSpaceToView(self.imageV, 3)
    .topSpaceToView(self.imageV, 3)
    .widthIs(22)
    .heightEqualToWidth();
    
    self.playIcon.sd_layout
    .centerXEqualToView(self.imageV)
    .centerYEqualToView(self.imageV)
    .widthIs(22)
    .heightEqualToWidth();
    
    [self.cancleBtn setHidden:YES];
    [self.playIcon setHidden:YES];

}
- (void)setModel:(EMOBaseModel *)model
{
    _model=model;
    if ([model isKindOfClass:[EMOImageVideoModel class]])
    {
        EMOImageVideoModel * tempModel =(EMOImageVideoModel *)model;
        
        [self.imageV setImage:tempModel.coverImage];
        if (tempModel.type==1)
        {
            [self.cancleBtn setHidden:NO];
            [self.playIcon setHidden:NO];
        }else
        {
            [self.cancleBtn setHidden:NO];
            [self.playIcon setHidden:YES];
        }
    }else{
        [self.imageV setImage:IMAGE(@"report_bk")];

        [self.cancleBtn setHidden:YES];
        [self.playIcon setHidden:YES];
    }
}

- (UIImageView *)imageV{
    if(!_imageV){
        _imageV=UIImageView.new;
        _imageV.contentMode=UIViewContentModeScaleAspectFill;
        _imageV.clipsToBounds=YES;
        _imageV.userInteractionEnabled=YES;

        [_imageV setImage:IMAGE(@"report_bk")];
    }
    return _imageV;
}

- (UIButton *)cancleBtn{
    if(!_cancleBtn){
      _cancleBtn= [UIButton buttonWithType:UIButtonTypeCustom];
       [_cancleBtn setImage:IMAGE(@"report_delete") forState:0 ];
        WS(weakSelf);
        [_cancleBtn addTouchHandler:^(UIButton * _Nonnull button) {
            if (weakSelf.cancleBlock)
            {
                weakSelf.cancleBlock(weakSelf.sd_indexPath);
            }
        }];
    }
    return _cancleBtn;
}
- (UIImageView *)playIcon{
    if(!_playIcon){
         _playIcon = [UIImageView new];
        [_playIcon setImage:[UIImage imageNamed:@"EMO_friend_47"]];
         _playIcon.contentMode=UIViewContentModeScaleAspectFill;
        _playIcon.clipsToBounds=YES;
    }
     return _playIcon;
}

- (UIView *)snapshotView {
    UIView *snapshotView = [[UIView alloc]init];
    
    UIView *cellSnapshotView = nil;
    
    if ([self respondsToSelector:@selector(snapshotViewAfterScreenUpdates:)]) {
        cellSnapshotView = [self snapshotViewAfterScreenUpdates:NO];
    } else {
        CGSize size = CGSizeMake(self.bounds.size.width + 20, self.bounds.size.height + 20);
        UIGraphicsBeginImageContextWithOptions(size, self.opaque, 0);
        [self.layer renderInContext:UIGraphicsGetCurrentContext()];
        UIImage * cellSnapshotImage = UIGraphicsGetImageFromCurrentImageContext();
        UIGraphicsEndImageContext();
        cellSnapshotView = [[UIImageView alloc]initWithImage:cellSnapshotImage];
    }
    
    snapshotView.frame = CGRectMake(0, 0, cellSnapshotView.frame.size.width, cellSnapshotView.frame.size.height);
    cellSnapshotView.frame = CGRectMake(0, 0, cellSnapshotView.frame.size.width, cellSnapshotView.frame.size.height);
    
    [snapshotView addSubview:cellSnapshotView];
    return snapshotView;
}

@end
