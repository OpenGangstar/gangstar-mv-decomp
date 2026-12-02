/* _ZN4Data9IBehaviorD0Ev
 * Data::IBehavior::~IBehavior()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60465
 * Address: 0x002c99f1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:IBehavior:Data::IBehavior
 * Source file candidate: BehaviorManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60465
 * Status: analysis listing
 */

002c99f0 <_ZN4Data9IBehaviorD0Ev>:
  2c99f0:	b510      	push	{r4, lr}
  2c99f2:	4b08      	ldr	r3, [pc, #32]	(2c9a14 <_ZN4Data9IBehaviorD0Ev+0x24>)
  2c99f4:	4a08      	ldr	r2, [pc, #32]	(2c9a18 <_ZN4Data9IBehaviorD0Ev+0x28>)
  2c99f6:	1c04      	adds	r4, r0, #0
  2c99f8:	447b      	add	r3, pc
  2c99fa:	589a      	ldr	r2, [r3, r2]
  2c99fc:	3208      	adds	r2, #8
  2c99fe:	6002      	str	r2, [r0, #0]
  2c9a00:	68c0      	ldr	r0, [r0, #12]
  2c9a02:	2800      	cmp	r0, #0
  2c9a04:	d001      	beq.n	2c9a0a <_ZN4Data9IBehaviorD0Ev+0x1a>
  2c9a06:	f7b7 fd07 	bl	281418 <_ZdaPv>
  2c9a0a:	1c20      	adds	r0, r4, #0
  2c9a0c:	f7b7 fd0a 	bl	281424 <_ZdlPv>
  2c9a10:	1c20      	adds	r0, r4, #0
  2c9a12:	bd10      	pop	{r4, pc}
  2c9a14:	003aa18c 	.word	0x003aa18c
  2c9a18:	0000191c 	.word	0x0000191c
