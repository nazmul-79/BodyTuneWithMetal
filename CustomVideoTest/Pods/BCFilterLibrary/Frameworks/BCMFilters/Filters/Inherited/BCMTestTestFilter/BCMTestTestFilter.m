//
//  BCMTestTestFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 20/9/22.
//

#import "BCMTestTestFilter.h"

@implementation BCMTestTestFilter {
    MTIDotScreenFilter *dotScreenFilter;
}

- (NSString *)filterName
{
    return @"Test Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    return @[
        [[BCMNumberParameter alloc] initWithParameterName:@"scale"
                                                 minValue:1
                                                 maxValue:1.2
                                             defaultValue:1],
        [[BCMNumberParameter alloc] initWithParameterName:@"angle"
                                                 minValue:0
                                                 maxValue:1
                                             defaultValue:0]
    ];
}

- (void)setDefaults
{
    [super setDefaults];
    self.scale = 1;
    self.angle = 0;
    dotScreenFilter = [[MTIDotScreenFilter alloc] init];
}

- (MTIImage *)outputImage
{

    if (self.inputImage == nil) {
        return self.inputImage;
    }

    dotScreenFilter.inputImage = self.inputImage;
    dotScreenFilter.angle = self.angle;
    dotScreenFilter.scale = self.scale;
    return dotScreenFilter.outputImage;
}


@end
