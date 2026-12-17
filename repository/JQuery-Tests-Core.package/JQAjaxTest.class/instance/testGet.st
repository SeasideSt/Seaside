tests
testGet
	self
		assert: (self jQuery get)
		equals: self function, '.get("/")'.
	self
		assert: (self jQuery get dataType: 'json'; yourself)
		equals: self function, '.get("/",null,null,"json")'.
	self
		assert: (self jQuery get addParameter: 'foo'; dataType: 'json'; yourself)
		equals: self function, '.get("/","foo",null,"json")'