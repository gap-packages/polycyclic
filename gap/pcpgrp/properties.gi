#############################################################################
##
##  Further group properties
##

InstallMethod( IsAbelianByFinite, "for pcp groups", [IsPcpGroup],
    G -> IsNilpotentByFinite(G) and
         IsFinite( DerivedSubgroup( FittingSubgroup(G) ) ) );

InstallMethod( IsCrystallographic, "for pcp groups", [IsPcpGroup],
    G -> IsAbelianByFinite(G) and IsTrivial( NormalTorsionSubgroup(G) ) );

InstallMethod( IsBieberbachGroup, "for pcp groups", [IsPcpGroup],
    G -> IsTorsionFree(G) and IsAbelianByFinite(G) );

InstallMethod( IsAlmostCrystallographic, "for pcp groups", [IsPcpGroup],
    G -> IsNilpotentByFinite(G) and IsTrivial( NormalTorsionSubgroup(G) ) );

InstallMethod( IsAlmostBieberbachGroup, "for pcp groups", [IsPcpGroup],
    G -> IsTorsionFree(G) and IsNilpotentByFinite(G) );

InstallMethod( IsNilpotentByAbelian, "for groups", [IsGroup],
    G -> IsNilpotentGroup( DerivedSubgroup(G) ) );

InstallMethod( IsCrystallographic, "for finite groups",
    [IsGroup and IsFinite], IsTrivial );
InstallMethod( IsBieberbachGroup, "for finite groups",
    [IsGroup and IsFinite], IsTrivial );
InstallMethod( IsAlmostCrystallographic, "for finite groups",
    [IsGroup and IsFinite], IsTrivial );
InstallMethod( IsAlmostBieberbachGroup, "for finite groups",
    [IsGroup and IsFinite], IsTrivial );
