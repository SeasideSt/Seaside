private
filenameForConsumer: aPathConsumer
	"Answer the path String of the file below the configured directory that the remaining elements of aPathConsumer point to.
	Answer nil if those elements do not denote a file inside the configured directory: an element that is empty, '.', '..' or contains a path separator is rejected. The request path is percent-decoded before it reaches us, so we cannot rely on the server adaptor to have removed such elements (e.g. '%2e%2e' or '..%2fsecret.txt')."
	| directory filename |
	directory := self directory.
	filename := String streamContents: [ :stream |
		| pathSeparator |
		stream nextPutAll: directory.
		pathSeparator := GRPlatform current pathSeparator.
		[ aPathConsumer atEnd ] whileFalse: [
			| element |
			element := aPathConsumer next.
			(self isValidPathElement: element)
				ifFalse: [ ^ nil ].
			stream
				nextPutAll: pathSeparator;
				nextPutAll: element ] ].
	^ (self isFilename: filename containedIn: directory)
		ifTrue: [ filename ]
		ifFalse: [ nil ]