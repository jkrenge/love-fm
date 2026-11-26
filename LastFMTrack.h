//
//  LastFMTrack.h
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import <Foundation/Foundation.h>


@interface LastFMTrack : NSObject
{
	NSString *trackTitle;
	NSString *trackInterpret;
	NSString *trackAlbum;
	NSString *trackCoverURL;
}

@property (nonatomic, retain) NSString *trackTitle;
@property (nonatomic, retain) NSString *trackInterpret;
@property (nonatomic, retain) NSString *trackAlbum;
@property (nonatomic, retain) NSString *trackCoverURL;

@end
