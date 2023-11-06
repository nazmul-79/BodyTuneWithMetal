//
//  BCMDisplacementWithMaskFilter.h
//  BCFilterLibrary
//
//  Created by Rafik Farhad on 31/5/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMDisplacementWithMaskFilter : BCMBaseFilter

@property (nonatomic) float inputMaxHorizontalDisplacement;
@property (nonatomic) float inputMaxVerticalDisplacement;
@property (nonatomic, strong) MTIImage *inputMaskImage;

@end

NS_ASSUME_NONNULL_END
