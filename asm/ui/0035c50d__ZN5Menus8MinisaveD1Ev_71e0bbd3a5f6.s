/* _ZN5Menus8MinisaveD1Ev
 * Menus::Minisave::~Minisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49700
 * Address: 0x0035c50d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49700
 * Status: analysis listing
 */

0035c50c <_ZN5Menus8MinisaveD1Ev>:
  35c50c:	b510      	push	{r4, lr}
  35c50e:	4b05      	ldr	r3, [pc, #20]	(35c524 <_ZN5Menus8MinisaveD1Ev+0x18>)
  35c510:	4a05      	ldr	r2, [pc, #20]	(35c528 <_ZN5Menus8MinisaveD1Ev+0x1c>)
  35c512:	1c04      	adds	r4, r0, #0
  35c514:	447b      	add	r3, pc
  35c516:	589a      	ldr	r2, [r3, r2]
  35c518:	3208      	adds	r2, #8
  35c51a:	6002      	str	r2, [r0, #0]
  35c51c:	f7ff fe38 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c520:	1c20      	adds	r0, r4, #0
  35c522:	bd10      	pop	{r4, pc}
  35c524:	00317670 	.word	0x00317670
  35c528:	000020dc 	.word	0x000020dc
