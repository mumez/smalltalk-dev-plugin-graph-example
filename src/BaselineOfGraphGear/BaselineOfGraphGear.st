Class {
	#name : 'BaselineOfGraphGear',
	#superclass : 'BaselineOf',
	#category : 'BaselineOfGraphGear'
}

{ #category : 'baselines' }
BaselineOfGraphGear >> baseline: spec [

	<baseline>
	spec for: #common do: [
		spec
			package: 'GraphGear';
			package: 'GraphGear-Tests' with: [ spec requires: #( 'GraphGear' ) ] ]
]
