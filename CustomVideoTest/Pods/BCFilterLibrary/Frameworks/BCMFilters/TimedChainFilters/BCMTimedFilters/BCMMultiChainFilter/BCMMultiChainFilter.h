//
//  BCMMultiChainFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 4/7/21.
//

#import "BCMFilters.h"
#import "BCMTimeFilter.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMMultiChainFilter : BCMTimeFilter

@property (nonatomic, nullable, copy) NSArray<BCMBaseFilter *> *inputFilters;

- (instancetype)initWithFilters:(NSArray<BCMBaseFilter *> *)filters;

@end

NS_ASSUME_NONNULL_END
