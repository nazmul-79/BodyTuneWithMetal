//
//  BCMPixellateWithShapeFilter.h
//  BCFilterLibrary
//
//  Created by Asif Newaz on 19/9/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMPixellateWithShapeFilter : BCMBaseFilter

@property (nonatomic) CGSize pixellateScale;
@property (nonatomic) CGRect pixellateRegion;
@property MTIImage *maskImage;

@end

NS_ASSUME_NONNULL_END
