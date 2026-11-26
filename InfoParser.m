//
//  TrackParser.m
//  Love.fm
//
//  Created by Julian Krenge on 15.02.11.
//  Copyright 2011 ---. All rights reserved.
//

#import "InfoParser.h"


@implementation InfoParser

@synthesize currentValue;
@synthesize sessionToken;
@synthesize elementCurrentlyProcessing;

- (id)init{
    if (self = [super init]) {
		[self setSessionToken:[NSString stringWithFormat:@"none"]];
		[self setElementCurrentlyProcessing:NO];
    }
    
    return self;
}



- (BOOL)getSessionToken:(NSData *)data {
	NSXMLParser *parser = [[NSXMLParser alloc] initWithData:data];
	[parser setDelegate:self];
	[parser setShouldProcessNamespaces:NO];
	[parser setShouldReportNamespacePrefixes:NO];
	[parser setShouldResolveExternalEntities:NO];
	
	[parser setDelegate:self];
	[parser parse];
	
	[parser setDelegate:nil];
	[parser release];
	return YES;
}

-(void)parser:(NSXMLParser *)parser didStartElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qualifiedName attributes:(NSDictionary *)attributeDict {
//    if ([elementName isEqualToString:@"session"]) [self setElementCurrentlyProcessing:YES];
}

-(void)parser:(NSXMLParser *)parser foundCharacters:(NSString *)string {
    if (!currentValue) currentValue = [[NSMutableString alloc] init];
    [currentValue appendString:string];
}

-(void)parser:(NSXMLParser *)parser didEndElement:(NSString *)elementName namespaceURI:(NSString *)namespaceURI qualifiedName:(NSString *)qName {
	
//	if (self.elementCurrentlyProcessing) {
		
		if ([elementName isEqualToString:@"key"]) {
			NSLog(@"hurz");
			[self setSessionToken:currentValue];
			NSLog(currentValue);
			NSLog(sessionToken);
		}
		
//	}
	
	[self setElementCurrentlyProcessing:NO];
	
	[currentValue release];
	currentValue = nil;
}



-(void)dealloc{
    [currentValue release];
    [sessionToken release];
    [super dealloc];
}

@end
