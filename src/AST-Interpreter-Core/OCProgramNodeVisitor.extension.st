Extension { #name : 'OCProgramNodeVisitor' }

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitIfFalseNode: aNode [

	^ self visitMessageNode: aNode
]

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitIfNilNode: aNode [

	^ self visitMessageNode: aNode
]

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitIfNode: aNode [

	^ self visitMessageNode: aNode
]

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitIfTrueNode: aNode [

	^ self visitMessageNode: aNode
]

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitToDoNode: aNode [

	^ self visitMessageNode: aNode
]

{ #category : '*AST-Interpreter-Core' }
OCProgramNodeVisitor >> visitWhileTrueNode: aNode [

	^ self visitMessageNode: aNode
]
