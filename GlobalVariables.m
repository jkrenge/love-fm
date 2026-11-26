//
//  GlobalVariables.m
//  Wait in Line
//
//  Created by Julian Krenge on 05.07.10.
//  Copyright 2010 ---. All rights reserved.
//

#import "GlobalVariables.h"


@implementation GlobalVariables

static GlobalVariables *_sharedInstance;

- (id) init
{
	if (self = [super init])
	{
		// custom initialization

	}
	return self;
}

+ (GlobalVariables *) sharedInstance
{
	if (!_sharedInstance)
	{
		_sharedInstance = [[GlobalVariables alloc] init];
	}
	
	return _sharedInstance;
}

@synthesize lfm_username;
@synthesize lfm_password;
@synthesize lfm_session;


@end