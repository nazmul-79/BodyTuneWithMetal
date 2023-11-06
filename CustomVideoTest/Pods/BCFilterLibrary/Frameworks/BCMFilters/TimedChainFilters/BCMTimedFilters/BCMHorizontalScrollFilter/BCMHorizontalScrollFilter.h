//
//  BCMHorizontalScrollFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/27/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMHorizontalScrollFilter : BCMTimeFilter

@property (nonatomic, copy) NSArray<BCMBaseFilter *> *inputFilterArray;
@property (nonatomic) int inputScrollCount;
@property (nonatomic) bool inputDirection;

- (instancetype)initWithFilterArray:(NSArray<BCMBaseFilter *> *)filterArray scrollCount:(int)scrollCount direction:(bool)direction;

@end

NS_ASSUME_NONNULL_END
