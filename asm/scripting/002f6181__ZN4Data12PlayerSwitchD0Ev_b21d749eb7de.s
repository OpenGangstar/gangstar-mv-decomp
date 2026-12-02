/* _ZN4Data12PlayerSwitchD0Ev
 * Data::PlayerSwitch::~PlayerSwitch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46762
 * Address: 0x002f6181  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerSwitch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46762
 * Status: analysis listing
 */

002f6180 <_ZN4Data12PlayerSwitchD0Ev>:
  2f6180:	b510      	push	{r4, lr}
  2f6182:	4b08      	ldr	r3, [pc, #32]	(2f61a4 <_ZN4Data12PlayerSwitchD0Ev+0x24>)
  2f6184:	4a08      	ldr	r2, [pc, #32]	(2f61a8 <_ZN4Data12PlayerSwitchD0Ev+0x28>)
  2f6186:	1c04      	adds	r4, r0, #0
  2f6188:	447b      	add	r3, pc
  2f618a:	589a      	ldr	r2, [r3, r2]
  2f618c:	3208      	adds	r2, #8
  2f618e:	6002      	str	r2, [r0, #0]
  2f6190:	68c0      	ldr	r0, [r0, #12]
  2f6192:	2800      	cmp	r0, #0
  2f6194:	d001      	beq.n	2f619a <_ZN4Data12PlayerSwitchD0Ev+0x1a>
  2f6196:	f78b f93f 	bl	281418 <_ZdaPv>
  2f619a:	1c20      	adds	r0, r4, #0
  2f619c:	f78b f942 	bl	281424 <_ZdlPv>
  2f61a0:	1c20      	adds	r0, r4, #0
  2f61a2:	bd10      	pop	{r4, pc}
  2f61a4:	0037d9fc 	.word	0x0037d9fc
  2f61a8:	000031f0 	.word	0x000031f0
