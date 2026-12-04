"
I test that `EPCrossCompiler` compiles methods, blocks and do-its on the host and copies them into the object space of `EPTestKernel`, with the right literals, bytecodes and sizes.
"
Class {
	#name : 'EPCrossCompilerTest',
	#superclass : 'EPBaseTest',
	#category : 'Espell-Tests',
	#package : 'Espell',
	#tag : 'Tests'
}

{ #category : 'helpers' }
EPCrossCompilerTest >> assert: aMirror isSameObjectAs: anotherMirror [

	self assert: aMirror target address equals: anotherMirror target address
]

{ #category : 'helpers' }
EPCrossCompilerTest >> byteAt: anIndex of: aCompiledCodeMirror [

	^ kernel objectMemory fetchByte: anIndex - 1 ofObject: aCompiledCodeMirror target address
]

{ #category : 'helpers' }
EPCrossCompilerTest >> compile: aSourceCode in: aClassDefinition [

	^ objectSpace crossCompiler compile: aSourceCode forClass: aClassDefinition inEnvironment: kernel
]

{ #category : 'helpers' }
EPCrossCompilerTest >> compile: aSourceCode inClassNamed: aClassName [

	^ self compile: aSourceCode in: (kernel definitionNamed: aClassName)
]

{ #category : 'helpers' }
EPCrossCompilerTest >> compileLocally: aSourceCode inClassNamed: aClassName [

	"Answer the method that the cross compiler creates in the host before copying it into the object space."

	| binding |
	binding := EPCrossCompilerBinding new
		           class: (kernel definitionNamed: aClassName);
		           environment: kernel;
		           yourself.
	^ objectSpace crossCompiler basicCompileSourceCode: aSourceCode forClass: binding
]

{ #category : 'helpers' }
EPCrossCompilerTest >> sizeOf: aCompiledCodeMirror [

	^ kernel objectMemory numBytesOf: aCompiledCodeMirror target address
]

{ #category : 'tests' }
EPCrossCompilerTest >> testBlockHasTheSizeOfTheLocalBlock [

	| source block localBlock |
	source := 'foo ^ [ self bar: 300 ]'.
	block := (self compile: source inClassNamed: #Object) literalAt: 1.
	localBlock := (self compileLocally: source inClassNamed: #Object) literalAt: 1.
	self assert: (self sizeOf: block) equals: localBlock size
]

{ #category : 'tests' }
EPCrossCompilerTest >> testBytecodesAreCopied [

	| source method localMethod |
	source := 'foo ^ self bar: 300'.
	method := self compile: source inClassNamed: #Object.
	localMethod := self compileLocally: source inClassNamed: #Object.
	self assert: method initialPC equals: localMethod initialPC.
	localMethod initialPC to: localMethod endPC do: [ :index | self assert: (self byteAt: index of: method) equals: (localMethod at: index) ]
]

{ #category : 'tests' }
EPCrossCompilerTest >> testBytecodesOfBlockAreCopied [

	| source block localBlock |
	source := 'foo ^ [ self bar: 300 ]'.
	block := (self compile: source inClassNamed: #Object) literalAt: 1.
	localBlock := (self compileLocally: source inClassNamed: #Object) literalAt: 1.
	localBlock initialPC to: localBlock endPC do: [ :index | self assert: (self byteAt: index of: block) equals: (localBlock at: index) ]
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileBlock [

	| method |
	method := self compile: 'foo ^ [ self ]' inClassNamed: #Object.
	self assert: (method literalAt: 1) basicClass className equals: #CompiledBlock
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileBlockNotUsingItsContext [

	"The host must not create clean or constant blocks, since they cannot be copied into the object space."

	#( 'foo ^ [ :each | each ]' 'foo ^ [ 1 ]' ) do: [ :source | self assert: ((self compile: source inClassNamed: #Object) literalAt: 1) basicClass className equals: #CompiledBlock ]
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileClassVariable [

	| method |
	method := self compile: 'foo ^ DependentsFields' inClassNamed: #Collection.
	self assert: (method literalAt: 1) isSameObjectAs: ((kernel classNamed: #Object) classPool bindingOf: #DependentsFields)
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileDoIt [

	| method |
	method := objectSpace crossCompiler compileDoIt: '1 + 2'.
	self assert: method basicClass className equals: #CompiledMethod.
	self assert: method selector equals: #DoIt.
	self assert: method numberOfArguments equals: 0
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileGlobalVariable [

	| method |
	method := self compile: 'foo ^ Array' inClassNamed: #Object.
	self assert: (method literalAt: 1) isSameObjectAs: ((EPRemoteEnvironment on: self backend systemDictionary) bindingOf: #Array)
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileInstanceVariableOfContext [

	"The VM needs the long bytecodes to access the instance variables of the contexts. 226 is the extended push of an instance variable in Sista."

	| method |
	method := self compile: 'foo ^ sender' inClassNamed: #Context.
	self assert: (self byteAt: method initialPC of: method) equals: 226
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileMessageSend [

	| method |
	method := self compile: 'foo ^ self bar: 300' inClassNamed: #Object.
	self assert: (method literalAt: 1) asSmallInteger equals: 300.
	self assert: (method literalAt: 2) asLocalLiteral equals: #bar:
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileMethod [

	| method |
	method := self compile: 'foo: anObject | temp | temp := anObject. ^ temp' inClassNamed: #Object.
	self assert: method basicClass className equals: #CompiledMethod.
	self assert: method selector equals: #foo:.
	self assert: method methodClass className equals: #Object.
	self assert: method numberOfArguments equals: 1.
	self assert: method numberOfTemps equals: 2
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileSeveralSuperSends [

	"All the super sends use the binding of the class, which is the last literal."

	| method |
	method := self compile: 'foo ^ super answer + super answer' inClassNamed: #SmallInteger.
	self assert: method numberOfLiterals equals: 3.
	self assert: method methodClass className equals: #SmallInteger
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileSeveralSuperSendsOnClassSide [

	| method |
	method := self compile: 'foo ^ { super new. super new }' in: (kernel definitionNamed: #Association) classSide.
	self assert: method numberOfLiterals equals: 3.
	self assert: method methodClass isSameObjectAs: (kernel classMirrorNamed: #Association) basicClass
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileSharedPoolVariable [

	| method |
	method := self compile: 'foo ^ SecondsInMinute' inClassNamed: #Time.
	self assert: (method literalAt: 1) isSameObjectAs: ((kernel classNamed: #ChronologyConstants) classPool bindingOf: #SecondsInMinute)
]

{ #category : 'tests' }
EPCrossCompilerTest >> testCompileUndeclaredVariable [

	"The variable is registered in the Undeclared of the kernel, not in the one of the host."

	| binding |
	binding := (self compile: 'foo ^ EPMissingVariable' inClassNamed: #Object) literalAt: 1.
	self assert: binding basicClass className equals: #Association.
	self assert: (binding instanceVariableAtIndex: 1) asLocalLiteral equals: #EPMissingVariable.
	self assert: (binding instanceVariableAtIndex: 2) isNilObject
]

{ #category : 'tests' }
EPCrossCompilerTest >> testMethodHasTheSizeOfTheLocalMethod [

	#( 'foo ^ 1' 'foo ^ self bar: 300' 'foo ^ [ self ]' ) do: [ :source | 
		self assert: (self sizeOf: (self compile: source inClassNamed: #Object)) equals: (self compileLocally: source inClassNamed: #Object) size ]
]
