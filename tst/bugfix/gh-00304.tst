gap> START_TEST( "gh-00304.tst" );

#
# Fix a bug in AffineActionAsTensor
# <https://github.com/gap-packages/polycyclic/issues/304>
#
gap> A := AbelianPcpGroup( 1 );;
gap> M := [ [ 1, 0, 0 ], [ 3, 1, 0 ], [ 9, 3, 1 ] ];;
gap> G := SplitExtensionPcpGroup( A, [ M ] );;
gap> H := Subgroup( G, [ G.2 * G.4 ^-1, G.3 ] );;
gap> H = H ^ G.1;
false
gap> G.1 in Normaliser( G, H );
false
gap> B := [ [ 1, 0, -1 ], [ 0, 1, 0 ] ];;
gap> A.1 in NormalizerIntegralAction( A, [ M ], B );
false
gap> ConjugacyIntegralAction( A, [ M ], B, B * M );
rec( prei := g1, stab := Pcp-group with orders [  ] )

#
gap> STOP_TEST( "gh-00304.tst" );
