/* _ZN4Data12PlayerSwitchD1Ev
 * Data::PlayerSwitch::~PlayerSwitch()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65492
 * Address: 0x002f0da5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerSwitch
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65492
 * Status: analysis listing
 */

002f0da4 <_ZN4Data12PlayerSwitchD1Ev>:
  2f0da4:	b510      	push	{r4, lr}
  2f0da6:	4b07      	ldr	r3, [pc, #28]	(2f0dc4 <_ZN4Data12PlayerSwitchD1Ev+0x20>)
  2f0da8:	4a07      	ldr	r2, [pc, #28]	(2f0dc8 <_ZN4Data12PlayerSwitchD1Ev+0x24>)
  2f0daa:	1c04      	adds	r4, r0, #0
  2f0dac:	447b      	add	r3, pc
  2f0dae:	589a      	ldr	r2, [r3, r2]
  2f0db0:	3208      	adds	r2, #8
  2f0db2:	6002      	str	r2, [r0, #0]
  2f0db4:	68c0      	ldr	r0, [r0, #12]
  2f0db6:	2800      	cmp	r0, #0
  2f0db8:	d001      	beq.n	2f0dbe <_ZN4Data12PlayerSwitchD1Ev+0x1a>
  2f0dba:	f790 fb2d 	bl	281418 <_ZdaPv>
  2f0dbe:	1c20      	adds	r0, r4, #0
  2f0dc0:	bd10      	pop	{r4, pc}
  2f0dc2:	46c0      	nop			(mov r8, r8)
  2f0dc4:	00382dd8 	.word	0x00382dd8
  2f0dc8:	000031f0 	.word	0x000031f0
