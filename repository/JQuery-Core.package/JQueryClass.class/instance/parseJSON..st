utilities
parseJSON: aString
	"Takes a well-formed JSON string and returns the resulting JavaScript object.
	jQuery.parseJSON was removed in jQuery 4; this is kept for compatibility and delegates to #jsonFromString: (the native JSON.parse)."
	self 
		greaseDeprecatedApi: 'JQueryClass>>#parseJSON:'
		details: 'Removed in jQuery 4. Use #jsonFromString:.'.
	
	^ self jsonFromString: aString