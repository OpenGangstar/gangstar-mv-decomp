/* _ZN12StoryManagerD2Ev
 * StoryManager::~StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66820
 * Address: 0x002cdf2d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66820
 * Status: analysis listing
 */

002cdf2c <_ZN12StoryManagerD2Ev>:
  2cdf2c:	b510      	push	{r4, lr}
  2cdf2e:	1c04      	adds	r4, r0, #0
  2cdf30:	6840      	ldr	r0, [r0, #4]
  2cdf32:	2800      	cmp	r0, #0
  2cdf34:	d002      	beq.n	2cdf3c <_ZN12StoryManagerD2Ev+0x10>
  2cdf36:	6803      	ldr	r3, [r0, #0]
  2cdf38:	685b      	ldr	r3, [r3, #4]
  2cdf3a:	4798      	blx	r3
  2cdf3c:	68a0      	ldr	r0, [r4, #8]
  2cdf3e:	2800      	cmp	r0, #0
  2cdf40:	d002      	beq.n	2cdf48 <_ZN12StoryManagerD2Ev+0x1c>
  2cdf42:	6803      	ldr	r3, [r0, #0]
  2cdf44:	685b      	ldr	r3, [r3, #4]
  2cdf46:	4798      	blx	r3
  2cdf48:	6a60      	ldr	r0, [r4, #36]
  2cdf4a:	2800      	cmp	r0, #0
  2cdf4c:	d002      	beq.n	2cdf54 <_ZN12StoryManagerD2Ev+0x28>
  2cdf4e:	2100      	movs	r1, #0
  2cdf50:	f7b3 fa32 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf54:	69a0      	ldr	r0, [r4, #24]
  2cdf56:	2800      	cmp	r0, #0
  2cdf58:	d002      	beq.n	2cdf60 <_ZN12StoryManagerD2Ev+0x34>
  2cdf5a:	2100      	movs	r1, #0
  2cdf5c:	f7b3 fa2c 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf60:	68e0      	ldr	r0, [r4, #12]
  2cdf62:	2800      	cmp	r0, #0
  2cdf64:	d002      	beq.n	2cdf6c <_ZN12StoryManagerD2Ev+0x40>
  2cdf66:	2100      	movs	r1, #0
  2cdf68:	f7b3 fa26 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf6c:	1c20      	adds	r0, r4, #0
  2cdf6e:	bd10      	pop	{r4, pc}
