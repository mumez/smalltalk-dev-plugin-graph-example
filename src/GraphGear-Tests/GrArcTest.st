"
I verify the behavior of GrArc, the weighted directed arc class.

Responsibility:
- I test arc creation via the #from:to:score: factory method.
- I verify that source, target, and score accessors return the correct values.

Collaborators:
- GrArc: The class under test.
- GrNode: I create nodes to serve as source and target endpoints for arcs.
"
Class {
	#name : 'GrArcTest',
	#superclass : 'TestCase',
	#category : 'GraphGear-Tests'
}

{ #category : 'tests' }
GrArcTest >> testCreation [

	| source target arc |
	source := GrNode named: 'A'.
	target := GrNode named: 'B'.
	arc := GrArc from: source to: target score: 10.
	self assert: arc source identicalTo: source.
	self assert: arc target identicalTo: target.
	self assert: arc score equals: 10
]
