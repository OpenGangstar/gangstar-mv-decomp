/* _ZN10SpawnPointD1Ev
 * SpawnPoint::~SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47058
 * Address: 0x0032bfe5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47058
 * Status: analysis listing
 */

0032bfe4 <_ZN10SpawnPointD1Ev>:
  32bfe4:	4b03      	ldr	r3, [pc, #12]	(32bff4 <_ZN10SpawnPointD1Ev+0x10>)
  32bfe6:	4a04      	ldr	r2, [pc, #16]	(32bff8 <_ZN10SpawnPointD1Ev+0x14>)
  32bfe8:	447b      	add	r3, pc
  32bfea:	589a      	ldr	r2, [r3, r2]
  32bfec:	3208      	adds	r2, #8
  32bfee:	6002      	str	r2, [r0, #0]
  32bff0:	4770      	bx	lr
  32bff2:	46c0      	nop			(mov r8, r8)
  32bff4:	00347b9c 	.word	0x00347b9c
  32bff8:	00002344 	.word	0x00002344
