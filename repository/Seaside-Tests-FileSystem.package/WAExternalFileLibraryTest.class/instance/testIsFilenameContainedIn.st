testing
testIsFilenameContainedIn
	| directory separator |
	directory := self crossPlatformPathFromArray: #('home' 'philppe' 'files') finalSlash: false.
	separator := GRPlatform current pathSeparator.
	self assert: (fileSystem isFilename: directory containedIn: directory).
	self assert: (fileSystem isFilename: directory , separator , 'cleopatra.jpeg' containedIn: directory).
	self assert: (fileSystem isFilename: directory , separator , 'pictures' , separator , 'cleopatra.jpeg' containedIn: directory).
	"paths that resolve outside the directory"
	self deny: (fileSystem isFilename: directory , separator , '..' , separator , 'secret.txt' containedIn: directory).
	self deny: (fileSystem isFilename: directory , separator , 'pictures' , separator , '..' , separator , '..' , separator , 'secret.txt' containedIn: directory).
	self deny: (fileSystem isFilename: directory , separator , '..' containedIn: directory).
	"a sibling directory whose name starts with the same characters"
	self deny: (fileSystem isFilename: directory , 'evil' , separator , 'secret.txt' containedIn: directory).
	self deny: (fileSystem isFilename: (self crossPlatformPathFromArray: #('etc' 'passwd') finalSlash: false) containedIn: directory)