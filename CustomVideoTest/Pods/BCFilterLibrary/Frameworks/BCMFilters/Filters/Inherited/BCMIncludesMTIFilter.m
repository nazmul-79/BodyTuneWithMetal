//
//  BCMIncludesMTIFilter.m
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 3/12/20.
//

#import "BCMIncludesMTIFilter.h"

@implementation BCMIncludesMTIFilter

- (MTIImage *)outputImage
{
    if (self.inputImage == nil) {
        return self.inputImage;
    }

    if (self.inheritedFilter == nil) {
        [NSException raise:@"No Filter Found" format:@"%@ is not initiated", NSStringFromClass([self class])];
    }

    self.inheritedFilter.inputImage = self.inputImage;

    return [self.inheritedFilter outputImage];
}
@end
