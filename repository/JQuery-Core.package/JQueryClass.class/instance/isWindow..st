utilities
isWindow: anObject
	"Determine whether the argument is a window.
	jQuery.isWindow was removed in jQuery 4; this is kept for compatibility and generates the equivalent check inline."
	self 
		greaseDeprecatedApi: 'JQueryClass>>#isWindow:'
		details: 'Removed in jQuery 4. Window detection is unreliable and discouraged.'.
	
	^ (JSStream on: '(function(o){return o!=null&&o===o.window})(')
		javascript: anObject;
		nextPutAll: ')';
		yourself