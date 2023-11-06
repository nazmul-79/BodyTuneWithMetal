//
//  BCMLog.h
//  BCFilterLibrary
//
//  Created by RafikFarhad on 28/6/20.
//

#ifndef BCMLog_h
#define BCMLog_h

#import "BCMLogger.h"

#endif /* BCMLog_h */

#ifdef DEBUG

#define BCMLogHelper(_level, _message) [BCMLogger logMessage:(_message) level:(_level)file:__FILE__ function:__PRETTY_FUNCTION__ line:__LINE__]

#define BCMLogError(format, ...) BCMLogHelper(Error, (^{                                                      \
                                                  return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                              }))
#define BCMLogWarning(format, ...) BCMLogHelper(Warning, (^{                                                    \
                                                    return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                                }))
#define BCMLogInfo(format, ...) BCMLogHelper(Info, (^{                                                       \
                                                 return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                             }))
#define BCMLogDebug(format, ...) BCMLogHelper(Debug, (^{                                                      \
                                                  return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                              }))
#define BCMLogVerbose(format, ...) BCMLogHelper(Verbose, (^{                                                    \
                                                    return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                                }))
#define BCMLog(format, ...) BCMLogHelper(Debug, (^{                                                      \
                                             return [NSString stringWithFormat:(format), ##__VA_ARGS__]; \
                                         }))

#else

#define BCMLogHelper(_level, _message)

#define BCMLogError(format, ...)
#define BCMLogWarning(format, ...)
#define BCMLogInfo(format, ...)
#define BCMLogDebug(format, ...)
#define BCMLogVerbose(format, ...)
#define BCMLog(format, ...)

#endif /* DEBUG */
