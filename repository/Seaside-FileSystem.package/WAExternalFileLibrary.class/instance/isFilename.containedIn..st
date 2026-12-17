private
isFilename: aFilename containedIn: aDirectory
	"Answer whether the path String aFilename denotes aDirectory itself or a file below it.
	This is a check on the path Strings only: it does not resolve symbolic links, because Grease offers no portable way to do so. A symbolic link placed inside aDirectory by its owner is followed."
	| prefix elements element |
	aFilename = aDirectory
		ifTrue: [ ^ true ].
	prefix := aDirectory , GRPlatform current pathSeparator.
	(aFilename size > prefix size and: [ (aFilename copyFrom: 1 to: prefix size) = prefix ])
		ifFalse: [ ^ false ].
	"Check every element of the remainder again, so that the result does not depend on how the name was built."
	elements := OrderedCollection new.
	element := WriteStream on: String new.
	(aFilename copyFrom: prefix size + 1 to: aFilename size) do: [ :each |
		(self isPathSeparator: each)
			ifTrue: [
				elements add: element contents.
				element := WriteStream on: String new ]
			ifFalse: [ element nextPut: each ] ].
	elements add: element contents.
	^ elements allSatisfy: [ :each | self isValidPathElement: each ]