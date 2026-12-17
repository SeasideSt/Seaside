private
isPathSeparator: aCharacter
	"Answer whether aCharacter separates path elements on any of the platforms we run on, not just the current one."
	^ aCharacter = $/
		or: [ aCharacter = $\
		or: [ GRPlatform current pathSeparator includes: aCharacter ] ]