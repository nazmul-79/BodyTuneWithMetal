//
//  BCMColorLookUpFilter.m
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 20/9/22.
//

#import "BCMColorLookUpFilter.h"

@implementation BCMColorLookUpFilter {
    MTIImage *lookUpImage;
}

- (NSString *)filterName
{
    return @"Color LookUp Filter";
}

- (NSArray<BCMParameterModel *> *)inputParameters
{
    NSMutableArray *params = [[super inputParameters] mutableCopy];
    BCMNumberParameter *intensity = [[BCMNumberParameter alloc] initWithParameterName:@"inputIntensity"
                                                                             minValue:0
                                                                             maxValue:1
                                                                         defaultValue:0.5];
    BCMFileURLParameter *url = [[BCMFileURLParameter alloc] initWithParameterName:@"inputLookUpTableImageURL"
                                                                         fileType:BCMFileTypeImage];
    [params addObject:intensity];
    [params addObject:url];
    return params;
}

- (void)setInputLookUpTableImageURL:(NSURL *)inputLookUpTableImageURL
{
    _inputLookUpTableImageURL = inputLookUpTableImageURL;
    if (!_inputLookUpTableImageURL) {
        return;
    }
    lookUpImage = [[MTIImage alloc] initWithContentsOfURL:inputLookUpTableImageURL
                                                  options:@{
                                                      MTKTextureLoaderOptionSRGB : @(NO)
                                                  }];
    lookUpImage = [lookUpImage imageByUnpremultiplyingAlpha];
}

- (void)setDefaults
{
    [super setDefaults];
    self.inputLookUpTableImageURL = NULL;
    self.inputIntensity = 1.0;
}

- (MTIImage *)outputImage
{
    MTIColorLookupFilter *filter = [[MTIColorLookupFilter alloc] init];
    filter.inputImage = self.inputImage;
    filter.inputColorLookupTable = lookUpImage;
    filter.intensity = self.inputIntensity;
    return filter.outputImage;
}

@end
