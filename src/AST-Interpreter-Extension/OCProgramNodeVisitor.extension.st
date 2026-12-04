Extension { #name : 'OCProgramNodeVisitor' }

{ #category : '*AST-Interpreter-Extension' }
OCProgramNodeVisitor >> visitClassDefinition: anEPASTClassDefinition [ 
	
	^ anEPASTClassDefinition message acceptVisitor: self
]

{ #category : '*AST-Interpreter-Extension' }
OCProgramNodeVisitor >> visitTraitDefinition: anEPASTClassDefinition [ 
	
	^ anEPASTClassDefinition message acceptVisitor: self
]
