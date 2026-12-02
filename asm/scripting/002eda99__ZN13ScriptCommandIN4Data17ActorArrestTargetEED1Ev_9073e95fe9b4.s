/* _ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev
 * ScriptCommand<Data::ActorArrestTarget>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55619
 * Address: 0x002eda99  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55619
 * Status: analysis listing
 */

002eda98 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev>:
  2eda98:	b510      	push	{r4, lr}
  2eda9a:	4b09      	ldr	r3, [pc, #36]	(2edac0 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev+0x28>)
  2eda9c:	4a09      	ldr	r2, [pc, #36]	(2edac4 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev+0x2c>)
  2eda9e:	1c04      	adds	r4, r0, #0
  2edaa0:	447b      	add	r3, pc
  2edaa2:	589a      	ldr	r2, [r3, r2]
  2edaa4:	3208      	adds	r2, #8
  2edaa6:	6002      	str	r2, [r0, #0]
  2edaa8:	4a07      	ldr	r2, [pc, #28]	(2edac8 <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev+0x30>)
  2edaaa:	589a      	ldr	r2, [r3, r2]
  2edaac:	3208      	adds	r2, #8
  2edaae:	6082      	str	r2, [r0, #8]
  2edab0:	6940      	ldr	r0, [r0, #20]
  2edab2:	2800      	cmp	r0, #0
  2edab4:	d001      	beq.n	2edaba <_ZN13ScriptCommandIN4Data17ActorArrestTargetEED1Ev+0x22>
  2edab6:	f793 fcaf 	bl	281418 <_ZdaPv>
  2edaba:	1c20      	adds	r0, r4, #0
  2edabc:	bd10      	pop	{r4, pc}
  2edabe:	46c0      	nop			(mov r8, r8)
  2edac0:	003860e4 	.word	0x003860e4
  2edac4:	00002688 	.word	0x00002688
  2edac8:	00001ae0 	.word	0x00001ae0
