Extension { #name : 'OCMethodNode' }

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> accept: visitor on: receiver message: aMessage [
	self isReflective ifTrue: [ 
		^ visitor 
			invokeReflectiveMethod: self
			on: receiver 
			message: aMessage].
	
	self isPrimitive ifTrue: [ 
			^ visitor 
				invokePrimitiveMethod: self 
				on: receiver 
				message: aMessage ].
			
	^ visitor 
		invokeMethod: self 
		on: receiver 
		message: aMessage
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> ast [
	
	^ self
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> code [

	^ self
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> isNamedPrimitive [
	
	^ self primitive isString
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> isReflective [
	^ (self hasPragmaNamed: #reflective:)
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> parseTree [
	
	^ self
]

{ #category : '*AST-Interpreter-Extension' }
OCMethodNode >> primitive [
	^ (self pragmas detect: [ :each | each isPrimitive ])
			arguments first value
]
