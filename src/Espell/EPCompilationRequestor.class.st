Class {
	#name : 'EPCompilationRequestor',
	#superclass : 'Object',
	#instVars : [
		'temps'
	],
	#category : 'Espell-HighLevel',
	#package : 'Espell',
	#tag : 'HighLevel'
}

{ #category : 'instance creation' }
EPCompilationRequestor class >> withTemps: aCollection [ 
	
	^ self new
			addTemps: aCollection;
			yourself
]

{ #category : 'adding' }
EPCompilationRequestor >> addTemps: aCollection [ 
	
	aCollection do: [ :association | temps add: association ]
]

{ #category : 'adding' }
EPCompilationRequestor >> bindingOf: aName [
	"Answer the variable bound to the given name, or nil if I do not know it so that the lookup continues in the outer scopes."

	^ temps
		  at: aName
		  ifPresent: [ :value | EPRealLiteralBinding name: aName value: value ]
		  ifAbsent: [ nil ]
]

{ #category : 'adding' }
EPCompilationRequestor >> initialize [

	super initialize.
	temps := Dictionary new.
]
