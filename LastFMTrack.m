//
//  LastFMTrack.m
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "LastFMTrack.h"


@implementation LastFMTrack

@synthesize trackTitle;
@synthesize trackInterpret;
@synthesize trackAlbum;
@synthesize trackCoverURL;



-(void) dealloc{
	[trackTitle release];
	[trackInterpret release];
	[trackAlbum release];
	[trackCoverURL release];
	
	[super dealloc];
}

@end

