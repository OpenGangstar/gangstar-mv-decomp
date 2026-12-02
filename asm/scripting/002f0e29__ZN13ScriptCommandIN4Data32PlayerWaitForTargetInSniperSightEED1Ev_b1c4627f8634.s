/* _ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev
 * ScriptCommand<Data::PlayerWaitForTargetInSniperSight>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69537
 * Address: 0x002f0e29  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69537
 * Status: analysis listing
 */

002f0e28 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev>:
  2f0e28:	b510      	push	{r4, lr}
  2f0e2a:	4b09      	ldr	r3, [pc, #36]	(2f0e50 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev+0x28>)
  2f0e2c:	4a09      	ldr	r2, [pc, #36]	(2f0e54 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev+0x2c>)
  2f0e2e:	1c04      	adds	r4, r0, #0
  2f0e30:	447b      	add	r3, pc
  2f0e32:	589a      	ldr	r2, [r3, r2]
  2f0e34:	3208      	adds	r2, #8
  2f0e36:	6002      	str	r2, [r0, #0]
  2f0e38:	4a07      	ldr	r2, [pc, #28]	(2f0e58 <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev+0x30>)
  2f0e3a:	589a      	ldr	r2, [r3, r2]
  2f0e3c:	3208      	adds	r2, #8
  2f0e3e:	6082      	str	r2, [r0, #8]
  2f0e40:	6940      	ldr	r0, [r0, #20]
  2f0e42:	2800      	cmp	r0, #0
  2f0e44:	d001      	beq.n	2f0e4a <_ZN13ScriptCommandIN4Data32PlayerWaitForTargetInSniperSightEED1Ev+0x22>
  2f0e46:	f790 fae7 	bl	281418 <_ZdaPv>
  2f0e4a:	1c20      	adds	r0, r4, #0
  2f0e4c:	bd10      	pop	{r4, pc}
  2f0e4e:	46c0      	nop			(mov r8, r8)
  2f0e50:	00382d54 	.word	0x00382d54
  2f0e54:	00000f20 	.word	0x00000f20
  2f0e58:	0000064c 	.word	0x0000064c
