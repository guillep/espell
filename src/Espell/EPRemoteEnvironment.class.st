Class {
	#name : 'EPRemoteEnvironment',
	#superclass : 'EPRemoteObject',
	#instVars : [
		'imageFileName'
	],
	#category : 'Espell-HighLevel',
	#package : 'Espell',
	#tag : 'HighLevel'
}

{ #category : 'accessing' }
EPRemoteEnvironment >> bindingOf: aString [ 
	
	^ self globalsDictionary bindingOf: aString
]

{ #category : 'mapping' }
EPRemoteEnvironment >> classForClassMirror: anEPClassMirror [ 
	
	(self isMeta: anEPClassMirror)
		ifTrue: [ ^ self metaclassForClassMirror: anEPClassMirror ].
	^ EPRemoteClass on: anEPClassMirror environment: self
]

{ #category : 'accessing' }
EPRemoteEnvironment >> classNamed: aString [ 
	
	^ self globalNamed: aString
]

{ #category : 'accessing' }
EPRemoteEnvironment >> globalNamed: aString [ 
	
	^ EPRemoteClass
		on: (self globalsDictionary at: aString)
		environment: self
]

{ #category : 'accessing' }
EPRemoteEnvironment >> globalsDictionary [
	
	^ EPRemoteDictionary on: mirror
]

{ #category : 'source code' }
EPRemoteEnvironment >> imageFileName: aName [

	imageFileName := aName asFileReference
]

{ #category : 'testing' }
EPRemoteEnvironment >> includesClassNamed: aString [ 
	
	^ self globalsDictionary includesKey: aString
]

{ #category : 'testing' }
EPRemoteEnvironment >> isMeta: aMirror [
	
	^ (self classNamed: #Metaclass) mirror = aMirror basicClass
]

{ #category : 'mapping' }
EPRemoteEnvironment >> metaclassForClassMirror: anEPClassMirror [ 
	
	^ EPRemoteMetaClass on: anEPClassMirror environment: self
]
