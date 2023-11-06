//
//  BCMLineGenerator.m
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/26/21.
//

#import "BCMLineGenerator.h"

@interface BCMLineGenerator ()

@property (nonatomic, strong) NSArray<NSNumber *> *magArray;

@end

@implementation BCMLineGenerator

- (NSString *)filterName
{
    return @"Line Generator";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray<BCMParameterModel *> *parameters = [[super inputParameters] mutableCopy];


    BCMArrayParameter *value = [[BCMArrayParameter alloc] initWithParameterName:@"value" itemType:[[BCMNumberParameter alloc] initWithParameterName:@"item" minValue:0 maxValue:1 defaultValue:0]];
    value.minimumNumberOfItem = 2;
    value.maximumNumberOfItem = 2;

    BCMNumberParameter *key = [[BCMNumberParameter alloc] initWithParameterName:@"key" minValue:0 maxValue:1 defaultValue:0];

    BCMDictionaryParameter *inputBand = [[BCMDictionaryParameter alloc] initWithParameterName:@"inputBandPosition"];
    inputBand.keyType = key;
    inputBand.valueType = value;

    [parameters addObject:inputBand];
    [parameters addObject:[[BCMBooleanParameter alloc] initWithParameterName:@"isHorizontal"]];
    return parameters;
}

- (void)setDefaults
{
    [super setDefaults];
    self.isHorizontal = false;
}

- (void)setInputBandPosition:(NSDictionary<NSNumber *, NSArray<NSNumber *> *> *)inputBandPosition
{
    _inputBandPosition = inputBandPosition;
    _magArray = [[inputBandPosition allKeys] sortedArrayUsingDescriptors:@[ [[NSSortDescriptor alloc] initWithKey:@"self" ascending:YES] ]];
}

- (MTIImage *)outputImage
{
    if (!self.inputBandPosition || !self.inputImage) {
        return nil;
    }
    int prevPosition = -1;
    for (int i = 0; i < [self.magArray count]; i++) {
        if (self.magArray[i].floatValue > self.inputTime) {
            break;
        }
        prevPosition = i;
    }
    int nextPosition = prevPosition + 1;
    int arraySize = (int)[self.magArray count];
    nextPosition = (nextPosition + arraySize) % arraySize;
    prevPosition = (prevPosition + arraySize) % arraySize;
    float nextIntense = 0.0;
    if (nextPosition < prevPosition) {
        float timeDiff = 1.0 - self.magArray[prevPosition].floatValue + self.magArray[nextPosition].floatValue + 1e-6;
        if (self.inputTime > self.magArray[prevPosition].floatValue) {
            nextIntense = (self.inputTime - self.magArray[prevPosition].floatValue) / timeDiff;
        } else {
            nextIntense = (self.inputTime + 1.0 - self.magArray[prevPosition].floatValue) / timeDiff;
        }
    } else {
        float timeDiff = self.magArray[nextPosition].floatValue - self.magArray[prevPosition].floatValue;
        nextIntense = (self.inputTime - self.magArray[prevPosition].floatValue) / timeDiff;
    }
    float prevIntense = 1.0 - nextIntense;

    float lowerPosition = self.inputBandPosition[self.magArray[prevPosition]][0].floatValue * prevIntense + self.inputBandPosition[self.magArray[nextPosition]][0].floatValue * nextIntense;
    float upperPosition = self.inputBandPosition[self.magArray[prevPosition]][1].floatValue * prevIntense + self.inputBandPosition[self.magArray[nextPosition]][1].floatValue * nextIntense;

    float x1, x2, y1, y2;

    CGSize inputImageSize = self.inputImage.size;

    if (self.isHorizontal) {
        x1 = 0;
        x2 = inputImageSize.width;
        y1 = inputImageSize.height * MIN(lowerPosition, upperPosition);
        y2 = inputImageSize.height * MAX(lowerPosition, upperPosition);
    } else {
        x1 = inputImageSize.width * MIN(lowerPosition, upperPosition);
        x2 = inputImageSize.width * MAX(lowerPosition, upperPosition);
        y1 = 0;
        y2 = inputImageSize.height;
    }

    MTIMultilayerCompositingFilter *compositeFilter = [[MTIMultilayerCompositingFilter alloc] init];
    compositeFilter.inputBackgroundImage = [[MTIImage alloc] initWithColor:MTIColorBlack sRGB:false size:inputImageSize];
    CGSize sz = CGSizeMake(MAX(x2 - x1, 10), MAX(y2 - y1, 10));
    compositeFilter.layers = @[
        [[MTILayer alloc]
            initWithContent:[[MTIImage alloc]
                                initWithColor:MTIColorWhite
                                         sRGB:false
                                         size:sz]
                 layoutUnit:MTILayerLayoutUnitPixel
                   position:CGPointMake((x2 + x1) / 2.0, (y2 + y1) / 2.0)
                       size:sz
                   rotation:0.0
                    opacity:1.0
                  blendMode:MTIBlendModeNormal],
    ];
    return compositeFilter.outputImage;
}

@end
