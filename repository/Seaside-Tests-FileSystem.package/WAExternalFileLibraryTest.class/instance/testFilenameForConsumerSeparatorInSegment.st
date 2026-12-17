testing
testFilenameForConsumerSeparatorInSegment
	| nul |
	fileSystem configuration
		at: #directory
		put: (self crossPlatformPathFromArray: #('home' 'philppe' 'files') finalSlash: false).
	nul := String with: (Character value: 0).
	#( '../secret.txt' '..\secret.txt' 'pictures/cleopatra.jpeg' 'pictures\cleopatra.jpeg' '/etc/passwd' '\secret.txt' ) do: [ :each |
		self assert: (fileSystem filenameForConsumer: (self consumerOn: (Array with: each))) isNil ].
	self assert: (fileSystem filenameForConsumer: (self consumerOn: (Array with: '..' , nul))) isNil.
	self assert: (fileSystem filenameForConsumer: (self consumerOn: (Array with: 'secret.txt' , nul , '.jpeg'))) isNil