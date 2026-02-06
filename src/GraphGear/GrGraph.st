"
I represent a directed, weighted graph and provide Dijkstra''s shortest-path algorithm.

Responsibility:
- I own and manage a collection of GrNode instances.
- I provide a convenience API for building graphs by node name (adding nodes and arcs).
- I compute shortest distances and shortest paths between named nodes using Dijkstra''s algorithm.

Collaborators:
- GrNode: I create, store, and look up nodes by name. Nodes hold outgoing arcs.
- GrArc: I create arcs through #addArcFrom:to:score: and attach them to source nodes.

Public API and Key Messages:
- #addNodeNamed: aString - Creates and adds a node with the given name.
- #addArcFrom:to:score: - Creates a weighted directed arc between two named nodes.
- #nodeNamed: aString - Looks up a node by name (raises an error if not found).
- #shortestDistanceFrom:to: - Returns the shortest distance between two named nodes, or nil if unreachable.
- #shortestPathFrom:to: - Returns an OrderedCollection of GrNode instances forming the shortest path, or nil if unreachable.

Internal Representation:
- nodes <OrderedCollection of GrNode> - All nodes in this graph.

Implementation Points:
- Dijkstra''s algorithm uses a naive minimum-selection over the unvisited set, giving O(V^2) time complexity. This is adequate for small graphs but could be improved with a priority queue for large graphs.
- Nodes are looked up by name via linear search (#detect:). For graphs with many nodes, a Dictionary-based lookup would be more efficient.
- If no path exists, both #shortestDistanceFrom:to: and #shortestPathFrom:to: return nil.
"
Class {
	#name : 'GrGraph',
	#superclass : 'Object',
	#instVars : [
		'nodes'
	],
	#category : 'GraphGear'
}

{ #category : 'adding' }
GrGraph >> addArcFrom: sourceName to: targetName score: aNumber [

	| source target arc |
	source := self nodeNamed: sourceName.
	target := self nodeNamed: targetName.
	arc := GrArc from: source to: target score: aNumber.
	source addArc: arc.
	^ arc
]

{ #category : 'adding' }
GrGraph >> addNode: aGrNode [

	self nodes add: aGrNode.
	^ aGrNode
]

{ #category : 'adding' }
GrGraph >> addNodeNamed: aString [

	^ self addNode: (GrNode named: aString)
]

{ #category : 'algorithms - private' }
GrGraph >> dijkstraFrom: sourceName [
	"Run Dijkstra and return an array of { distances. predecessors }."

	| distances predecessors unvisited |
	distances := Dictionary new.
	predecessors := Dictionary new.
	unvisited := Set withAll: self nodes.
	self nodes do: [ :each | distances at: each put: Float infinity ].
	distances at: (self nodeNamed: sourceName) put: 0.
	[ unvisited isNotEmpty ] whileTrue: [
		| current |
		current := unvisited detectMin: [ :each | distances at: each ].
		(distances at: current) = Float infinity ifTrue: [ ^ { distances. predecessors } ].
		unvisited remove: current.
		self relaxArcsOf: current distances: distances predecessors: predecessors unvisited: unvisited ].
	^ { distances. predecessors }
]

{ #category : 'initialization' }
GrGraph >> initialize [

	super initialize.
	nodes := OrderedCollection new
]

{ #category : 'querying' }
GrGraph >> nodeNamed: aString [

	^ self nodes detect: [ :each | each name = aString ]
]

{ #category : 'accessing' }
GrGraph >> nodes [

	^ nodes
]

{ #category : 'algorithms - private' }
GrGraph >> reconstructPathTo: targetNode predecessors: predecessors [
	"Walk predecessors from targetNode back to source and return ordered path."

	| path current |
	path := OrderedCollection new.
	current := targetNode.
	[ current isNotNil ] whileTrue: [
		path addFirst: current.
		current := predecessors at: current ifAbsent: [ nil ] ].
	^ path
]

{ #category : 'algorithms - private' }
GrGraph >> relaxArcsOf: aNode distances: distances predecessors: predecessors unvisited: unvisited [

	aNode outgoingArcs do: [ :arc |
		| neighbor newDist |
		neighbor := arc target.
		(unvisited includes: neighbor) ifTrue: [
			newDist := (distances at: aNode) + arc score.
			newDist < (distances at: neighbor) ifTrue: [
				distances at: neighbor put: newDist.
				predecessors at: neighbor put: aNode ] ] ]
]

{ #category : 'algorithms' }
GrGraph >> shortestDistanceFrom: sourceName to: targetName [

	| result distances target |
	result := self dijkstraFrom: sourceName.
	distances := result first.
	target := self nodeNamed: targetName.
	^ (distances at: target) = Float infinity
		  ifTrue: [ nil ]
		  ifFalse: [ distances at: target ]
]

{ #category : 'algorithms' }
GrGraph >> shortestPathFrom: sourceName to: targetName [

	| result distances predecessors target |
	result := self dijkstraFrom: sourceName.
	distances := result first.
	predecessors := result second.
	target := self nodeNamed: targetName.
	^ (distances at: target) = Float infinity
		  ifTrue: [ nil ]
		  ifFalse: [ self reconstructPathTo: target predecessors: predecessors ]
]
