/* _ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev
 * ScriptCommand<Data::ObjectEnableCollisions>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62415
 * Address: 0x002f0901  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62415
 * Status: analysis listing
 */

002f0900 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev>:
  2f0900:	b510      	push	{r4, lr}
  2f0902:	4b09      	ldr	r3, [pc, #36]	(2f0928 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev+0x28>)
  2f0904:	4a09      	ldr	r2, [pc, #36]	(2f092c <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev+0x2c>)
  2f0906:	1c04      	adds	r4, r0, #0
  2f0908:	447b      	add	r3, pc
  2f090a:	589a      	ldr	r2, [r3, r2]
  2f090c:	3208      	adds	r2, #8
  2f090e:	6002      	str	r2, [r0, #0]
  2f0910:	4a07      	ldr	r2, [pc, #28]	(2f0930 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev+0x30>)
  2f0912:	589a      	ldr	r2, [r3, r2]
  2f0914:	3208      	adds	r2, #8
  2f0916:	6082      	str	r2, [r0, #8]
  2f0918:	6940      	ldr	r0, [r0, #20]
  2f091a:	2800      	cmp	r0, #0
  2f091c:	d001      	beq.n	2f0922 <_ZN13ScriptCommandIN4Data22ObjectEnableCollisionsEED1Ev+0x22>
  2f091e:	f790 fd7b 	bl	281418 <_ZdaPv>
  2f0922:	1c20      	adds	r0, r4, #0
  2f0924:	bd10      	pop	{r4, pc}
  2f0926:	46c0      	nop			(mov r8, r8)
  2f0928:	0038327c 	.word	0x0038327c
  2f092c:	00001550 	.word	0x00001550
  2f0930:	000005d8 	.word	0x000005d8
