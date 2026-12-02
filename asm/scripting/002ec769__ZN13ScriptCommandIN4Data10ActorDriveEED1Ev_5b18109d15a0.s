/* _ZN13ScriptCommandIN4Data10ActorDriveEED1Ev
 * ScriptCommand<Data::ActorDrive>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56685
 * Address: 0x002ec769  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56685
 * Status: analysis listing
 */

002ec768 <_ZN13ScriptCommandIN4Data10ActorDriveEED1Ev>:
  2ec768:	b510      	push	{r4, lr}
  2ec76a:	4b09      	ldr	r3, [pc, #36]	(2ec790 <_ZN13ScriptCommandIN4Data10ActorDriveEED1Ev+0x28>)
  2ec76c:	4a09      	ldr	r2, [pc, #36]	(2ec794 <_ZN13ScriptCommandIN4Data10ActorDriveEED1Ev+0x2c>)
  2ec76e:	1c04      	adds	r4, r0, #0
  2ec770:	447b      	add	r3, pc
  2ec772:	589a      	ldr	r2, [r3, r2]
  2ec774:	3208      	adds	r2, #8
  2ec776:	6002      	str	r2, [r0, #0]
  2ec778:	4a07      	ldr	r2, [pc, #28]	(2ec798 <_ZN13ScriptCommandIN4Data10ActorDriveEED1Ev+0x30>)
  2ec77a:	589a      	ldr	r2, [r3, r2]
  2ec77c:	3208      	adds	r2, #8
  2ec77e:	6082      	str	r2, [r0, #8]
  2ec780:	6940      	ldr	r0, [r0, #20]
  2ec782:	2800      	cmp	r0, #0
  2ec784:	d001      	beq.n	2ec78a <_ZN13ScriptCommandIN4Data10ActorDriveEED1Ev+0x22>
  2ec786:	f794 fe47 	bl	281418 <_ZdaPv>
  2ec78a:	1c20      	adds	r0, r4, #0
  2ec78c:	bd10      	pop	{r4, pc}
  2ec78e:	46c0      	nop			(mov r8, r8)
  2ec790:	00387414 	.word	0x00387414
  2ec794:	00003374 	.word	0x00003374
  2ec798:	00001cf0 	.word	0x00001cf0
