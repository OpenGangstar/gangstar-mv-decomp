/* _ZN16DestructibleInfo3HitEv
 * DestructibleInfo::Hit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68684
 * Address: 0x002a675d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68684
 * Status: analysis listing
 */

002a675c <_ZN16DestructibleInfo3HitEv>:
  2a675c:	b510      	push	{r4, lr}
  2a675e:	4b0b      	ldr	r3, [pc, #44]	(2a678c <_ZN16DestructibleInfo3HitEv+0x30>)
  2a6760:	4a0b      	ldr	r2, [pc, #44]	(2a6790 <_ZN16DestructibleInfo3HitEv+0x34>)
  2a6762:	447b      	add	r3, pc
  2a6764:	589b      	ldr	r3, [r3, r2]
  2a6766:	681c      	ldr	r4, [r3, #0]
  2a6768:	2c00      	cmp	r4, #0
  2a676a:	d002      	beq.n	2a6772 <_ZN16DestructibleInfo3HitEv+0x16>
  2a676c:	6863      	ldr	r3, [r4, #4]
  2a676e:	3301      	adds	r3, #1
  2a6770:	6063      	str	r3, [r4, #4]
  2a6772:	6f22      	ldr	r2, [r4, #112]
  2a6774:	6a83      	ldr	r3, [r0, #40]
  2a6776:	4353      	muls	r3, r2
  2a6778:	68a2      	ldr	r2, [r4, #8]
  2a677a:	18d3      	adds	r3, r2, r3
  2a677c:	6ad8      	ldr	r0, [r3, #44]
  2a677e:	f7e8 fa1f 	bl	28ebc0 <_ZN11SSegmentExt3HitEv>
  2a6782:	1c20      	adds	r0, r4, #0
  2a6784:	f7db fcb2 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a6788:	bd10      	pop	{r4, pc}
  2a678a:	46c0      	nop			(mov r8, r8)
  2a678c:	003cd422 	.word	0x003cd422
  2a6790:	00000b24 	.word	0x00000b24
