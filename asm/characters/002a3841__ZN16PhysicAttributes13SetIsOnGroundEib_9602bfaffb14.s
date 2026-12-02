/* _ZN16PhysicAttributes13SetIsOnGroundEib
 * PhysicAttributes::SetIsOnGround(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57186
 * Address: 0x002a3841  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57186
 * Status: analysis listing
 */

002a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>:
  2a3840:	b530      	push	{r4, r5, lr}
  2a3842:	23d0      	movs	r3, #208
  2a3844:	4359      	muls	r1, r3
  2a3846:	6b03      	ldr	r3, [r0, #48]
  2a3848:	248c      	movs	r4, #140
  2a384a:	185b      	adds	r3, r3, r1
  2a384c:	5d1d      	ldrb	r5, [r3, r4]
  2a384e:	248d      	movs	r4, #141
  2a3850:	551d      	strb	r5, [r3, r4]
  2a3852:	6b03      	ldr	r3, [r0, #48]
  2a3854:	1859      	adds	r1, r3, r1
  2a3856:	318c      	adds	r1, #140
  2a3858:	700a      	strb	r2, [r1, #0]
  2a385a:	bd30      	pop	{r4, r5, pc}
