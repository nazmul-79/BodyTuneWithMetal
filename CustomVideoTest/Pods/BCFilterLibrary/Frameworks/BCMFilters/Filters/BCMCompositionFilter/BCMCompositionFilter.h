//
//  BCMCompositionFilter.h
//  BCFilterLibrary
//
//  Created by BCL Device 8 on 29/8/22.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMCompositionFilter : BCMBaseFilter

@property (nonatomic, nullable, copy) NSArray<BCMBaseFilter *> *inputFilters;

- (instancetype)initWithFilters:(NSArray<BCMBaseFilter *> *)filters;

@end

NS_ASSUME_NONNULL_END
