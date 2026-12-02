/* _ZN12StoryManagerD1Ev
 * StoryManager::~StoryManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52073
 * Address: 0x002cdee9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52073
 * Status: analysis listing
 */

002cdee8 <_ZN12StoryManagerD1Ev>:
  2cdee8:	b510      	push	{r4, lr}
  2cdeea:	1c04      	adds	r4, r0, #0
  2cdeec:	6840      	ldr	r0, [r0, #4]
  2cdeee:	2800      	cmp	r0, #0
  2cdef0:	d002      	beq.n	2cdef8 <_ZN12StoryManagerD1Ev+0x10>
  2cdef2:	6803      	ldr	r3, [r0, #0]
  2cdef4:	685b      	ldr	r3, [r3, #4]
  2cdef6:	4798      	blx	r3
  2cdef8:	68a0      	ldr	r0, [r4, #8]
  2cdefa:	2800      	cmp	r0, #0
  2cdefc:	d002      	beq.n	2cdf04 <_ZN12StoryManagerD1Ev+0x1c>
  2cdefe:	6803      	ldr	r3, [r0, #0]
  2cdf00:	685b      	ldr	r3, [r3, #4]
  2cdf02:	4798      	blx	r3
  2cdf04:	6a60      	ldr	r0, [r4, #36]
  2cdf06:	2800      	cmp	r0, #0
  2cdf08:	d002      	beq.n	2cdf10 <_ZN12StoryManagerD1Ev+0x28>
  2cdf0a:	2100      	movs	r1, #0
  2cdf0c:	f7b3 fa54 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf10:	69a0      	ldr	r0, [r4, #24]
  2cdf12:	2800      	cmp	r0, #0
  2cdf14:	d002      	beq.n	2cdf1c <_ZN12StoryManagerD1Ev+0x34>
  2cdf16:	2100      	movs	r1, #0
  2cdf18:	f7b3 fa4e 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf1c:	68e0      	ldr	r0, [r4, #12]
  2cdf1e:	2800      	cmp	r0, #0
  2cdf20:	d002      	beq.n	2cdf28 <_ZN12StoryManagerD1Ev+0x40>
  2cdf22:	2100      	movs	r1, #0
  2cdf24:	f7b3 fa48 	bl	2813b8 <_Z10CustomFreePvi>
  2cdf28:	1c20      	adds	r0, r4, #0
  2cdf2a:	bd10      	pop	{r4, pc}
