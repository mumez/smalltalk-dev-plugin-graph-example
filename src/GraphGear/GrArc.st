"
I represent a weighted, directed arc (edge) in a directed graph.

Responsibility:
- I connect a source GrNode to a target GrNode with a numeric weight (score).
- I am the unit of connectivity in the graph: Dijkstra''s algorithm traverses me to compute shortest paths.

Collaborators:
- GrNode: I reference a source node and a target node. The source node holds me in its outgoingArcs collection.
- GrGraph: I am created through GrGraph>>#addArcFrom:to:score: which wires me into the graph structure.

Public API and Key Messages:
- GrArc class>>#from:to:score: - Creates an arc from a source node to a target node with a given weight.
- #source - Returns the originating node.
- #target - Returns the destination node.
- #score - Returns the numeric weight of this arc.

Internal Representation:
- source <GrNode> - The node this arc originates from.
- target <GrNode> - The node this arc points to.
- score <Number> - The cost or weight of traversing this arc.
"
Class {
	#name : 'GrArc',
	#superclass : 'Object',
	#instVars : [
		'source',
		'target',
		'score'
	],
	#category : 'GraphGear'
}

{ #category : 'instance creation' }
GrArc class >> from: sourceNode to: targetNode score: aNumber [

	^ self new
		  source: sourceNode;
		  target: targetNode;
		  score: aNumber;
		  yourself
]

{ #category : 'printing' }
GrArc >> printOn: aStream [

	aStream
		nextPutAll: 'Arc(';
		print: source;
		nextPutAll: ' -> ';
		print: target;
		nextPutAll: ' = ';
		print: score;
		nextPut: $)
]

{ #category : 'accessing' }
GrArc >> score [

	^ score
]

{ #category : 'accessing' }
GrArc >> score: aNumber [

	score := aNumber
]

{ #category : 'accessing' }
GrArc >> source [

	^ source
]

{ #category : 'accessing' }
GrArc >> source: aGrNode [

	source := aGrNode
]

{ #category : 'accessing' }
GrArc >> target [

	^ target
]

{ #category : 'accessing' }
GrArc >> target: aGrNode [

	target := aGrNode
]
