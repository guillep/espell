Extension { #name : 'OCParser' }

{ #category : '*EspellSimulator' }
OCParser class >> parseParameterNames: aString [ 
	
	^ (self parseMethod: aString) argumentNames
]
