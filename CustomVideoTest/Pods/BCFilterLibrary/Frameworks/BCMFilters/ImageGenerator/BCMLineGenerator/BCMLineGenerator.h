//
//  BCMLineGenerator.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 5/26/21.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMLineGenerator : BCMTimeFilter

@property (nonatomic, strong) NSDictionary<NSNumber *, NSArray<NSNumber *> *> *inputBandPosition;
@property (nonatomic) bool isHorizontal;

@end

NS_ASSUME_NONNULL_END
