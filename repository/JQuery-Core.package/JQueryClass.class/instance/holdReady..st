utilities
holdReady: aBoolean
	"Holds or releases the execution of jQuery's ready event."
	self 
		greaseDeprecatedApi: 'JQueryClass>>#holdReady:'
		details: 'Deprecated in jQuery 3.2.'.
	
	self call: 'holdReady' with: aBoolean