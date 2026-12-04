Extension { #name : 'StackInterpreterSimulator' }

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> checkStackIntegrity [
	
	^ true
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> framePointer: theFP [
	"Simulation only"
	<doNotGenerate>
	framePointer := theFP
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> instructionPointer: aValue [
	<doNotGenerate>
	instructionPointer := aValue
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> primitiveFunctionPointer: oop [
	"Apparently not sent but is used in the simulator."
	<doNotGenerate>
	primitiveFunctionPointer := oop
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> setMethodUnchecked: aMethodObj [
	"Set the method without checking that it is a compiled method. This is needed to install nil as the method of the initial frame used to execute primitives during the bootstrap."

	<doNotGenerate>
	method := aMethodObj
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> stackPointer [
	^stackPointer
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> stackPointer: theSP [
	"Simulation only"
	<doNotGenerate>
	stackPointer := theSP
]

{ #category : '*EspellSimulator' }
StackInterpreterSimulator >> thisClassIndex: anIndex [
	<doNotGenerate>
	thisClassIndex := anIndex
]
