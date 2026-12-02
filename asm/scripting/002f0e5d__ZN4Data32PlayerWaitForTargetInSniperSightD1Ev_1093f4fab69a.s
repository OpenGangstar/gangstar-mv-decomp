/* _ZN4Data32PlayerWaitForTargetInSniperSightD1Ev
 * Data::PlayerWaitForTargetInSniperSight::~PlayerWaitForTargetInSniperSight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51401
 * Address: 0x002f0e5d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PlayerWaitForTargetInSniperSight
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51401
 * Status: analysis listing
 */

002f0e5c <_ZN4Data32PlayerWaitForTargetInSniperSightD1Ev>:
  2f0e5c:	b510      	push	{r4, lr}
  2f0e5e:	4b07      	ldr	r3, [pc, #28]	(2f0e7c <_ZN4Data32PlayerWaitForTargetInSniperSightD1Ev+0x20>)
  2f0e60:	4a07      	ldr	r2, [pc, #28]	(2f0e80 <_ZN4Data32PlayerWaitForTargetInSniperSightD1Ev+0x24>)
  2f0e62:	1c04      	adds	r4, r0, #0
  2f0e64:	447b      	add	r3, pc
  2f0e66:	589a      	ldr	r2, [r3, r2]
  2f0e68:	3208      	adds	r2, #8
  2f0e6a:	6002      	str	r2, [r0, #0]
  2f0e6c:	68c0      	ldr	r0, [r0, #12]
  2f0e6e:	2800      	cmp	r0, #0
  2f0e70:	d001      	beq.n	2f0e76 <_ZN4Data32PlayerWaitForTargetInSniperSightD1Ev+0x1a>
  2f0e72:	f790 fad1 	bl	281418 <_ZdaPv>
  2f0e76:	1c20      	adds	r0, r4, #0
  2f0e78:	bd10      	pop	{r4, pc}
  2f0e7a:	46c0      	nop			(mov r8, r8)
  2f0e7c:	00382d20 	.word	0x00382d20
  2f0e80:	0000064c 	.word	0x0000064c
