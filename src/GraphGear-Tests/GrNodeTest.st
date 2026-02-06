"
I verify the behavior of GrNode, the graph node class.

Responsibility:
- I test node creation via the #named: factory method.
- I test that outgoing arcs can be added and retrieved correctly.

Collaborators:
- GrNode: The class under test.
- GrArc: I create arcs to verify that GrNode correctly manages its outgoing arc collection.
"
Class {
	#name : 'GrNodeTest',
	#superclass : 'TestCase',
	#category : 'GraphGear-Tests'
}

{ #category : 'tests' }
GrNodeTest >> testAddArc [

	| source target arc |
	source := GrNode named: 'A'.
	target := GrNode named: 'B'.
	arc := GrArc from: source to: target score: 5.
	source addArc: arc.
	self assert: source outgoingArcs size equals: 1.
	self assert: source outgoingArcs first identicalTo: arc
]

{ #category : 'tests' }
GrNodeTest >> testCreation [

	| node |
	node := GrNode named: 'A'.
	self assert: node name equals: 'A'.
	self assert: node outgoingArcs isEmpty
]
