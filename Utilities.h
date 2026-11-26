//
//  Utilities.h
//  Love.fm
//
//  Created by Julian Krenge on 27.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import <Foundation/Foundation.h>
#import <CommonCrypto/CommonDigest.h>
@interface Utilities : NSObject {
	
}

//generates md5 hash from a string
+ (NSString *) returnMD5Hash:(NSString*)concat;

@end