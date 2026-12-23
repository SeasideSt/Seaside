private
tempNamesAndValuesInPharo14Plus: aContext do: aTwoArgumentBlock

	aContext temporaryVariableNames do: [ :each | 
		aTwoArgumentBlock value: each value: (aContext temporaryVariableNamed: each) ]