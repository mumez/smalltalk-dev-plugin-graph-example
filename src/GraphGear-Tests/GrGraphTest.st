"
I verify the behavior of GrGraph, the directed weighted graph with Dijkstra''s algorithm.

Responsibility:
- I test graph construction: adding nodes and arcs.
- I test Dijkstra''s shortest distance computation.
- I test Dijkstra''s shortest path reconstruction.
- I test the unreachable-node case (expects nil).

Collaborators:
- GrGraph: The class under test.
- GrNode: I inspect node names from returned paths.

Implementation Points:
- I use a sample diamond graph (A->B(1), A->C(4), B->D(3), C->D(1)) built by #buildSampleGraph.
  The shortest path from A to D is A->B->D with distance 4, not A->C->D (distance 5).
"
Class {
	#name : 'GrGraphTest',
	#superclass : 'TestCase',
	#category : 'GraphGear-Tests'
}

{ #category : 'running' }
GrGraphTest >> buildSampleGraph [
	"Build graph: A->B(1), A->C(4), B->D(3), C->D(1)"

	| graph |
	graph := GrGraph new.
	graph addNodeNamed: 'A'.
	graph addNodeNamed: 'B'.
	graph addNodeNamed: 'C'.
	graph addNodeNamed: 'D'.
	graph addArcFrom: 'A' to: 'B' score: 1.
	graph addArcFrom: 'A' to: 'C' score: 4.
	graph addArcFrom: 'B' to: 'D' score: 3.
	graph addArcFrom: 'C' to: 'D' score: 1.
	^ graph
]

{ #category : 'tests' }
GrGraphTest >> testAddArc [

	| graph |
	graph := self buildSampleGraph.
	self
		assert: (graph nodeNamed: 'A') outgoingArcs size
		equals: 2
]

{ #category : 'tests' }
GrGraphTest >> testAddNode [

	| graph |
	graph := GrGraph new.
	graph addNodeNamed: 'X'.
	self assert: graph nodes size equals: 1.
	self assert: (graph nodeNamed: 'X') name equals: 'X'
]

{ #category : 'tests' }
GrGraphTest >> testShortestDistance [

	| graph |
	graph := self buildSampleGraph.
	self
		assert: (graph shortestDistanceFrom: 'A' to: 'D')
		equals: 4
]

{ #category : 'tests' }
GrGraphTest >> testShortestPath [

	| graph path |
	graph := self buildSampleGraph.
	path := graph shortestPathFrom: 'A' to: 'D'.
	self
		assert: (path collect: [ :each | each name ]) asArray
		equals: #( 'A' 'B' 'D' )
]

{ #category : 'tests' }
GrGraphTest >> testShortestPathNoRoute [

	| graph |
	graph := GrGraph new.
	graph addNodeNamed: 'A'.
	graph addNodeNamed: 'B'.
	self assert: (graph shortestPathFrom: 'A' to: 'B') isNil
]
