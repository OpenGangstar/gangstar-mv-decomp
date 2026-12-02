/* _ZNK7Vehicle9getHeightEv
 * Vehicle::getHeight() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66007
 * Address: 0x00335cb9  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66007
 * Status: analysis listing
 */

00335cb8 <_ZNK7Vehicle9getHeightEv>:
  335cb8:	b530      	push	{r4, r5, lr}
  335cba:	6803      	ldr	r3, [r0, #0]
  335cbc:	b085      	sub	sp, #20
  335cbe:	ad01      	add	r5, sp, #4
  335cc0:	1c04      	adds	r4, r0, #0
  335cc2:	1c21      	adds	r1, r4, #0
  335cc4:	1c28      	adds	r0, r5, #0
  335cc6:	6ddb      	ldr	r3, [r3, #92]
  335cc8:	4798      	blx	r3
  335cca:	239b      	movs	r3, #155
  335ccc:	009b      	lsls	r3, r3, #2
  335cce:	68a8      	ldr	r0, [r5, #8]
  335cd0:	58e1      	ldr	r1, [r4, r3]
  335cd2:	f748 ede8 	blx	27e8a4 <_stack+0x1fe8a4>
  335cd6:	b005      	add	sp, #20
  335cd8:	bd30      	pop	{r4, r5, pc}
