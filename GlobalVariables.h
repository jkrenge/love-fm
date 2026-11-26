//
//  GlobalVariables.h
//  Wait in Line
//
//  Created by Julian Krenge on 05.07.10.
//  Copyright 2010 ---. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface GlobalVariables : NSObject {
	
	NSString* lfm_username;
	NSString* lfm_password;
	NSString* lfm_session;

}

+ (GlobalVariables *) sharedInstance;

@property (nonatomic, retain) NSString *lfm_username;
@property (nonatomic, retain) NSString *lfm_password;
@property (nonatomic, retain) NSString *lfm_session;

@end