/* _ZNK9SpawnZone9IsVisibleEv
 * SpawnZone::IsVisible() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56129
 * Address: 0x0032c3e5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56129
 * Status: analysis listing
 */

0032c3e4 <_ZNK9SpawnZone9IsVisibleEv>:
  32c3e4:	b510      	push	{r4, lr}
  32c3e6:	4b08      	ldr	r3, [pc, #32]	(32c408 <_ZNK9SpawnZone9IsVisibleEv+0x24>)
  32c3e8:	6c81      	ldr	r1, [r0, #72]
  32c3ea:	1c02      	adds	r2, r0, #0
  32c3ec:	4807      	ldr	r0, [pc, #28]	(32c40c <_ZNK9SpawnZone9IsVisibleEv+0x28>)
  32c3ee:	447b      	add	r3, pc
  32c3f0:	3230      	adds	r2, #48
  32c3f2:	581b      	ldr	r3, [r3, r0]
  32c3f4:	0108      	lsls	r0, r1, #4
  32c3f6:	0109      	lsls	r1, r1, #4
  32c3f8:	1818      	adds	r0, r3, r0
  32c3fa:	185b      	adds	r3, r3, r1
  32c3fc:	68c0      	ldr	r0, [r0, #12]
  32c3fe:	6859      	ldr	r1, [r3, #4]
  32c400:	f7ff ff78 	bl	32c2f4 <_Z9IntersectRKN6glitch4core8vector3dIfEEfRKNS0_8aabbox3dIfEE>
  32c404:	bd10      	pop	{r4, pc}
  32c406:	46c0      	nop			(mov r8, r8)
  32c408:	00347796 	.word	0x00347796
  32c40c:	000035a8 	.word	0x000035a8
