Class {
	#name : 'EPCrossCompiler',
	#superclass : 'Object',
	#instVars : [
		'objectSpace'
	],
	#category : 'Espell-HighLevel',
	#package : 'Espell',
	#tag : 'HighLevel'
}

{ #category : 'private' }
EPCrossCompiler >> basicCompileDoItFromSourceCode: sourceCode [

	"Ugly. We should not build a remote environment on demand like this. Think wether to put it in the object space or make the cross compiler know it."
	| highLevelUndefinedObjectClass env |
	env := EPRemoteEnvironment on: objectSpace backend systemDictionary.
	highLevelUndefinedObjectClass := env classForClassMirror: objectSpace nilObject basicClass.
	
	"isScripting: comes after class:, which resets the compilation context."
	^ OpalCompiler new
		options: #(- optionCleanBlockClosure - optionConstantBlockClosure);
		source: sourceCode;
		encoderClass: EncoderForSistaV1;
		class: highLevelUndefinedObjectClass;
		isScripting: true;
		environment: (EPDummyEnvironment on: objectSpace);
		productionEnvironment: self class environment;
		compileOrFail
]

{ #category : 'private' }
EPCrossCompiler >> basicCompileSourceCode: sourceCode forClass: aClass [
	"Clean and constant blocks are disabled because we do not know how to transfer such literals into the object space. They will appear when the bootstrapped image recompiles its methods."

	| options |
	options := #(- optionCleanBlockClosure - optionConstantBlockClosure).
	aClass className == #Context ifTrue: [ options := options , #(+ optionLongIvarAccessBytecodes) ].
	
	^ OpalCompiler new
		options: options;
		source: sourceCode;
		encoderClass: EncoderForSistaV1;
		class: aClass;
		environment: (EPUndeclaredEnvironment on: aClass environment);
		productionEnvironment: self class environment;
		compileOrFail
]

{ #category : 'compiling' }
EPCrossCompiler >> compile: sourceCode forClass: aClass inEnvironment: anEnvironment [

	| localCompiledMethod binding |

	binding := EPCrossCompilerBinding new class: aClass; environment: anEnvironment.
	localCompiledMethod := self basicCompileSourceCode: sourceCode forClass: binding.
	^ localCompiledMethod asLiteralInObjectSpace: objectSpace alreadyTransformed: Dictionary new
]

{ #category : 'compiling' }
EPCrossCompiler >> compileDoIt: sourceCode [

	| localCompiledMethod |
	localCompiledMethod := self basicCompileDoItFromSourceCode: sourceCode.
	^ localCompiledMethod asLiteralInObjectSpace: objectSpace alreadyTransformed: Dictionary new
]

{ #category : 'converting' }
EPCrossCompiler >> createCompiledMethodWithSize: methodSize andHeader: header [

	^ objectSpace backend
		createCompiledMethodWithSize: methodSize
		andHeader: header
]

{ #category : 'accessing' }
EPCrossCompiler >> objectSpace: anEPObjectSpace [ 
	objectSpace := anEPObjectSpace
]
