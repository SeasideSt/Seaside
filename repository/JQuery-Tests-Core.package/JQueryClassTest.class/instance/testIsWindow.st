tests-utilities
testIsWindow
	self
		assert: (self jQuery isWindow: Dictionary new)
		equals: '(function(o){return o!=null&&o===o.window})({})'