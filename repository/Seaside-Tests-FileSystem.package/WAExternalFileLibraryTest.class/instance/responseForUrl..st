private
responseForUrl: aString
	"Answer the response of the file library for a GET request of aString. The request URL is parsed and percent-decoded the same way the server adaptors do it."
	| context |
	context := WARequestContext
		request: (WARequest method: 'GET' uri: aString)
		response: WABufferedResponse new
		codec: GRNullCodec new.
	"drop 'culture', the name the library is registered at"
	context consumer next.
	WACurrentRequestContext
		use: context
		during: [
			[ fileSystem handle: context ]
				on: WAResponseNotification
				do: [ :notification | ] ].
	^ context response