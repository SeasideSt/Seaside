testing
testFilenameForConsumerDotSegments
	fileSystem configuration
		at: #directory
		put: (self crossPlatformPathFromArray: #('home' 'philppe' 'files') finalSlash: false).
	#( #('..' 'secret.txt')
		#('pictures' '..' '..' 'secret.txt')
		#('..')
		#('.' 'secret.txt')
		#('pictures' '.')
		#('...' 'secret.txt')
		#('.. ' 'secret.txt')
		#('' 'secret.txt')
		#('pictures' '' 'secret.txt') ) do: [ :each |
			self assert: (fileSystem filenameForConsumer: (self consumerOn: each)) isNil ]