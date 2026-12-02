/* _ZN10SpawnPointD2Ev
 * SpawnPoint::~SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65358
 * Address: 0x0032bfcd  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65358
 * Status: analysis listing
 */

0032bfcc <_ZN10SpawnPointD2Ev>:
  32bfcc:	4b03      	ldr	r3, [pc, #12]	(32bfdc <_ZN10SpawnPointD2Ev+0x10>)
  32bfce:	4a04      	ldr	r2, [pc, #16]	(32bfe0 <_ZN10SpawnPointD2Ev+0x14>)
  32bfd0:	447b      	add	r3, pc
  32bfd2:	589a      	ldr	r2, [r3, r2]
  32bfd4:	3208      	adds	r2, #8
  32bfd6:	6002      	str	r2, [r0, #0]
  32bfd8:	4770      	bx	lr
  32bfda:	46c0      	nop			(mov r8, r8)
  32bfdc:	00347bb4 	.word	0x00347bb4
  32bfe0:	00002344 	.word	0x00002344
