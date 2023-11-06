//
//  BCMCGPointParameter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 6/23/20.
//

#import "BCMParameters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMCGPointParameter : BCMParameterModel

@property (nonatomic) CGFloat maxX;
@property (nonatomic) CGFloat maxY;
@property (nonatomic) CGFloat minX;
@property (nonatomic) CGFloat minY;

-(instancetype)initWithParameterName:(NSString *)name
                                minX:(CGFloat)minX
                                maxX:(CGFloat)maxX
                                minY:(CGFloat)minY
                                maxY:(CGFloat)maxY;

@end

NS_ASSUME_NONNULL_END
