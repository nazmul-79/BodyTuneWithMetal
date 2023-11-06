//
//  BCMCoder.h
//  BCFilterLibrary
//
//  Created by Kazi Nayeem on 7/20/20.
//

#ifndef BCMCoder_h
#define BCMCoder_h

#import <Foundation/Foundation.h>

@protocol BCMCoder <NSObject>

- (id)encodeFileURL:(NSURL *)fileURL;
- (NSURL *)decodeFileURL:(id)fileInfo;

@end

#endif /* BCMCoder_h */
