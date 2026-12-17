utilities
type: anObject
	"Determine the internal JavaScript [[Class]] of an object.
	jQuery.type was removed in jQuery 4; this is kept for compatibility and generates the equivalent of the jQuery 3 implementation inline."
	self 
		greaseDeprecatedApi: 'JQueryClass>>#type:'
		details: 'Removed in jQuery 4. Use typeof or Array.isArray instead.'.
	
	^ (JSStream on: '(function(o){var t;if(o==null){return o+""}if(typeof o!=="object"&&typeof o!=="function"){return typeof o}t=Object.prototype.toString.call(o).slice(8,-1);return "Boolean Number String Function Array Date RegExp Object Error Symbol".split(" ").indexOf(t)<0?"object":t.toLowerCase()})(')
		javascript: anObject;
		nextPutAll: ')';
		yourself