/* _ZN14ScriptCommands15ObjectToProtectD1Ev
 * ScriptCommands::ObjectToProtect::~ObjectToProtect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51938
 * Address: 0x002f0801  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51938
 * Status: analysis listing
 */

002f0800 <_ZN14ScriptCommands15ObjectToProtectD1Ev>:
  2f0800:	b510      	push	{r4, lr}
  2f0802:	4b09      	ldr	r3, [pc, #36]	(2f0828 <_ZN14ScriptCommands15ObjectToProtectD1Ev+0x28>)
  2f0804:	4a09      	ldr	r2, [pc, #36]	(2f082c <_ZN14ScriptCommands15ObjectToProtectD1Ev+0x2c>)
  2f0806:	1c04      	adds	r4, r0, #0
  2f0808:	447b      	add	r3, pc
  2f080a:	589a      	ldr	r2, [r3, r2]
  2f080c:	3208      	adds	r2, #8
  2f080e:	6002      	str	r2, [r0, #0]
  2f0810:	4a07      	ldr	r2, [pc, #28]	(2f0830 <_ZN14ScriptCommands15ObjectToProtectD1Ev+0x30>)
  2f0812:	589a      	ldr	r2, [r3, r2]
  2f0814:	3208      	adds	r2, #8
  2f0816:	6082      	str	r2, [r0, #8]
  2f0818:	6980      	ldr	r0, [r0, #24]
  2f081a:	2800      	cmp	r0, #0
  2f081c:	d001      	beq.n	2f0822 <_ZN14ScriptCommands15ObjectToProtectD1Ev+0x22>
  2f081e:	f790 fdfb 	bl	281418 <_ZdaPv>
  2f0822:	1c20      	adds	r0, r4, #0
  2f0824:	bd10      	pop	{r4, pc}
  2f0826:	46c0      	nop			(mov r8, r8)
  2f0828:	0038337c 	.word	0x0038337c
  2f082c:	00001294 	.word	0x00001294
  2f0830:	00001a6c 	.word	0x00001a6c
