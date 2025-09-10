//
//  EMONetWork.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/8/16.
//

#import "EMONetWork.h"
#import "EMORSAEncryptor.h"

@implementation EMONetWork

+(void)changeParmes:(NSMutableDictionary *)dict
{
    [dict setValue:USER.info.token?USER.info.token:@"" forKey:@"Authorization"];
    NSDate *datenow = [NSDate date];
    NSString *timer = [NSString stringWithFormat:@"%ld", (long)[datenow timeIntervalSince1970]];
    //时间戳
    [dict setValue:timer forKey:@"request_timestamp"];
    ///随机数
    [dict setValue:[EMORSAEncryptor get32RandomDigit] forKey:@"request_nocestr"];

}
+ (void)emo_get:(NSString *)path param:(NSDictionary*)param succ:(EMONetworkSucc)succ
{
    NSMutableDictionary *dict= [[NSMutableDictionary alloc]initWithDictionary:param];

    [self changeParmes:dict];
    
    
    NSMutableDictionary *parmasDict;
    NSString * randomStr =[EMORSAEncryptor get32RandomDigit];
    NSString * requestPath;
        if (EMO_TEST_ENVIRONMENT) {
    
            path = FORMAT(@"/api%@",path);
            requestPath = [NSString stringWithFormat:@"%@%@",HTTP,path];
    
            parmasDict = [[NSMutableDictionary alloc]initWithDictionary:[self.class beginEncrypt:dict withRandKey:randomStr isGet:YES]];
            
//            requestPath = [NSString stringWithFormat:@"%@%@?yapi=jiyang",HTTP,path];
//            parmasDict =[NSMutableDictionary dictionaryWithDictionary:dict];

        }else
        {
            path = FORMAT(@"/api%@",path);

            requestPath = [NSString stringWithFormat:@"%@%@?auth_key=%@",HTTP,path,[self auth_keyString:path]];
            
            parmasDict = [[NSMutableDictionary alloc]initWithDictionary:[self.class beginEncrypt:dict withRandKey:randomStr isGet:YES]];
        }
    

    NSLog(@"request url------- %@\n\n param-------- %@",requestPath,dict);

    AFHTTPSessionManager * manager = [self.class getSessionManager];
    [manager GET:requestPath parameters:parmasDict headers:[self securityWithParam:dict withAESKey:randomStr] progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        
        NSString * jsonString =[[NSString alloc]initWithData:responseObject encoding:NSUTF8StringEncoding];
        EMOResponse * response = [EMOResponse mj_objectWithKeyValues:jsonString];

        if (response.code == 200) {
            
            if ([task.response isKindOfClass:[NSHTTPURLResponse class]])
            {
                NSHTTPURLResponse *urlResponse = (NSHTTPURLResponse *)task.response;
                
                NSDictionary*dict =[urlResponse allHeaderFields];
                
                
                NSString * aesKey = FORMAT(@"%@",dict[@"Encoded-Aes-Key"]);
                
                if (KStringIsNull(aesKey))
                {
                    HUD(@"非法操作");
                    return;
                }
                NSString * deAesKey =[EMORSAEncryptor decryptString:aesKey privateKey:LOCAL_RSA_PUBLICKEY];
                NSString * responStr =[EMORSAEncryptor aci_decryptWithAES:response.data withKey:deAesKey];
                if (KStringIsNull(responStr))
                {
                    HUD(@"非法操作");
                    return;
                }
            
                EMOResponse * responseData = [EMOResponse mj_objectWithKeyValues:responStr];

                if (responseData.code==200)
                {
                    NSLog(@"\n\n url------- %@\n\n param-------- %@\n\n result--------- %@\n",requestPath,parmasDict,responStr);

                    succ(responseData);

                }else
                {
                    HUD(@"信息异常");
                    succ(EMOResponse.new);
                }
            
            }

            return;
        }else
        {
            succ(response);
        }

        if (response.code != 401) {
            HUD(response.msg);
        }
        if (response.code == 401 ) {
            // 走退出登录逻辑
            [AppDelegate loginOutAction];
        }
        if (response.code == 555 ) {
            // 走退出登录逻辑
            if (!KStringIsNull(EMOLiveManager.shared.roomIdStr))
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
                [EMOLiveManager.shared loginOutLiveManager];
            }
            [AppDelegate loginOutAction];
        }


    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        NSData  *data = error.userInfo[@"com.alamofire.serialization.response.error.data"];
        NSString  *errorStr =  [[NSString alloc ] initWithData:data encoding:NSUTF8StringEncoding];

        NSLog(@"error  %@ == %@====errorStr%@",requestPath,error.description,errorStr);
        NSURLResponse *response =  [task response];
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse*)response;
        NSInteger code = [httpResponse statusCode];
        
        if (code == 500) {
            
            HUD(@"服务器内部异常");
            
        }else if (code == 403){
            
            HUD(@"访问被拒绝，请重试");
            
        } else{
            
//            HUD(@"网络异常");

        }
 
        succ(EMOResponse.new);

    }];

}

+ (void)emo_post:(NSString*)path param:(NSDictionary*)param succ:(EMONetworkSucc)succ{
    
    NSMutableDictionary *dict= [[NSMutableDictionary alloc]initWithDictionary:param];
    [self changeParmes:dict];

    NSMutableDictionary *parmasDict;
    NSString * randomStr =[EMORSAEncryptor get32RandomDigit];
    NSString * requestPath;
        if (EMO_TEST_ENVIRONMENT) {
    
            path = FORMAT(@"/api%@",path);
            requestPath = [NSString stringWithFormat:@"%@%@",HTTP,path];
    
            parmasDict = [[NSMutableDictionary alloc]initWithDictionary:[self.class beginEncrypt:dict withRandKey:randomStr isGet:NO]];
        }else
        {
            path = FORMAT(@"/api%@",path);

            requestPath = [NSString stringWithFormat:@"%@%@?auth_key=%@",HTTP,path,[self auth_keyString:path]];
            
            parmasDict = [[NSMutableDictionary alloc]initWithDictionary:[self.class beginEncrypt:dict withRandKey:randomStr isGet:NO]];
            

        }
    

    
    AFHTTPSessionManager * manager = [self.class getSessionManager];

    [manager POST:requestPath parameters:parmasDict headers:[self securityWithParam:dict withAESKey:randomStr] progress:nil success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        
        NSString * jsonString =[[NSString alloc]initWithData:responseObject encoding:NSUTF8StringEncoding];

        EMOResponse * response = [EMOResponse mj_objectWithKeyValues:jsonString];
        NSLog(@"--------------------------------------------\n request url------- %@\n\n param-------- %@  jsonString------%@ ",requestPath,dict,jsonString);

        if (response.code == 200) {
            
            if ([task.response isKindOfClass:[NSHTTPURLResponse class]])
            {
                NSHTTPURLResponse *urlResponse = (NSHTTPURLResponse *)task.response;
                
                NSDictionary*dict =[urlResponse allHeaderFields];
                
                
                NSString * aesKey = FORMAT(@"%@",dict[@"Encoded-Aes-Key"]);
                
                if (KStringIsNull(aesKey))
                {
                    HUD(@"非法操作");
                    return;
                }
                NSString * deAesKey =[EMORSAEncryptor decryptString:aesKey privateKey:LOCAL_RSA_PUBLICKEY];
                NSString * responStr =[EMORSAEncryptor aci_decryptWithAES:response.data withKey:deAesKey];
                if (KStringIsNull(responStr))
                {
                    HUD(@"非法操作");
                    return;
                }
            
                EMOResponse * responseData = [EMOResponse mj_objectWithKeyValues:responStr];

                if (responseData.code==200)
                {
                    NSLog(@"\n\n url------- %@\n\n param-------- %@\n\n result--------- %@\n",requestPath,parmasDict,responStr);

                    succ(responseData);

                }else
                {
                    HUD(@"信息异常");
                    succ(EMOResponse.new);
                }
            
            }

            return;
        }else
        {
            succ(response);
        }

        if (response.code != 401&&response.code!=1002) {
            HUD(response.msg);
        }

        if (response.code == 401 ) {
            // 走退出登录逻辑
            [AppDelegate loginOutAction];
        }
        if (response.code == 555 ) {
            // 走退出登录逻辑
            if (!KStringIsNull(EMOLiveManager.shared.roomIdStr))
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
                [EMOLiveManager.shared loginOutLiveManager];
            }
            [AppDelegate loginOutAction];
        }


    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {

        NSData  *data = error.userInfo[@"com.alamofire.serialization.response.error.data"];
        NSString  *errorStr =  [[NSString alloc ] initWithData:data encoding:NSUTF8StringEncoding];

        NSLog(@"error  %@ == %@====errorStr%@",requestPath,error.description,errorStr);

        NSURLResponse *response =  [task response];
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse*)response;
        NSInteger code = [httpResponse statusCode];
        
        if (code == 500) {
            
            HUD(@"服务器内部异常");
            
        }else if (code == 403){
            
            HUD(@"访问被拒绝，请重试");
            
        } else{
            
//            HUD(@"网络异常");

        }
 
        succ(EMOResponse.new);


    }];

}


+ (void)EMO_updateImage:(NSMutableArray *)images api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ{

    
    NSMutableDictionary *dict = [[NSMutableDictionary alloc]initWithDictionary:param];
    [self changeParmes:dict];

    NSString * requestPath;
    
    path = FORMAT(@"/api%@",path);


    requestPath = [NSString stringWithFormat:@"%@%@?auth_key=%@",HTTP,path,[self auth_keyString:path]];

//    if (EMO_TEST_ENVIRONMENT) {
//        path = FORMAT(@"/api%@",path);
//
//        requestPath = [NSString stringWithFormat:@"%@%@?yapi=jiyang",HTTP,path];
//    }
    NSLog(@"-------------%@---\n----------------- %@",requestPath,dict);

    AFHTTPSessionManager * manager = [self.class getSessionManager];
    
    [manager POST:requestPath parameters:dict headers:[self securityWithParam:dict withAESKey:@""] constructingBodyWithBlock:^(id<AFMultipartFormData>  _Nonnull formData) {
                    
        for (UIImage *image in images) {
            NSData *dataimg = [image compressImageSizeToByte:400];
            NSDateFormatter *fomtter = [[NSDateFormatter alloc]init];
            fomtter.dateFormat = @"yyyyMMddHHmmss";
            NSString *str = [fomtter stringFromDate:[NSDate date ]];
            NSInteger x = arc4random() % 100000;
            NSString *picname = [NSString stringWithFormat:@"%@_%zd.png",str,x];
            //以文件流的格式
            if (dataimg!=nil) {
                [formData appendPartWithFileData:dataimg name:@"file" fileName:picname mimeType:@"image"];
            }
        }
        
    } progress:^(NSProgress * _Nonnull uploadProgress) {
        
    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        
        NSString * jsonString =[[NSString alloc]initWithData:responseObject encoding:NSUTF8StringEncoding];

        EMOResponse * response = [EMOResponse mj_objectWithKeyValues:jsonString];

        if (response.code == 200) {
            
            if ([task.response isKindOfClass:[NSHTTPURLResponse class]])
            {
                NSHTTPURLResponse *urlResponse = (NSHTTPURLResponse *)task.response;
                
                NSDictionary*dict =[urlResponse allHeaderFields];
                
                
                NSString * aesKey = FORMAT(@"%@",dict[@"Encoded-Aes-Key"]);
                
                if (KStringIsNull(aesKey))
                {
                    HUD(@"非法操作");
                    return;
                }
                NSString * deAesKey =[EMORSAEncryptor decryptString:aesKey privateKey:LOCAL_RSA_PUBLICKEY];
                NSString * responStr =[EMORSAEncryptor aci_decryptWithAES:response.data withKey:deAesKey];
                if (KStringIsNull(responStr))
                {
                    HUD(@"非法操作");
                    return;
                }
            
                EMOResponse * responseData = [EMOResponse mj_objectWithKeyValues:responStr];

                if (responseData.code==200)
                {
                    NSLog(@"\n\n url------- %@\n\n result--------- %@\n",requestPath,responStr);

                    succ(responseData);

                }else
                {
                    HUD(@"信息异常");
                    succ(EMOResponse.new);
                }
            
            }

            return;
        }else
        {
            succ(response);
        }


        if (response.code != 401) {
            HUD(response.msg);
        }

        if (response.code == 401 ) {
            // 走退出登录逻辑
            [AppDelegate loginOutAction];
        }
        
        if (response.code == 555 ) {
            // 走退出登录逻辑
            if (!KStringIsNull(EMOLiveManager.shared.roomIdStr))
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
                [EMOLiveManager.shared loginOutLiveManager];
            }
            [AppDelegate loginOutAction];
        }


        
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        
        NSData  *data = error.userInfo[@"com.alamofire.serialization.response.error.data"];
        NSString  *errorStr =  [[NSString alloc ] initWithData:data encoding:NSUTF8StringEncoding];

        NSLog(@"error  %@ == %@====errorStr%@",requestPath,error.description,errorStr);

        NSURLResponse *response =  [task response];
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse*)response;
        NSInteger code = [httpResponse statusCode];
        
        if (code == 500) {
            
            HUD(@"服务器内部异常");
            
        }else if (code == 403){
            
            HUD(@"访问被拒绝，请重试");
            
        } else{
            
//            HUD(@"网络异常");

        }
        
        succ(EMOResponse.new);
    }];
    
}

+ (void)EMO_updateAudio:(NSData *)audioData api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ{
    
    NSMutableDictionary *dict = [[NSMutableDictionary alloc]initWithDictionary:param];
    [self changeParmes:dict];

    NSString * requestPath;
    path = FORMAT(@"/api%@",path);
    requestPath = [NSString stringWithFormat:@"%@%@?auth_key=%@",HTTP,path,[self auth_keyString:path]];

//    if (EMO_TEST_ENVIRONMENT) {
//        path = FORMAT(@"/api%@",path);
//        requestPath = [NSString stringWithFormat:@"%@%@?yapi=jiyang",HTTP,path];
//    }
    NSLog(@"-------------%@---\n----------------- %@",requestPath,dict);

    AFHTTPSessionManager * manager = [self.class getSessionManager];
    
    [manager POST:requestPath parameters:dict headers:[self securityWithParam:dict withAESKey:@""] constructingBodyWithBlock:^(id<AFMultipartFormData>  _Nonnull formData) {
                    
 
        NSDateFormatter *fomtter = [[NSDateFormatter alloc]init];
        fomtter.dateFormat = @"yyyyMMddHHmmss";
        NSString *str = [fomtter stringFromDate:[NSDate date ]];
        NSInteger x = arc4random() % 100000;
        NSString *picname = [NSString stringWithFormat:@"%@_%zd.MP3",str,x];
        //以文件流的格式
        if (audioData!=nil) {
            
            [formData appendPartWithFileData:audioData name:@"file" fileName:picname mimeType:@"audio/mpeg"];
        }
        
    } progress:^(NSProgress * _Nonnull uploadProgress) {
        
    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {
        NSString * jsonString =[[NSString alloc]initWithData:responseObject encoding:NSUTF8StringEncoding];

        EMOResponse * response = [EMOResponse mj_objectWithKeyValues:jsonString];

        if (response.code == 200) {
            
            if ([task.response isKindOfClass:[NSHTTPURLResponse class]])
            {
                NSHTTPURLResponse *urlResponse = (NSHTTPURLResponse *)task.response;
                
                NSDictionary*dict =[urlResponse allHeaderFields];
                
                
                NSString * aesKey = FORMAT(@"%@",dict[@"Encoded-Aes-Key"]);
                
                if (KStringIsNull(aesKey))
                {
                    HUD(@"非法操作");
                    return;
                }
                NSString * deAesKey =[EMORSAEncryptor decryptString:aesKey privateKey:LOCAL_RSA_PUBLICKEY];
                NSString * responStr =[EMORSAEncryptor aci_decryptWithAES:response.data withKey:deAesKey];
                if (KStringIsNull(responStr))
                {
                    HUD(@"非法操作");
                    return;
                }
            
                EMOResponse * responseData = [EMOResponse mj_objectWithKeyValues:responStr];

                if (responseData.code==200)
                {
                    NSLog(@"\n\n url------- %@\n\n result--------- %@\n",requestPath,responStr);

                    succ(responseData);

                }else
                {
                    HUD(@"信息异常");
                    succ(EMOResponse.new);
                }
            }

            return;
        }else
        {
            succ(response);
        }

        if (response.code != 401) {
            HUD(response.msg);
        }

        if (response.code == 401 ) {
            // 走退出登录逻辑
            [AppDelegate loginOutAction];
        }
        if (response.code == 555 ) {
            // 走退出登录逻辑
            if (!KStringIsNull(EMOLiveManager.shared.roomIdStr))
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
                [EMOLiveManager.shared loginOutLiveManager];
            }
            [AppDelegate loginOutAction];
        }

        
    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        
        NSLog(@"error  %@ == %@",requestPath,error.description);

        NSURLResponse *response =  [task response];
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse*)response;
        NSInteger code = [httpResponse statusCode];
        
        if (code == 500) {
            
            HUD(@"服务器内部异常");
            
        }else if (code == 403){
            
            HUD(@"访问被拒绝，请重试");
            
        } else{
            
//            HUD(@"网络异常");

        }
        
        succ(EMOResponse.new);
    }];
    
}

+ (void)EMO_updateVideo:(NSData *)audioData api:(NSString *)path param:(NSDictionary *)param succ:(EMONetworkSucc)succ{

    
    NSMutableDictionary *dict = [[NSMutableDictionary alloc]initWithDictionary:param];
    [self changeParmes:dict];

    path = FORMAT(@"/api%@",path);

//    if (EMO_TEST_ENVIRONMENT) {
//        path = FORMAT(@"/api%@",path);
//    }

    NSString * requestPath = [NSString stringWithFormat:@"%@%@?auth_key=%@",HTTP,path,[self auth_keyString:path]];
    NSLog(@"--------------------------------- %@",requestPath);
    
    AFHTTPSessionManager * manager = [self.class getSessionManager];
    
    [manager POST:requestPath parameters:dict headers:[self securityWithParam:dict withAESKey:@""] constructingBodyWithBlock:^(id<AFMultipartFormData>  _Nonnull formData) {
 
        NSDateFormatter *fomtter = [[NSDateFormatter alloc]init];
        fomtter.dateFormat = @"yyyyMMddHHmmss";
        NSString *str = [fomtter stringFromDate:[NSDate date ]];
        NSInteger x = arc4random() % 100000;
        NSString *picname = [NSString stringWithFormat:@"%@_%zd.wav",str,x];
        //以文件流的格式
        if (audioData!=nil) {
            [formData appendPartWithFileData:audioData name:@"file" fileName:picname mimeType:@"video"];
        }
        
    } progress:^(NSProgress * _Nonnull uploadProgress) {
        
    } success:^(NSURLSessionDataTask * _Nonnull task, id  _Nullable responseObject) {

        NSString * jsonString =[[NSString alloc]initWithData:responseObject encoding:NSUTF8StringEncoding];
        NSLog(@"\n\n url------- %@\n\n param-------- %@\n\n result--------- %@\n",requestPath,param,jsonString);

        EMOResponse * response = [EMOResponse mj_objectWithKeyValues:jsonString];

        if (response.code == 200) {
            
            if ([task.response isKindOfClass:[NSHTTPURLResponse class]])
            {
                NSHTTPURLResponse *urlResponse = (NSHTTPURLResponse *)task.response;
                
                NSDictionary*dict =[urlResponse allHeaderFields];
                
                
                NSString * aesKey = FORMAT(@"%@",dict[@"Encoded-Aes-Key"]);
                
                if (KStringIsNull(aesKey))
                {
                    HUD(@"非法操作");
                    return;
                }
                NSString * deAesKey =[EMORSAEncryptor decryptString:aesKey privateKey:LOCAL_RSA_PUBLICKEY];
                NSString * responStr =[EMORSAEncryptor aci_decryptWithAES:response.data withKey:deAesKey];
                if (KStringIsNull(responStr))
                {
                    HUD(@"非法操作");
                    return;
                }
            
                EMOResponse * responseData = [EMOResponse mj_objectWithKeyValues:responStr];

                if (responseData.code==200)
                {
                    succ(responseData);

                }else
                {
                    HUD(@"信息异常");
                    succ(EMOResponse.new);
                }
            }

            return;
        }else
        {
            succ(response);
        }

        if (response.code != 401) {
            HUD(response.msg);
        }

        if (response.code == 401 ) {
            // 走退出登录逻辑
            [AppDelegate loginOutAction];
        }
        if (response.code == 555 ) {
            // 走退出登录逻辑
            if (!KStringIsNull(EMOLiveManager.shared.roomIdStr))
            {
                EMO_NOTIFICATION_OBJ(EMOLiveViewController.class, EMOActionEventRoomExit, @{});
                [EMOLiveManager.shared loginOutLiveManager];
            }
            [AppDelegate loginOutAction];
        }

    } failure:^(NSURLSessionDataTask * _Nullable task, NSError * _Nonnull error) {
        
        NSLog(@"error  %@ == %@",requestPath,error.description);

        NSURLResponse *response =  [task response];
        NSHTTPURLResponse *httpResponse = (NSHTTPURLResponse*)response;
        NSInteger code = [httpResponse statusCode];
        
        if (code == 500) {
            
            HUD(@"服务器内部异常");
            
        }else if (code == 403){
            
            HUD(@"访问被拒绝，请重试");
            
        } else{
            
            HUD(@"请求超时，请稍后重试");

        }
        
        succ(EMOResponse.new);
    }];
    
}

+ (NSString *)auth_keyString:(NSString *)path{
    NSString *key = @"";
    
    NSInteger serverTime = [[NSString getCurrentTimeStamp] integerValue];

    NSString *times = IntToString(serverTime);
    NSString *auth_key = @"bX5gAQY7SPkvJcQ5W73nFqzG14DNBR";
    NSString *rand = [[self uuidString] stringByReplacingOccurrencesOfString:@"-" withString:@""];
    NSString *uid = @"0";
    key = FORMAT(@"%@-%@-%@-%@-%@",path,times,rand,uid,auth_key);
    
    NSString *md5Str = [key md5String];
        
    return FORMAT(@"%@-%@-%@-%@",times,rand,uid,md5Str) ;
}

+ (NSString *)uuidString
 {
     CFUUIDRef uuid_ref = CFUUIDCreate(NULL);
     CFStringRef uuid_string_ref= CFUUIDCreateString(NULL, uuid_ref);
     NSString *uuid = [NSString stringWithString:(__bridge NSString *)uuid_string_ref];
     CFRelease(uuid_ref);
     CFRelease(uuid_string_ref);
     return [uuid lowercaseString];
 }


+ (AFHTTPSessionManager *)getSessionManager{
    AFHTTPSessionManager *manager = [AFHTTPSessionManager manager];
    manager.requestSerializer = [AFHTTPRequestSerializer serializer];
    manager.responseSerializer = [AFHTTPResponseSerializer serializer];
    [manager.requestSerializer setTimeoutInterval:30.0];
    manager.responseSerializer.acceptableContentTypes = [NSSet setWithObjects:@"application/json", @"text/json", @"text/javascript",@"text/html",@"application/x-www-form-urlencoded",@"multipart/form-data", nil];
    return manager;
}

+ (NSDictionary *)beginEncrypt:(NSDictionary *)param withRandKey:(NSString *)randomStr isGet:(BOOL)get
{
    NSDictionary * dictionary;
    NSString * encryptString= [EMORSAEncryptor aci_encryptWithAES:[self sortWithParam:param] withKey:randomStr];
        
    NSString * encryDataStr=[self encodeToPercentEscapeString:encryptString];
//    if (get)
//    {
//        encryDataStr=[self encodeToPercentEscapeString:encryptString];
//    }else
//    {
//        encryDataStr=encryptString;
//    }

    dictionary = @{@"EncryData":!KStringIsNull(encryDataStr)? encryDataStr : @""};
    
    return dictionary;
}

#pragma mark 设置header
//设置header
+ (NSDictionary *)securityWithParam:(NSDictionary*)param withAESKey:(NSString *)aesKeyStr
{
    NSDate *datenow = [NSDate date];
    NSString *timer = [NSString stringWithFormat:@"%ld", (long)[datenow timeIntervalSince1970]];
    char data[6];

    for (NSInteger x = 0; x < 6; data[x++] = (char)('A' + (arc4random_uniform(26))));

    NSString *randomStr = [[NSString alloc] initWithBytes:data length:6 encoding:NSUTF8StringEncoding];
    NSString *randStr = [NSString stringWithFormat:@"%@",randomStr];

    NSString *app_Version = [ [[NSBundle mainBundle] infoDictionary] objectForKey:@"CFBundleShortVersionString"];
    NSString *appVersion = [app_Version stringByReplacingOccurrencesOfString:@"." withString:@""];
    NSString *version_code = [NSString stringWithFormat:@"v%@",appVersion];
    NSString *device_id = [[[UIDevice currentDevice] identifierForVendor] UUIDString];
    NSString *phoneVersion = [[UIDevice currentDevice] systemVersion];

//    NSString *sign = [self securityWithSign:timer];
    
    #pragma mark 临时修改测试系统消息
//    NSMutableDictionary * result = [NSMutableDictionary dictionaryWithObjectsAndKeys:phoneVersion,@"device",timer,@"timestamp",randStr,@"nonceStr",version_code,@"version",device_id,@"device-id",@"ios",@"os",@"AppStore",@"channel",sign,@"sign",@"JingYuApp",@"User-Agent", nil];
        
    NSMutableDictionary * result = [NSMutableDictionary dictionaryWithObjectsAndKeys:version_code,@"version",device_id,@"device-id",@"ios",@"os",@"AppStore",@"channel", nil];

    if (!KStringIsNull(USER.info.token))
    {
        [result setValue:USER.info.token forKey:@"Authorization"];
    }
    if (!KStringIsNull(aesKeyStr)) {
        ///rsa随机aeskey
        
        NSString * aesKey =[EMORSAEncryptor encryptString:aesKeyStr publicKey:SERVICE_RSA_PUBLICKEY];
        
        [result setValue:[self encodeToPercentEscapeString:aesKey] forKey:@"Encoded-Aes-Key"];

    }
    
    return result;
}

+ (NSString *)securityWithSign:(NSString *)timestamp{
    
    NSString *signStr = FORMAT(@"channel_id=DQ50G5&page=1&page_size=10&t=%@",timestamp);
    NSString *MD5_Str = [signStr md5String];
    
    NSString *str1 = [MD5_Str substringFromIndex:1];//截取掉下标1之后的字符串
    NSString *str2 = [str1 substringToIndex:18];//截取掉下标5之前的字符串

    NSString *SIGN_KEY = FORMAT(@"%@jofCh4o7NZYFLejy",str2);
    
    NSString *MD5_SIGN = [SIGN_KEY md5String];

    NSString *str3 = [MD5_SIGN substringFromIndex:7];//截取掉下标7之后的字符串
    NSString *str4 = [str1 substringToIndex:10];//截取掉下标5之前的字符串
    
    return str4;
}

+ (NSString *)encodeToPercentEscapeString:(NSString *)input
{
    NSString *outputStr = (NSString *)
    CFBridgingRelease(CFURLCreateStringByAddingPercentEscapes(kCFAllocatorDefault,
                                                              (CFStringRef)input,
                                                              NULL,
                                                              (CFStringRef)@":/?#[]@!$ &'()*+,;=<>%{}|^~` ",
                                                              kCFStringEncodingUTF8));
    return outputStr;
}

+ (NSString *)sortWithParam:(NSDictionary *)param{
    NSArray *keyAry = [param allKeys];
    if (keyAry.count > 0) {
        NSArray *sortAry = [keyAry sortedArrayUsingComparator:^NSComparisonResult(id  _Nonnull obj1, id  _Nonnull obj2) {
            return [obj1 compare:obj2 options:NSNumericSearch];
        }];
        NSMutableArray *valueArray = [@[] mutableCopy];
        for (NSString *key in sortAry) {
            [valueArray addObject:param[key]];
        }
        NSMutableArray *valueary = [[NSMutableArray alloc]init];
        for (int i = 0; i < valueArray.count; i++) {
            NSString *vaule = [NSString stringWithFormat:@"%@", valueArray[i]];
            [valueary  addObject:vaule];
        }
           
        NSMutableArray *signArray = [NSMutableArray array];
        for (int i = 0; i < sortAry.count; i++) {
            NSString *keyValueStr = [NSString stringWithFormat:@"%@=%@",sortAry[i],valueary[i]];
            [signArray addObject:keyValueStr];
        }
        NSString *sign = [signArray componentsJoinedByString:@"&"];
        return sign;
    }
    return @"";
}




//TODO: 字典数据转字符串 方便查看数据信息 不会占用空间
+(NSString *) convertToJsonData:(NSDictionary *)dict
{
    
    if (dict == nil) {
        return @"";
    }
    
    @autoreleasepool {
        NSError *error;
        NSData *jsonData = nil;
        if (@available(iOS 11.0, *))
        {
            jsonData = [NSJSONSerialization dataWithJSONObject:dict options:NSJSONWritingSortedKeys error:&error];
        }else{
            jsonData = [NSJSONSerialization dataWithJSONObject:dict options:nil error:&error];
        }
        
        NSString *jsonString;
        if (!jsonData) {
            NSLog(@"%@",error);
        }else{
            jsonString = [[NSString alloc]initWithData:jsonData encoding:NSUTF8StringEncoding];
        }

        return jsonString;
    }
}



@end
