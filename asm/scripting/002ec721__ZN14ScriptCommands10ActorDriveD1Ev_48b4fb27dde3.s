/* _ZN14ScriptCommands10ActorDriveD1Ev
 * ScriptCommands::ActorDrive::~ActorDrive()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53330
 * Address: 0x002ec721  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53330
 * Status: analysis listing
 */

002ec720 <_ZN14ScriptCommands10ActorDriveD1Ev>:
  2ec720:	b510      	push	{r4, lr}
  2ec722:	4b09      	ldr	r3, [pc, #36]	(2ec748 <_ZN14ScriptCommands10ActorDriveD1Ev+0x28>)
  2ec724:	4a09      	ldr	r2, [pc, #36]	(2ec74c <_ZN14ScriptCommands10ActorDriveD1Ev+0x2c>)
  2ec726:	1c04      	adds	r4, r0, #0
  2ec728:	447b      	add	r3, pc
  2ec72a:	589a      	ldr	r2, [r3, r2]
  2ec72c:	3208      	adds	r2, #8
  2ec72e:	6002      	str	r2, [r0, #0]
  2ec730:	4a07      	ldr	r2, [pc, #28]	(2ec750 <_ZN14ScriptCommands10ActorDriveD1Ev+0x30>)
  2ec732:	589a      	ldr	r2, [r3, r2]
  2ec734:	3208      	adds	r2, #8
  2ec736:	6082      	str	r2, [r0, #8]
  2ec738:	6940      	ldr	r0, [r0, #20]
  2ec73a:	2800      	cmp	r0, #0
  2ec73c:	d001      	beq.n	2ec742 <_ZN14ScriptCommands10ActorDriveD1Ev+0x22>
  2ec73e:	f794 fe6b 	bl	281418 <_ZdaPv>
  2ec742:	1c20      	adds	r0, r4, #0
  2ec744:	bd10      	pop	{r4, pc}
  2ec746:	46c0      	nop			(mov r8, r8)
  2ec748:	0038745c 	.word	0x0038745c
  2ec74c:	00003374 	.word	0x00003374
  2ec750:	00001cf0 	.word	0x00001cf0
