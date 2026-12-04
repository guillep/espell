Class {
	#name : 'EPLiteralBinding',
	#superclass : 'Object',
	#instVars : [
		'name',
		'objectSpace',
		'environment'
	],
	#category : 'Espell-HighLevel',
	#package : 'Espell',
	#tag : 'HighLevel'
}

{ #category : 'as yet unclassified' }
EPLiteralBinding class >> fromSton: stonReader [

	| binding |
	binding := self new.
	stonReader parseListDo: [ :each |
		binding name: each ].
	^ binding
]

{ #category : 'comparing' }
EPLiteralBinding >> = another [ 

	^ self name = another name
]

{ #category : 'analyzing' }
EPLiteralBinding >> analyzeRead: aRBVariableNode by: anOCASTSemanticAnalyzer [ 

	
]

{ #category : 'analyzing' }
EPLiteralBinding >> analyzeWrite: aVariableNode by: aSemanticAnalyzer [
]

{ #category : 'literal resolution' }
EPLiteralBinding >> asLiteralInObjectSpace: anObjectSpace [
	self subclassResponsibility
]

{ #category : 'compiling' }
EPLiteralBinding >> emitStore: methodBuilder [
	methodBuilder storeIntoLiteralVariable: self.
]

{ #category : 'compiling' }
EPLiteralBinding >> emitValue: methodBuilder [
	methodBuilder pushLiteralVariable: self.
]

{ #category : 'accessing' }
EPLiteralBinding >> environment [
	
	^ environment
]

{ #category : 'accessing' }
EPLiteralBinding >> environment: anOzEnvironment [

	environment := anOzEnvironment
]

{ #category : 'comparing' }
EPLiteralBinding >> hash [

	^ self name hash
]

{ #category : 'testing' }
EPLiteralBinding >> isArgumentVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isClassVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isGlobalVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isInstanceVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isInvalidVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isLiteralVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isLocalVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isPoolVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isPseudoVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isSelfOrSuperVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isSelfVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isSuperVariable [
	
	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isTempVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isThisContextVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isThisProcessVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isUndeclaredVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isUninitialized [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isVariableBinding [
	^true
]

{ #category : 'testing' }
EPLiteralBinding >> isWorkspaceVariable [

	^ false
]

{ #category : 'testing' }
EPLiteralBinding >> isWritable [
	"For bootstrapping purposes, all variables are writable."

	^ true
]

{ #category : 'accessing' }
EPLiteralBinding >> key [
	^name
]

{ #category : 'comparing' }
EPLiteralBinding >> literalEqual: another [
	"The bindings are proxies created on each lookup, so two bindings of the same variable are equal literals. The compiler needs it for the methods with several super sends, which all use the binding of the class as last literal."

	^ self class == another class and: [ self = another ]
]

{ #category : 'accessing' }
EPLiteralBinding >> name [
	^name
]

{ #category : 'accessing' }
EPLiteralBinding >> name: aName [

	name := aName
]

{ #category : 'initialize-release' }
EPLiteralBinding >> name: aBindingName objectSpace: anObjectSpace [
	name := aBindingName.
	objectSpace := anObjectSpace.
]

{ #category : 'initialize-release' }
EPLiteralBinding >> objectSpace: anObjectSpace [

	objectSpace := anObjectSpace
]

{ #category : 'as yet unclassified' }
EPLiteralBinding >> printOn: aStream [

	aStream nextPutAll: self class name, '(', name, ')'
]

{ #category : 'accessing' }
EPLiteralBinding >> sourceEnvironment [
	self shouldBeImplemented.
]

{ #category : 'accessing' }
EPLiteralBinding >> value [

	^ (objectSpace classNamed: name) mirror
]
