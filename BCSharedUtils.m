//
//  BCFilterLibUtils.m
//  BCFilterLibraryDemo
//
//  Created by BCL Device 8 on 21/3/23.
//  Copyright © 2023 BrainCraft. All rights reserved.
//

#import "BCSharedUtils.h"

@interface BCSharedUtils ()


@end

@implementation BCSharedUtils

+ (instancetype)sharedInstance
{
    static BCSharedUtils *sharedInstance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        sharedInstance = [[BCSharedUtils alloc] init];
        NSError *error;
        sharedInstance.mtiContext = [[MTIContext alloc] initWithDevice:MTLCreateSystemDefaultDevice()
                                                                 error:&error];
        
    });
    return sharedInstance;
}


- (BCMBaseFilter *)getFilterForName:(NSString *)filterPistName
{
    NSURL *fileURL = [BCFilterListHelper.sharedInstance getPathForName:filterPistName];
    NSDictionary *dict = [NSDictionary dictionaryWithContentsOfURL:fileURL];
    BCMBaseFilter *filter = [BCMBaseFilter
        filterWithEncodedValue:dict
                     withCoder:[[BCMDefaultCoder alloc] initWithBundle:BCFilterListHelper.sharedInstance.defaultBundle]];
    return filter;
}

- (UIColor *)colorWithHexString:(NSString *)hexString
{
    NSString *colorString = [[hexString stringByReplacingOccurrencesOfString:@"#" withString:@""] uppercaseString];

    NSLog(@"colorString :%@", colorString);
    CGFloat alpha, red, blue, green;

    // #RGB
    alpha = 1.0f;
    red = [self colorComponentFrom:colorString start:0 length:2];
    green = [self colorComponentFrom:colorString start:2 length:2];
    blue = [self colorComponentFrom:colorString start:4 length:2];

    return [UIColor colorWithRed:red green:green blue:blue alpha:alpha];
}

- (CGFloat)colorComponentFrom:(NSString *)string start:(NSUInteger)start length:(NSUInteger)length
{
    NSString *substring = [string substringWithRange:NSMakeRange(start, length)];
    NSString *fullHex = length == 2 ? substring : [NSString stringWithFormat:@"%@%@", substring, substring];
    unsigned hexComponent;
    [[NSScanner scannerWithString:fullHex] scanHexInt:&hexComponent];
    return hexComponent / 255.0;
}

- (BOOL)isBlendModeEnum:(BCMEnumParameter *)enumParam value:(NSString *)value
{
    bool isBlendMode = false;
    for (MTIBlendMode blendMode in [[enumParam allEnumList] allKeys]) {
        if ([blendMode isEqualToString:value]) {
            isBlendMode = true;
            break;
        }
    }
    return isBlendMode;
}

-(NSString *)getUniqueID{
    NSUUID *uuid = [NSUUID UUID];
    return [uuid UUIDString];
}

@end
