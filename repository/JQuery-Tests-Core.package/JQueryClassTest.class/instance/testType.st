tests-utilities
testType
	self
		assert: (self jQuery type: true)
		equals: '(function(o){var t;if(o==null){return o+""}if(typeof o!=="object"&&typeof o!=="function"){return typeof o}t=Object.prototype.toString.call(o).slice(8,-1);return "Boolean Number String Function Array Date RegExp Object Error Symbol".split(" ").indexOf(t)<0?"object":t.toLowerCase()})(true)'