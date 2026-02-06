"
I represent a named node (vertex) in a directed graph.

Responsibility:
- I know my name, which uniquely identifies me within a GrGraph.
- I maintain an ordered collection of my outgoing arcs.
- I allow arcs to be attached to me so the graph can be built incrementally.

Collaborators:
- GrArc: I hold outgoing GrArc instances. Each arc knows its target node and weight.
- GrGraph: I am created and managed by a GrGraph, which looks me up by name.

Public API and Key Messages:
- GrNode class>>#named: aString - Creates a new node with the given name.
- #addArc: aGrArc - Registers an outgoing arc from me.
- #outgoingArcs - Returns the collection of my outgoing arcs.
- #name - Returns my name string.

Internal Representation:
- name <String> - The unique identifier for this node within its graph.
- outgoingArcs <OrderedCollection of GrArc> - Directed arcs leaving this node.
"
Class {
	#name : 'GrNode',
	#superclass : 'Object',
	#instVars : [
		'name',
		'outgoingArcs'
	],
	#category : 'GraphGear'
}

{ #category : 'instance creation' }
GrNode class >> named: aString [

	^ self new
		  name: aString;
		  yourself
]

{ #category : 'adding' }
GrNode >> addArc: aGrArc [

	outgoingArcs add: aGrArc
]

{ #category : 'initialization' }
GrNode >> initialize [

	super initialize.
	outgoingArcs := OrderedCollection new
]

{ #category : 'accessing' }
GrNode >> name [

	^ name
]

{ #category : 'accessing' }
GrNode >> name: aString [

	name := aString
]

{ #category : 'accessing' }
GrNode >> outgoingArcs [

	^ outgoingArcs
]

{ #category : 'printing' }
GrNode >> printOn: aStream [

	aStream
		nextPutAll: 'Node(';
		nextPutAll: name;
		nextPut: $)
]
