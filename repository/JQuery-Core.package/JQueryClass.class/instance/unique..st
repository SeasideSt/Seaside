utilities
unique: anArray
	"Create a copy of an array of DOM elements with the duplicates removed. Note that this only works on arrays of DOM elements, not strings or numbers.
	jQuery.unique was removed in jQuery 4; this is kept for compatibility and delegates to jQuery.uniqueSort."
	
	self uniqueSort: anArray