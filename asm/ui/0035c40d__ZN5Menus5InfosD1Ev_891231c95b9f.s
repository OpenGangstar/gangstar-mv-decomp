/* _ZN5Menus5InfosD1Ev
 * Menus::Infos::~Infos()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68112
 * Address: 0x0035c40d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68112
 * Status: analysis listing
 */

0035c40c <_ZN5Menus5InfosD1Ev>:
  35c40c:	b510      	push	{r4, lr}
  35c40e:	4b05      	ldr	r3, [pc, #20]	(35c424 <_ZN5Menus5InfosD1Ev+0x18>)
  35c410:	4a05      	ldr	r2, [pc, #20]	(35c428 <_ZN5Menus5InfosD1Ev+0x1c>)
  35c412:	1c04      	adds	r4, r0, #0
  35c414:	447b      	add	r3, pc
  35c416:	589a      	ldr	r2, [r3, r2]
  35c418:	3208      	adds	r2, #8
  35c41a:	6002      	str	r2, [r0, #0]
  35c41c:	f7ff feb8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c420:	1c20      	adds	r0, r4, #0
  35c422:	bd10      	pop	{r4, pc}
  35c424:	00317770 	.word	0x00317770
  35c428:	000032c4 	.word	0x000032c4
