/* _ZN16DestructibleInfo4InitEv
 * DestructibleInfo::Init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58689
 * Address: 0x002a34d5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58689
 * Status: analysis listing
 */

002a34d4 <_ZN16DestructibleInfo4InitEv>:
  2a34d4:	2201      	movs	r2, #1
  2a34d6:	4252      	negs	r2, r2
  2a34d8:	6282      	str	r2, [r0, #40]
  2a34da:	4a03      	ldr	r2, [pc, #12]	(2a34e8 <_ZN16DestructibleInfo4InitEv+0x14>)
  2a34dc:	2300      	movs	r3, #0
  2a34de:	6003      	str	r3, [r0, #0]
  2a34e0:	6043      	str	r3, [r0, #4]
  2a34e2:	5083      	str	r3, [r0, r2]
  2a34e4:	4770      	bx	lr
  2a34e6:	46c0      	nop			(mov r8, r8)
  2a34e8:	0000098c 	.word	0x0000098c
