events
on: aString data: aDataObject do: anObject
	"Attach an event handler function with event data for one or more events to the selected elements.
	The selector is passed explicitly as null, as the jQuery documentation requires, so that string data is not mistaken for a selector."

	self call: 'on' withArguments: (Array with: aString with: nil with: aDataObject with: anObject asFunction)