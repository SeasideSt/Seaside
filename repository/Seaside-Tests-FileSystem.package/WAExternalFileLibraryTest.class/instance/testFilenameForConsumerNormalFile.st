testing
testFilenameForConsumerNormalFile
	| directory separator |
	directory := self crossPlatformPathFromArray: #('home' 'philppe' 'files') finalSlash: false.
	fileSystem configuration at: #directory put: directory.
	separator := GRPlatform current pathSeparator.
	self assert: (fileSystem filenameForConsumer: (self consumerOn: #('cleopatra.jpeg')))
		= (fileSystem directory , separator , 'cleopatra.jpeg').
	self assert: (fileSystem filenameForConsumer: (self consumerOn: #('pictures' 'cleopatra.jpeg')))
		= (fileSystem directory , separator , 'pictures' , separator , 'cleopatra.jpeg').
	"names that merely contain dots are fine"
	self assert: (fileSystem filenameForConsumer: (self consumerOn: #('..cleopatra.jpeg')))
		= (fileSystem directory , separator , '..cleopatra.jpeg').
	self assert: (fileSystem filenameForConsumer: (self consumerOn: #('.hidden')))
		= (fileSystem directory , separator , '.hidden').
	"no elements: the directory itself"
	self assert: (fileSystem filenameForConsumer: (self consumerOn: #()))
		= fileSystem directory