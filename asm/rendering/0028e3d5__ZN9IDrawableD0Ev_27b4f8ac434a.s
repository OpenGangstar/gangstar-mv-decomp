/* _ZN9IDrawableD0Ev
 * IDrawable::~IDrawable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66742
 * Address: 0x0028e3d5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IDrawable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66742
 * Status: analysis listing
 */

0028e3d4 <_ZN9IDrawableD0Ev>:
  28e3d4:	b510      	push	{r4, lr}
  28e3d6:	4b05      	ldr	r3, [pc, #20]	(28e3ec <_ZN9IDrawableD0Ev+0x18>)
  28e3d8:	4a05      	ldr	r2, [pc, #20]	(28e3f0 <_ZN9IDrawableD0Ev+0x1c>)
  28e3da:	1c04      	adds	r4, r0, #0
  28e3dc:	447b      	add	r3, pc
  28e3de:	589a      	ldr	r2, [r3, r2]
  28e3e0:	3208      	adds	r2, #8
  28e3e2:	6002      	str	r2, [r0, #0]
  28e3e4:	f7f3 f81e 	bl	281424 <_ZdlPv>
  28e3e8:	1c20      	adds	r0, r4, #0
  28e3ea:	bd10      	pop	{r4, pc}
  28e3ec:	003e57a8 	.word	0x003e57a8
  28e3f0:	00002420 	.word	0x00002420
