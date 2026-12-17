private
isValidPathElement: aString
	"Answer whether aString may be used as a single path element below the configured directory.
	Reject the empty element, '.' and '..', any other element made up of only dots and spaces (some file systems, such as NTFS, strip trailing dots and spaces and would read it as '.' or '..'), and elements that contain a path separator or a control character (a NUL character could truncate the name at the operating system level)."
	aString isEmpty
		ifTrue: [ ^ false ].
	(aString allSatisfy: [ :each | each = $. or: [ each = Character space ] ])
		ifTrue: [ ^ false ].
	^ (aString anySatisfy: [ :each |
		(self isPathSeparator: each) or: [ each asInteger < 32 or: [ each asInteger = 127 ] ] ]) not