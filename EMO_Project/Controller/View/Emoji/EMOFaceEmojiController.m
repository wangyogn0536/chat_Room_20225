//
//  EMOFaceEmojiController.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/26.
//

#import "EMOFaceEmojiController.h"
#import "EMORoomGiftsViewFlowLayout.h"
#import "EMOFaceEmojiCell.h"
#import "EMOFaceTitileCell.h"

@interface EMOFaceEmojiController ()<UICollectionViewDelegate,UICollectionViewDataSource>

@property (nonatomic, copy) void(^scrollCallback)(UIScrollView *scrollView);
@property (nonatomic,strong) UICollectionView * collectionView;

/** <#statements#>  */
@property (nonatomic, strong) UIButton   * deleteBtn;
/** <#statements#>  */
@property (nonatomic, strong) UIButton   * sendBtn;

@end

@implementation EMOFaceEmojiController

- (UIView *)listView {
    return self.view;
}

- (UICollectionView *)collectionView{
    if (!_collectionView) {
        
        UICollectionViewFlowLayout *layout = [[UICollectionViewFlowLayout alloc]init];
        layout.itemSize = SIZE(KSCREEN_W/8, 40);
        layout.minimumLineSpacing = 0; // 行间距
        layout.minimumInteritemSpacing = 12; //
        layout.scrollDirection = UICollectionViewScrollDirectionVertical;
        
        _collectionView = [[UICollectionView alloc]initWithFrame:FRAME(0, 0, KSCREEN_W, 0) collectionViewLayout:layout];
        _collectionView.delegate = self;
        _collectionView.dataSource = self;
        _collectionView.bounces = YES;
        _collectionView.showsHorizontalScrollIndicator = NO;
        _collectionView.backgroundColor = FCOLOR(@"#FAFAFA");
        [_collectionView registerNib:[UINib nibWithNibName:@"EMOFaceEmojiCell" bundle:nil] forCellWithReuseIdentifier:@"EMOFaceEmojiCell"];
        [_collectionView registerClass:[EMOFaceTitileCell class] forCellWithReuseIdentifier:@"EMOFaceTitileCell"];
        _collectionView.contentInset = UIEdgeInsetsMake(0, 0, kTabBottomHeight + 40, 0);
    }
    return _collectionView;
}

- (UIButton *)deleteBtn{
    if (!_deleteBtn) {
        _deleteBtn = [UIButton buttonWithImage:@"del_pressed"];
        [_deleteBtn addTarget:self action:@selector(deleteAction) forControlEvents:UIControlEventTouchUpInside];
        _deleteBtn.backgroundColor = UIColor.whiteColor;
        _deleteBtn.yy_radius = 4;
        [self.view addSubview:_deleteBtn];
    }
    return _deleteBtn;
}

- (UIButton *)sendBtn{
    if (!_sendBtn) {
        _sendBtn = [UIButton creatNormalButton:UIColor.whiteColor contentAlig:0 font:PFSCMedium(12) title:@"发送"];
        [_sendBtn addTarget:self action:@selector(sendActionClick) forControlEvents:UIControlEventTouchUpInside];
        _sendBtn.backgroundColor = FCOLOR(@"#8886FF");
        _sendBtn.yy_radius = 4;
        [self.view addSubview:_sendBtn];
    }
    return _sendBtn;
}

- (void)viewDidLoad {
    [super viewDidLoad];



    [self.view addSubview:self.collectionView];
    
    [self.collectionView mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.top.bottom.mas_equalTo(0);
    }];
    

    NSString *filename = [[NSBundle mainBundle]pathForResource:@"emoji111" ofType:@"plist"];
    NSMutableArray *datas = [NSMutableArray arrayWithContentsOfFile:filename];

    self.dataArr = [EMOFaceEmojiModel mj_objectArrayWithKeyValuesArray:datas];

    [self.sendBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.size.mas_equalTo(SIZE(46, 30));
        make.bottom.mas_equalTo(-kTabBottomHeight-15);
    }];
    
    [self.deleteBtn mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(self.sendBtn.mas_left).offset(-10);
        make.size.mas_equalTo(SIZE(46, 30));
        make.bottom.mas_equalTo(-kTabBottomHeight-15);
    }];
    
}


- (__kindof UICollectionViewCell *)collectionView:(UICollectionView *)collectionView cellForItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOFaceEmojiCell *cell = [collectionView dequeueReusableCellWithReuseIdentifier:@"EMOFaceEmojiCell" forIndexPath:indexPath];

    EMOFaceEmojiModel *model = self.dataArr[indexPath.row];
    
    cell.imgView.image = IMAGE(model.face_name);
    return cell;
}
- (NSInteger)collectionView:(UICollectionView *)collectionView numberOfItemsInSection:(NSInteger)section{
    return self.dataArr.count;
}



- (void)collectionView:(UICollectionView *)collectionView didSelectItemAtIndexPath:(NSIndexPath *)indexPath{

    EMOFaceEmojiModel *model = self.dataArr[indexPath.row];

    if (self.delegate && [self.delegate respondsToSelector:@selector(_controllerSelect:index:)]) {
        
        [self.delegate _controllerSelect:model.face_name index:1];
    }

    
}

- (void)deleteAction{
    if (self.delegate && [self.delegate respondsToSelector:@selector(_controllerSelect:index:)]) {
        [self.delegate _controllerSelect:self index:2];
    }
}

- (void)sendActionClick{
    if (self.delegate && [self.delegate respondsToSelector:@selector(_controllerSelect:index:)]) {
        [self.delegate _controllerSelect:self index:3];
    }
}


@end
