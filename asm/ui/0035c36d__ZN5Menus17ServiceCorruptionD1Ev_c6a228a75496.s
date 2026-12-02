/* _ZN5Menus17ServiceCorruptionD1Ev
 * Menus::ServiceCorruption::~ServiceCorruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58449
 * Address: 0x0035c36d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58449
 * Status: analysis listing
 */

0035c36c <_ZN5Menus17ServiceCorruptionD1Ev>:
  35c36c:	b510      	push	{r4, lr}
  35c36e:	4b05      	ldr	r3, [pc, #20]	(35c384 <_ZN5Menus17ServiceCorruptionD1Ev+0x18>)
  35c370:	4a05      	ldr	r2, [pc, #20]	(35c388 <_ZN5Menus17ServiceCorruptionD1Ev+0x1c>)
  35c372:	1c04      	adds	r4, r0, #0
  35c374:	447b      	add	r3, pc
  35c376:	589a      	ldr	r2, [r3, r2]
  35c378:	3208      	adds	r2, #8
  35c37a:	6002      	str	r2, [r0, #0]
  35c37c:	f7ff ff08 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c380:	1c20      	adds	r0, r4, #0
  35c382:	bd10      	pop	{r4, pc}
  35c384:	00317810 	.word	0x00317810
  35c388:	000032c4 	.word	0x000032c4
