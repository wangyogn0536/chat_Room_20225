//
//  EMORoomChatView.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/7/27.
//

#import "EMORoomChatView.h"
#import "EMORoomBaseChatCell.h"
#import "EMORoomChatTextCell.h"
#import "EMORoomChatWelcomeCell.h"
#import "EMORoomChatMakeWishCell.h"
#import "EMORoomChatCollectCell.h"
#import "EMORoomGifTableCell.h"
#import "EMORoomGiftChatCell.h"
#import "EMORoomChatOneCell.h"
//#import "EMOMoraPKTableCell.h"
#import "EMORoomQuanMinCell.h"


@interface EMORoomChatView ()<UITableViewDataSource,UITableViewDelegate,JXCategoryViewDelegate>

/** table view  */
@property (nonatomic, strong) UITableView   * tbView;
/* 标题导航 */
@property(nonatomic, strong) JXCategoryTitleView   * titleView;

/** 全部  */
@property (nonatomic, strong) NSMutableArray   * allChatArr;
/** 聊天  */
@property (nonatomic, strong) NSMutableArray   * chatArr;
/** 礼物  */
@property (nonatomic, strong) NSMutableArray   * giftArr;
/** 公告  */
@property (nonatomic, strong) NSMutableArray   * otherArr;

/** <#statements#>  */
@property (nonatomic, strong) NSMutableArray   * baseArr;

/** 消息类型  */
@property (nonatomic, assign) NSInteger    selectIndex;

/** <#statements#>  */
@property (nonatomic, assign) BOOL    currentIsBottom;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * moreBtn;
@property (nonatomic, strong) UIButton   * atBtn;

/** 被 at 用户的哪一行  */
@property (nonatomic, assign) NSInteger    atIndex;


@end

@implementation EMORoomChatView

- (JXCategoryTitleView *)titleView{
    if (!_titleView) {
        JXCategoryTitleView *titleView = [[JXCategoryTitleView alloc]initWithFrame:FRAME(10,0 , 180, 35)];
        titleView.delegate             = self;
        titleView.titleColor           = RGBS(0x8A94FF, 0.5);
        titleView.titleSelectedColor   = FCOLOR(@"#8A94FF");
        titleView.titleFont            = PFSCBold(13);
        titleView.titleSelectedFont    = PFSCBold(13);
        titleView.titles = @[@"全部",@"聊天",@"礼物",@"公告"];
        titleView.titleColorGradientEnabled   = YES;
        titleView.cellWidth = 45;
        titleView.cellSpacing = 0;
        [self addSubview:titleView];
        _titleView = titleView;
    }
    return _titleView;
}


- (instancetype)init
{
    self = [super init];
    if (self) {
        
        _allChatArr = @[].mutableCopy;
        _chatArr = @[].mutableCopy;
        _giftArr = @[].mutableCopy;
        _otherArr = @[].mutableCopy;

        [self.titleView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.mas_equalTo(10);
            make.width.mas_equalTo(180);
            make.top.mas_equalTo(0);
            make.height.mas_equalTo(35);
        }];
        
        _tbView = [[UITableView alloc]init];
        _tbView.delegate = self;
        _tbView.dataSource = self;
        _tbView.rowHeight = UITableViewAutomaticDimension;
        _tbView.estimatedRowHeight = 50;
        _tbView.backgroundColor = [UIColor clearColor];
        _tbView.separatorStyle = UITableViewCellSeparatorStyleNone;
        _tbView.showsVerticalScrollIndicator = NO;
        [self addSubview:_tbView];
        
        [_tbView mas_makeConstraints:^(MASConstraintMaker *make) {
            make.left.right.bottom.mas_equalTo(0);
            make.top.mas_equalTo(self.titleView.mas_bottom);
        }];
        
        [_tbView registerCellClass:@"EMORoomChatTextCell"];
        [_tbView registerCellNib:@"EMORoomChatWelcomeCell"];
        [_tbView registerCellNib:@"EMORoomChatMakeWishCell"];
        [_tbView registerCellNib:@"EMORoomChatCollectCell"];
        [_tbView registerCellClass:@"EMORoomGifTableCell"];
        [_tbView registerCellNib:@"EMORoomGiftChatCell"];
        [_tbView registerCellNib:@"EMORoomChatOneCell"];
//        [_tbView registerCellNib:@"EMOMoraPKTableCell"];
        [_tbView registerCellNib:@"EMORoomQuanMinCell"];
        
        _moreBtn = [UIButton buttonWithImage:@"EMO_room_img_58"];
        [_moreBtn addTarget:self action:@selector(moreAction) forControlEvents:UIControlEventTouchUpInside];
        _moreBtn.hidden = YES;
        [self addSubview:_moreBtn];
        
        
        _atBtn = [UIButton buttonWithImage:@"EMO_room_img_59"];
        [_atBtn addTarget:self action:@selector(atMoreAction) forControlEvents:UIControlEventTouchUpInside];
        _atBtn.hidden = YES;
        [self addSubview:_atBtn];
        
        [_moreBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-10);
            make.centerX.mas_equalTo(0);
        }];
        
        [_atBtn mas_makeConstraints:^(MASConstraintMaker *make) {
            make.bottom.mas_equalTo(-40);
            make.centerX.mas_equalTo(0);
        }];
        
        self.currentIsBottom = YES;
    }
    return self;
}

- (void)moreAction{
    _moreBtn.hidden = YES;
    _atBtn.hidden = YES;
    self.currentIsBottom = YES;
    [self scrollViewContentBottom:EMORoomChatModel.new];
}

- (void)atMoreAction{
    
    _atBtn.hidden = YES;

    NSInteger s = [self.tbView numberOfSections];  //有多少组
    if (s<1) return;  //无数据时不执行 要不会crash
 
    NSIndexPath *ip = [NSIndexPath indexPathForRow:self.atIndex-1 inSection:s-1];  //取最后一行数据
    [self.tbView scrollToRowAtIndexPath:ip atScrollPosition:UITableViewScrollPositionBottom animated:YES]; //滚动到最后一行
    
}

- (void)addNewMessage:(EMORoomChatModel *)model{
    
    if (model.imType == TEXT_MSG || model.imType == AT_TEXT_MSG || model.imType == CUSTOM_FACE_MSG || model.imType == CUSTOM_GAME_FACE_MSG) {
        
        [self.chatArr addObject:model];
        
    }else if (model.imType == GIFT || model.imType == ROOM_LOTTERY){
        
        [self.giftArr addObject:model];
        
    }else if (model.imType == NOTE){
        
        [self.otherArr addObject:model];
        
    }
    
    [self.allChatArr addObject:model];
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tbView reloadData];
        
        [self scrollViewContentBottom:model];
    });
    
}

- (void)collectMessageMove:(EMORoomChatModel *)model{
    
    NSInteger index = [self.allChatArr indexOfObject:model];

    if (self.allChatArr.count > 1) {
        [self.allChatArr exchangeObjectAtIndex:index withObjectAtIndex:self.allChatArr.count-1];
    }
    
    [self.tbView reloadData];
    
    [self scrollViewContentBottom:model];
    
}

- (void)refreshChatList{
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tbView reloadData];
    });
}

- (void)scrollViewContentBottom:(EMORoomChatModel *)model {
    if (self.currentIsBottom) {
        dispatch_async(dispatch_get_main_queue(), ^{
            
            NSInteger s = [self.tbView numberOfSections];  //有多少组
            if (s<1) return;  //无数据时不执行 要不会crash
            NSInteger r = [self.tbView numberOfRowsInSection:s-1]; //最后一组有多少行
            if (r<1) return;
            NSIndexPath *ip = [NSIndexPath indexPathForRow:r-1 inSection:s-1];  //取最后一行数据
            [self.tbView scrollToRowAtIndexPath:ip atScrollPosition:UITableViewScrollPositionBottom animated:YES]; //滚动到最后一行
        });
    }else {

        dispatch_async(dispatch_get_main_queue(), ^{
            self.moreBtn.hidden = NO;
        });

        
        if (model.imType == AT_TEXT_MSG) {
            NSDictionary *dict = [model.content mj_JSONObject];
            NSArray *names = dict[@"list"];
            
            if ([names containsObject:self.userInfo.nickname]) {
                dispatch_async(dispatch_get_main_queue(), ^{
                    self.atBtn.hidden = NO;
                    self.atIndex = self.baseArr.count;
                });
            }
        }
    }
}

- (void)scrollViewDidEndDecelerating:(UIScrollView *)scrollView
{
    CGFloat height = scrollView.height;
    CGFloat contentOffset = scrollView.contentOffset.y;
    CGFloat distance = scrollView.contentSize.height - contentOffset;
    if (distance <= height) {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.currentIsBottom = YES;
            self.moreBtn.hidden = YES;
            self.atBtn.hidden = YES;
        });
    }else {
        dispatch_async(dispatch_get_main_queue(), ^{
            self.currentIsBottom = NO;
        });
    }
}


- (void)closeScreenChat{
    
    [_allChatArr removeAllObjects];
    [_chatArr removeAllObjects];
    [_giftArr removeAllObjects];
    [_otherArr removeAllObjects];
    
    dispatch_async(dispatch_get_main_queue(), ^{
        [self.tbView reloadData];
        
        self.moreBtn.hidden = YES;
        self.atBtn.hidden = YES;
        self.currentIsBottom = YES;
    });
}

- (nonnull UITableViewCell *)tableView:(nonnull UITableView *)tableView cellForRowAtIndexPath:(nonnull NSIndexPath *)indexPath {
    
    EMORoomBaseChatCell *cell;
    EMORoomChatModel *model = self.baseArr[indexPath.row];
    
    if (model.imType == TEXT_MSG || model.imType == AT_TEXT_MSG) {
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatTextCell" forIndexPath:indexPath];
        
    }else if (model.imType == JOIN_CHAT ){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatWelcomeCell" forIndexPath:indexPath];
        
    }else if (model.imType == ROOM_LOTTERY){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatMakeWishCell" forIndexPath:indexPath];

    }else if (model.imType == COLLECT_ROOM){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatCollectCell" forIndexPath:indexPath];
        
    }else if (model.imType == CUSTOM_FACE_MSG || model.imType == CUSTOM_GAME_FACE_MSG){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomGifTableCell" forIndexPath:indexPath];
        
    }else if (model.imType == GIFT){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomGiftChatCell" forIndexPath:indexPath];
        
    }else if (model.imType == NOTE){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatOneCell" forIndexPath:indexPath];

    }
//    else if (model.imType == FULL_MSG_CQ){
//
//        cell = [tableView dequeueReusableCellWithIdentifier:@"EMOMoraPKTableCell" forIndexPath:indexPath];
//
//    }
    else if (model.imType == FULL_MSG_QMCQ){
        
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomQuanMinCell" forIndexPath:indexPath];
        
    }else{
        cell = [tableView dequeueReusableCellWithIdentifier:@"EMORoomChatTextCell" forIndexPath:indexPath];
    }
        
    [cell cellDataObj:model];
    
    return cell;
}

- (NSInteger)tableView:(nonnull UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.baseArr.count;
}

/**
 @param categoryView categoryView对象
 @param index 选中的index
 */
- (void)categoryView:(JXCategoryBaseView *)categoryView didSelectedItemAtIndex:(NSInteger)index{
    
    if (self.selectIndex == index) {
        return;
    }
    
    self.selectIndex = index;
    
    [self.tbView reloadData];
    
    _moreBtn.hidden = YES;
    _atBtn.hidden = YES;
    _currentIsBottom = YES;
    
    self.atIndex = self.baseArr.count;
    if (self.atIndex == 0) {
        return;
    }
    _atBtn.hidden = YES;

    NSInteger s = [self.tbView numberOfSections];  //有多少组
    if (s<1) return;  //无数据时不执行 要不会crash
 
    NSIndexPath *ip = [NSIndexPath indexPathForRow:self.atIndex-1 inSection:s-1];  //取最后一行数据
    [self.tbView scrollToRowAtIndexPath:ip atScrollPosition:UITableViewScrollPositionBottom animated:NO]; //滚动到最后一行
    
}

- (NSMutableArray *)baseArr{
    
    if (self.selectIndex == 0) {
        
        return self.allChatArr;
        
    }else if (self.selectIndex == 1){
        
        return self.chatArr;
        
    }else if (self.selectIndex == 2){
        
        return self.giftArr;
        
    }else{
        
        return self.otherArr;
        
    }
    
}


@end
