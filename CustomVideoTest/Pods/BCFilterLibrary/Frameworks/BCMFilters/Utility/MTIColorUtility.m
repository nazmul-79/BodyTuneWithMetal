//
//  MTIColorUtility.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/7/20.
//

#import "MTIColorUtility.h"

@implementation MTIColorUtility

+ (MTIColor)colorFromString:(NSString *)hexColor
{
    float red = 0;
    float green = 0;
    float blue = 0;
    float alpha = 0;
    // The following section intended for handling RGB value as color string.
    // RGB inputColor has two variant. If there is a "." in the inputColor,
    // all values are treated as normalized value, otherwise all values are normalized
    // by dividing by 255.0;
    if ([hexColor containsString:@","]) {
        NSArray<NSString *> *values = [hexColor componentsSeparatedByString:@","];
        bool isNormalized = [hexColor containsString:@"."];
        red = values.count > 0 ? [values[0] floatValue] : 0;
        green = values.count > 1 ? [values[1] floatValue] : 0;
        blue = values.count > 2 ? [values[2] floatValue] : 0;
        alpha = values.count > 3 ? [values[3] floatValue] : (isNormalized ? 1 : 255);
        if (!isNormalized) {
            red /= 255.0;
            green /= 255.0;
            blue /= 255.0;
            alpha /= 255.0;
        }
    } else {
        NSAssert(hexColor.length == 6 || hexColor.length == 8, @"Invalid color code");
        NSScanner *scanner = [NSScanner scannerWithString:hexColor];
        unsigned int colorInt;
        [scanner scanHexInt:&colorInt];
        if (hexColor.length == 6) {
            colorInt = (colorInt << 8) | 0xFF;
        }
        red = ((colorInt >> 24) & 0xFF) / 255.0f;
        green = ((colorInt >> 16) & 0xFF) / 255.0f;
        blue = ((colorInt >> 8) & 0xFF) / 255.0f;
        alpha = (colorInt & 0xFF) / 255.0f;
    }
    return MTIColorMake(red, green, blue, alpha);
}

+ (NSString *)hexStringFromColor:(MTIColor)color
{
    unsigned int red = round(color.red * 255);
    unsigned int green = round(color.green * 255);
    unsigned int blue = round(color.blue * 255);
    unsigned int alpha = round(color.alpha * 255);
    unsigned int colorInt = (red << 24) | (green << 16) | (blue << 8) | alpha;
    return [NSString stringWithFormat:@"%08X", colorInt];
}

@end
