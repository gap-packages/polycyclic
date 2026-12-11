gap> START_TEST( "properties.tst" );

# prep
gap> PropList := [
>   IsTorsionFree,
>   IsElementaryAbelian,
>   IsFreeAbelian,
>   IsAbelian,
>   IsAbelianByFinite,
>   IsCrystallographic,
>   IsBieberbachGroup,
>   IsNilpotentGroup,
>   IsNilpotentByFinite,
>   IsAlmostCrystallographic,
>   IsAlmostBieberbachGroup,
>   IsNilpotentByAbelian
> ];;
gap> CheckProps := { func, args... } ->
> List( PropList, p -> p( CallFuncList( func, args ) ) );;

# trivial group
gap> CheckProps( TrivialGroup, IsPcpGroup );
[ true, true, true, true, true, true, true, true, true, true, true, true ]
gap> CheckProps( TrivialGroup, IsPermGroup );
[ true, true, true, true, true, true, true, true, true, true, true, true ]

# finite abelian groups
gap> CheckProps( AbelianPcpGroup, [ 2, 2 ] );
[ false, true, false, true, true, false, false, true, true, false, false, true ]
gap> CheckProps( AbelianPcpGroup, [ 4, 2 ] );
[ false, false, false, true, true, false, false, true, true, false, false, true ]

# free abelian group
gap> CheckProps( AbelianPcpGroup, 2 );
[ true, false, true, true, true, true, true, true, true, true, true, true ]

# infinite non-free abelian group
gap> CheckProps( AbelianPcpGroup, [ 0, 2 ] );
[ false, false, false, true, true, false, false, true, true, false, false, true ]

# infinite dihedral group
gap> CheckProps( DihedralPcpGroup, infinity );
[ false, false, false, false, true, true, false, false, true, true, false, true ]

# Klein bottle group
gap> CheckProps( ExamplesOfSomePcpGroups, 3 );
[ true, false, false, false, true, true, true, false, true, true, true, true ]

# Heisenberg group
gap> CheckProps( HeisenbergPcpGroup, 1 );
[ true, false, false, false, false, false, false, true, true, true, true, true ]

#
gap> CheckProps( ExamplesOfSomePcpGroups, 5 );
[ true, false, false, false, false, false, false, false, true, true, true, true ]

#
gap> CheckProps( ExamplesOfSomePcpGroups, 6 );
[ true, false, false, false, false, false, false, false, false, false, false, true ]

#
gap> CheckProps( ExamplesOfSomePcpGroups, 8 );
[ true, false, false, false, false, false, false, false, true, true, true, true ]

#
gap> CheckProps( ExamplesOfSomePcpGroups, 10 );
[ true, false, false, false, false, false, false, false, false, false, false, false ]

# free nilpotent group
gap> CheckProps( ExamplesOfSomePcpGroups, 11 );
[ true, false, false, false, false, false, false, true, true, true, true, true ]

# quaternion group
gap> CheckProps( QuaternionGroup, IsPcpGroup, 8 );
[ false, false, false, false, true, false, false, true, true, false, false, true ]

# symmetric group
gap> CheckProps( SymmetricGroup, IsPcpGroup, 4 );
[ false, false, false, false, true, false, false, false, true, false, false, false ]
gap> CheckProps( SymmetricGroup, IsPermGroup, 3 );
[ false, false, false, false, true, false, false, false, true, false, false, true ]

#
gap> A := AbelianPcpGroup( [ 2 ] );;
gap> D := DihedralPcpGroup( infinity );;
gap> CheckProps( DirectProduct, A, D );
[ false, false, false, false, true, false, false, false, true, false, false, true ]

#
gap> STOP_TEST( "properties.tst" );
