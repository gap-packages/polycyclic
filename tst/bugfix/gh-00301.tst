gap> START_TEST( "gh-00301.tst" );

#
# Fix AsList for trivial PcpGroups
# <https://github.com/gap-packages/polycyclic/issues/301>
#
gap> T := TrivialGroup( IsPcpGroup );;
gap> AsList( T );
[ id ]

#
gap> STOP_TEST( "gh-00301.tst" );
