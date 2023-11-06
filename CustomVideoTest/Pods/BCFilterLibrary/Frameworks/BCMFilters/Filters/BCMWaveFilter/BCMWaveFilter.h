//
//  BCMWaveFilter.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 8/31/20.
//

#import "BCMFilters.h"

NS_ASSUME_NONNULL_BEGIN

@interface BCMWaveFilter : BCMBaseFilter

@property (nonatomic) CGSize inputWaveLength;
@property (nonatomic) CGSize inputAmount;
@property (nonatomic) CGPoint inputOffset;

- (instancetype)initWithWaveLength:(CGSize)waveLength amount:(CGSize)amount offset:(CGPoint)offset;

@end

NS_ASSUME_NONNULL_END
