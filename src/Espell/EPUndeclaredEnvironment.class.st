"
I am the environment given to the compiler by the cross compiler (`EPCrossCompiler`) to resolve the variables that the class of the compiled method does not know.

I delegate to the environment of the object space. If it does not know the variable either, I answer an `EPUndeclaredBinding` so that the variable is registered as undeclared in the object space instead of in the host image.
"
Class {
	#name : 'EPUndeclaredEnvironment',
	#superclass : 'Object',
	#instVars : [
		'environment'
	],
	#category : 'Espell-HighLevel',
	#package : 'Espell',
	#tag : 'HighLevel'
}

{ #category : 'instance creation' }
EPUndeclaredEnvironment class >> on: anEnvironment [

	^ self new
		  environment: anEnvironment;
		  yourself
]

{ #category : 'binding' }
EPUndeclaredEnvironment >> bindingOf: aName [

	^ (environment bindingOf: aName) ifNil: [
			  EPUndeclaredBinding new
				  name: aName;
				  objectSpace: environment;
				  yourself ]
]

{ #category : 'accessing' }
EPUndeclaredEnvironment >> environment: anEnvironment [

	environment := anEnvironment
]
