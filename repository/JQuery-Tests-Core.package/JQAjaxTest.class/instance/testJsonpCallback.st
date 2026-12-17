tests-options
testJsonpCallback
	self
		assert: (self ajax jsonpCallback: 1)
		equals: self function, '.ajax({"jsonpCallback":function(){return 1}})'.
	self
		assert: (self ajax jsonpCallback: 'myCallback')
		equals: self function, '.ajax({"jsonpCallback":"myCallback"})'