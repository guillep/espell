Class {
	#name : 'EPMethodMapping',
	#superclass : 'Object',
	#instVars : [
		'objectSpace'
	],
	#category : 'Espell-LowLevel-Mappings',
	#package : 'Espell',
	#tag : 'LowLevel-Mappings'
}

{ #category : 'transformations' }
EPMethodMapping >> createCompiledMethodWithSize: bytecodeSize andHeader: aMethodHeader [
	
	^ self objectSpace backend methodMirrorOn: 
		(self objectSpace backend
				createCompiledMethodWithSize: bytecodeSize
				andHeader: (aMethodHeader asLiteralInObjectSpace: self objectSpace))
]

{ #category : 'transformations' }
EPMethodMapping >> fromLocal: aCompiledMethod [
	| methodMirror methodSize |
	methodSize := aCompiledMethod bytecodes size + aCompiledMethod class trailerSize.
	methodMirror := self
						createCompiledMethodWithSize: methodSize
						andHeader: aCompiledMethod header.
	methodMirror bytecodes: aCompiledMethod bytecodes.
	methodMirror literals: aCompiledMethod literals.
	^methodMirror
]

{ #category : 'transformations' }
EPMethodMapping >> fromLocal: aCompiledMethod inEnvironment: anEnvironment [
	| methodMirror methodSize |
	methodSize := aCompiledMethod bytecodes size + aCompiledMethod class trailerSize.
	methodMirror := self
						createCompiledMethodWithSize: methodSize
						andHeader: aCompiledMethod header.
	methodMirror bytecodes: aCompiledMethod bytecodes.
	aCompiledMethod literals withIndexDo: [ :literal :index |
		methodMirror literalAt: index put: (literal asLiteralInObjectSpace: objectSpace).
	].
	^methodMirror
]

{ #category : 'accessing' }
EPMethodMapping >> objectSpace [
	^objectSpace
]

{ #category : 'accessing' }
EPMethodMapping >> objectSpace: anObjectSpace [
	objectSpace := anObjectSpace
]
