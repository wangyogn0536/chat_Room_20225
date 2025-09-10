//
//  EMOCustomActionSheet.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/10.
//

#import "EMOCustomActionSheet.h"

#define SPACE 10

@interface EMOCustomActionSheet ()<UITableViewDelegate,UITableViewDataSource>

@property (nonatomic, strong) UIView *maskView;
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray *optionsArr;
@property (nonatomic,   copy) NSString *cancelTitle;
@property (nonatomic, strong) UIView *headView;
@property (nonatomic, strong) UILabel *headLab;
@property (nonatomic,   copy) void(^selectedBlock)(NSString *);
@property (nonatomic,   copy) void(^cancelBlock)(void);
@end

@implementation EMOCustomActionSheet

- (instancetype)initWithOptionsArr:(NSArray*)optionsArr
                      cancelTitle:(NSString*)cancelTitle
                    selectedBlock:(void(^)(NSString *))selectedBlock
                      cancelBlock:(void(^)(void))cancelBlock {
    if (self = [super init]) {

        _optionsArr = optionsArr;
        _cancelTitle = cancelTitle;
        _selectedBlock = selectedBlock;
        _cancelBlock = cancelBlock;
        [self craetUI];
    }
    return self;
}

- (void)craetUI {
    self.frame = [UIScreen mainScreen].bounds;
    self.backgroundColor = [UIColor colorWithHexString:@"#000000" alpha:0.4];
//    [self addSubview:self.maskView];
    [self addSubview:self.tableView];
}

- (UIView*)maskView {
    if (!_maskView) {
        _maskView = [[UIView alloc]initWithFrame:[UIScreen mainScreen].bounds];
        _maskView.backgroundColor = [UIColor blackColor];
        _maskView.alpha = 0.4;
        _maskView.userInteractionEnabled = YES;
    }
    return _maskView;
}

- (UIView *)headView{
    if (!_headView) {
        _headView = [[UIView alloc]init];
        _headView.backgroundColor = UIColor.whiteColor;
        _headView.clipsToBounds=YES;
        _headView.frame = FRAME(0, 0, KSCREEN_W-20, 0);
        self.headLab = [UILabel labelWithText:@"" font:PFSCMedium(12) textColor:@"#929292" textAlignment:NSTextAlignmentCenter];
        [_headView addSubview:self.headLab];
        
        [self.headLab mas_makeConstraints:^(MASConstraintMaker *make) {
            make.top.bottom.mas_equalTo(0);
            make.centerX.mas_equalTo(0);
        }];
    }
    return _headView;
}

- (UITableView *)tableView {
    if (!_tableView) {
        _tableView = [[UITableView alloc]initWithFrame:CGRectZero style:UITableViewStylePlain];
        _tableView.delegate = self;
        _tableView.dataSource = self;
        _tableView.layer.cornerRadius = 10;
        _tableView.clipsToBounds = YES;
        _tableView.rowHeight = 54.0;
        _tableView.bounces = NO;
        _tableView.backgroundColor = [UIColor clearColor];
        _tableView.tableHeaderView = self.headView;
        _tableView.separatorInset = UIEdgeInsetsMake(0, -50, 0, 0);
        [_tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"Navi_Cell"];
    }
    return _tableView;
}
#pragma mark TableViewDel
- (NSInteger)numberOfSectionsInTableView:(UITableView *)tableView {
    return 2;
}

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return (section == 0)?_optionsArr.count:1;
}

- (UITableViewCell*)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"Navi_Cell"];
    if (indexPath.section == 0) {
        cell.textLabel.text = _optionsArr[indexPath.row];
        if (indexPath.row == _optionsArr.count - 1) {
            UIBezierPath *maskPath = [UIBezierPath bezierPathWithRoundedRect:
                                      CGRectMake(0, 0, KSCREEN_W - (SPACE * 2), tableView.rowHeight) byRoundingCorners:
                                      UIRectCornerBottomLeft|UIRectCornerBottomRight cornerRadii:
                                      CGSizeMake(10, 10)];
            CAShapeLayer *maskLayer = [[CAShapeLayer alloc]init];
            maskLayer.frame = cell.contentView.bounds;
            maskLayer.path = maskPath.CGPath;
            cell.layer.mask = maskLayer;
        }
    } else {
        cell.textLabel.text = _cancelTitle;
        UIBezierPath *maskPath = [UIBezierPath bezierPathWithRoundedRect: CGRectMake(0, 0, KSCREEN_W - (SPACE * 2), tableView.rowHeight) byRoundingCorners: UIRectCornerAllCorners cornerRadii: CGSizeMake(25, 25)];
        CAShapeLayer *maskLayer = [[CAShapeLayer alloc]init];
        maskLayer.frame = cell.contentView.bounds;
        maskLayer.path = maskPath.CGPath;
        cell.layer.mask = maskLayer;
        
    }
    cell.textLabel.textAlignment = NSTextAlignmentCenter;
    cell.textLabel.font = PFSCMedium(16);
    cell.textLabel.textColor = FCOLOR(@"#ffffff");
    cell.selectionStyle = UITableViewCellSelectionStyleNone;
    cell.contentView.backgroundColor=FCOLOR(@"#916BFE");
    
    if (self.color) {
        cell.textLabel.textColor = self.color;;
    }
    
    if (self.backgroundColor) {
        cell.contentView.backgroundColor = self.backgroundColor;;
        cell.backgroundColor = self.backgroundColor;;
    }
    

    return cell;
}

- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    
    UITableViewCell *cell = [self.tableView cellForRowAtIndexPath:indexPath];
    
    if (indexPath.section == 0) {
        if (self.selectedBlock) {
            self.selectedBlock(cell.textLabel.text);
        }
    } else {
        if (self.cancelBlock) {
            self.cancelBlock();
        }
    }
    [self dismiss];
}

- (CGFloat)tableView:(UITableView *)tableView heightForFooterInSection:(NSInteger)section {
    return SPACE;
}

- (UIView*)tableView:(UITableView *)tableView viewForFooterInSection:(NSInteger)section {
    UIView *footerView = [[UIView alloc]initWithFrame:CGRectMake(0, 0, tableView.bounds.size.width, SPACE)];
    footerView.backgroundColor = [UIColor clearColor];
    return footerView;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    [self show];
}

- (void)show {
    _tableView.frame = CGRectMake(SPACE, KSCREEN_H, KSCREEN_W - (SPACE * 2), _tableView.rowHeight * (_optionsArr.count + 1) + self.headView.bounds.size.height + (SPACE * 2) + (kStatusBarHeight>0? kStatusBarHeight - 20 : 0));
    [UIView animateWithDuration:0.2 animations:^{
        CGRect rect = self->_tableView.frame;
        rect.origin.y -= self->_tableView.bounds.size.height;
        self->_tableView.frame = rect;
    }];
}

- (void)dismiss {
    [UIView animateWithDuration:0.2 animations:^{
        CGRect rect = self->_tableView.frame;
        rect.origin.y += self->_tableView.bounds.size.height;
        self->_tableView.frame = rect;
    } completion:^(BOOL finished) {
        [self removeFromSuperview];
    }];
}

- (void)touchesEnded:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event {
    [self dismiss];
    
    if (self.cancelBlock) {
        self.cancelBlock();
    }
}

- (void)setColor:(UIColor *)color{
    _color = color;
    self.headLab.textColor=color;
    [self.tableView reloadData];
}
- (void)setTitleStr:(NSString *)titleStr
{
    if (!KIFISNULL(titleStr))
    {
        self.headLab.text=titleStr;
        self.headView.frame = FRAME(0, 0, KSCREEN_W-20, 37);
    }
}
- (void)setBackgroundColor:(UIColor *)backgroundColor
{

    _backgroundColor = backgroundColor;
    self.headView.backgroundColor = backgroundColor;

    [self.tableView reloadData];
}
@end
