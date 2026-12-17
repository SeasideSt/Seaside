testing
testHandleFileRequests
	"Serve a real file from a directory and check that a file next to that directory cannot be reached, whatever the encoding of the path."
	| platform separator base directory response |
	platform := GRPlatform current.
	separator := platform pathSeparator.
	base := platform defaultDirectoryPathString.
	directory := base , separator , 'WAExternalFileLibraryTest'.
	"creates the folder in the image directory, which is base"
	platform ensureExistenceOfFolder: 'WAExternalFileLibraryTest'.
	platform write: 'inside' toFile: 'inside.txt' inFolder: directory.
	platform write: 'outside' toFile: 'WAExternalFileLibraryTest-outside.txt' inFolder: base.
	[ fileSystem configuration at: #directory put: directory.
	
	response := self responseForUrl: '/culture/inside.txt'.
	self assert: response status = 200.
	self assert: response contents greaseAsByteArray = 'inside' greaseAsByteArray.
	
	#( '/culture/%2e%2e/WAExternalFileLibraryTest-outside.txt'
		'/culture/%2E%2E/WAExternalFileLibraryTest-outside.txt'
		'/culture/.%2e/WAExternalFileLibraryTest-outside.txt'
		'/culture/%2e%2e%2fWAExternalFileLibraryTest-outside.txt'
		'/culture/%2e%2e%5cWAExternalFileLibraryTest-outside.txt'
		'/culture/..%2fWAExternalFileLibraryTest-outside.txt'
		'/culture/%2e%2e/WAExternalFileLibraryTest/inside.txt'
		'/culture/%2e%2e' ) do: [ :each |
			response := self responseForUrl: each.
			self assert: response status = 404.
			self deny: (response contents greaseAsByteArray = 'outside' greaseAsByteArray) ] ]
		ensure: [
			platform deleteFile: directory , separator , 'inside.txt'.
			platform deleteFile: base , separator , 'WAExternalFileLibraryTest-outside.txt' ]