accessing
argumentsDo: aBlock
	"Evaluate aBlock with the positional arguments url, data, success and dataType. An option that is not set, but is followed by one that is, is passed as null: jQuery only shifts its arguments when data is a function, so leaving it out would make a later argument take its place."

	| arguments |
	arguments := OrderedCollection with: self url.
	#('data' 'success' 'dataType') do: [ :each |
		arguments add: (self options at: each ifAbsent: [ nil ]) ].
	[ arguments last isNil ] whileTrue: [ arguments removeLast ].
	arguments do: aBlock