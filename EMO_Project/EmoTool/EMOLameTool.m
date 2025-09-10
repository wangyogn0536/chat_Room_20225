//
//  EMOLameTool.m
//  EMO_Project
//
//  Created by zhangzhao on 2022/10/13.
//

#import "EMOLameTool.h"
#import "lame.h"


@implementation EMOLameTool

+ (BOOL)audioPCMtoMP3:(NSString *)cafFilePath mp3FilePath:(NSString *)mp3FilePath{
    if ([[NSFileManager defaultManager] fileExistsAtPath:mp3FilePath]) {
        if([[NSFileManager defaultManager] removeItemAtPath:mp3FilePath error:nil]){
            NSLog(@"删除原MP3文件");
        }
    }
    BOOL isSuccess = YES;
    @try {
        int read, write;
        
        FILE *pcm = fopen([cafFilePath cStringUsingEncoding:NSUTF8StringEncoding], "rb");  //source 被转换的音频文件位置
        fseek(pcm, 4*1024, SEEK_CUR);                                   //skip file header
        FILE *mp3 = fopen([mp3FilePath cStringUsingEncoding:NSUTF8StringEncoding], "wb+");  //output 输出生成的Mp3文件位置
        if (pcm != NULL && mp3 != NULL) {
            const int PCM_SIZE = 8192;
            const int MP3_SIZE = 8192;
            short int pcm_buffer[PCM_SIZE*2];
            unsigned char mp3_buffer[MP3_SIZE];
            
            lame_t lame = lame_init();
            lame_set_in_samplerate(lame, 8000.0);
            lame_set_VBR(lame, vbr_default);
            lame_set_num_channels(lame,2);//默认为2双通道
            lame_set_brate(lame,8);
            lame_set_mode(lame,3);
            lame_set_quality(lame,5); /* 2=high 5 = medium 7=low 音质*/
            lame_init_params(lame);
            
            do {
                read = (int)fread(pcm_buffer, 2*sizeof(short int), PCM_SIZE, pcm);
                if (read == 0){
                    write = lame_encode_flush(lame, mp3_buffer, MP3_SIZE);
                }else{
                    write = lame_encode_buffer_interleaved(lame, pcm_buffer, read, mp3_buffer, MP3_SIZE);
                }
                if (mp3 != NULL) {
                    fwrite(mp3_buffer, write, 1, mp3);
                }
            } while (read != 0);
            
            lame_close(lame);
            fclose(mp3);
            fclose(pcm);
        }else{
            if (pcm) {
                fclose(pcm);
            }
            if (mp3) {
                fclose(mp3);
            }
            isSuccess = NO;
        }
    }@catch (NSException *exception) {
        NSLog(@"%@",[exception description]);
        isSuccess = NO;
    }@finally {
        
    }
    return isSuccess;
}

@end
