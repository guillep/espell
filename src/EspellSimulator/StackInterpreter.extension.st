Extension { #name : 'StackInterpreter' }

{ #category : '*EspellSimulator' }
StackInterpreter >> maybeRetryFailureDueToForwarding [
	"In Spur a primitive may fail due to encountering a forwarder. On failure, check
	 the accessorDepth for the primitive and if non-negative scan the args to the
	 depth, following any forwarders.  Retry the primitive if any are found."
	<inline: true>
	(self failed and: [self checkForAndFollowForwardedPrimitiveState]) ifTrue:
		[self initPrimCall.
		 self dispatchFunctionPointer: primitiveFunctionPointer]
]

{ #category : '*EspellSimulator' }
StackInterpreter >> maybeRetryFailureDueToForwarding: primitiveIndex [
	"In Spur a primitive may fail due to encountering a forwarder. On failure, check
	 the accessorDepth for the primitive and if non-negative scan the args to the
	 depth, following any forwarders.  Retry the primitive if any are found."
	<inline: true>
	(self failed and: [self checkForAndFollowForwardedPrimitiveState: primitiveIndex]) ifTrue:
		[self initPrimCall.
		 self dispatchFunctionPointer: primitiveFunctionPointer]
]

{ #category : '*EspellSimulator' }
StackInterpreter >> uncheckedStSizeOf: oop [
	"Return the number of indexable fields in the given object. (i.e., what Smalltalk would return for <obj> size)."
	"Note: Assume oop is not a SmallInteger!"

	| hdr fmt totalLength fixedFields |
	<inline: false>
	hdr := objectMemory baseHeader: oop.
	fmt := objectMemory formatOfHeader: hdr.
	totalLength := objectMemory lengthOf: oop format: fmt.
	fixedFields := objectMemory fixedFieldsOf: oop format: fmt length: totalLength.
	^totalLength - fixedFields
]
