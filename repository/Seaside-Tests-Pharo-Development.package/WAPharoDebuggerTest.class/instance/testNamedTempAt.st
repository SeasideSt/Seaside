tests
testNamedTempAt
	"This is a test for the Pharo debugger API
	http://code.google.com/p/seaside/issues/detail?id=689"
	| frames |
	frames := OrderedCollection new.
	[ self signalInterestingError ]
		on: WAError
		do: [ :error |
			| context |
			context := error signalerContext.
			[ context isNil ] whileFalse: [
				frames add: context.
				context := context sender ] ].
	frames do: [ :each |
		| tempNames |
		"fails on Squeak"
		self shouldnt: [ tempNames := (each respondsTo: #tempNames) ifTrue:[ each tempNames ] ifFalse: [ each temporaryVariableNames ] ] raise: Notification.
		tempNames withIndexDo: [ :name :index  |
			(each respondsTo: #temporaryVariableNamed:)
				ifTrue: [
					"fails on Pharo <14"
					self shouldnt: [ each temporaryVariableNamed: name ] raise: Error ]
				ifFalse: [
					(each respondsTo: #tempNamed:)
						ifTrue:[ self shouldnt: [ each temporaryVariableNamed: name ] raise: Error ]
						ifFalse:[	 self shouldnt: [ each namedTempAt: index ] raise: Error ] ] ] ]