/* _ZN4Data15ObjectToProtectD1Ev
 * Data::ObjectToProtect::~ObjectToProtect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47808
 * Address: 0x002f087d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToProtect
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47808
 * Status: analysis listing
 */

002f087c <_ZN4Data15ObjectToProtectD1Ev>:
  2f087c:	b510      	push	{r4, lr}
  2f087e:	4b07      	ldr	r3, [pc, #28]	(2f089c <_ZN4Data15ObjectToProtectD1Ev+0x20>)
  2f0880:	4a07      	ldr	r2, [pc, #28]	(2f08a0 <_ZN4Data15ObjectToProtectD1Ev+0x24>)
  2f0882:	1c04      	adds	r4, r0, #0
  2f0884:	447b      	add	r3, pc
  2f0886:	589a      	ldr	r2, [r3, r2]
  2f0888:	3208      	adds	r2, #8
  2f088a:	6002      	str	r2, [r0, #0]
  2f088c:	6900      	ldr	r0, [r0, #16]
  2f088e:	2800      	cmp	r0, #0
  2f0890:	d001      	beq.n	2f0896 <_ZN4Data15ObjectToProtectD1Ev+0x1a>
  2f0892:	f790 fdc1 	bl	281418 <_ZdaPv>
  2f0896:	1c20      	adds	r0, r4, #0
  2f0898:	bd10      	pop	{r4, pc}
  2f089a:	46c0      	nop			(mov r8, r8)
  2f089c:	00383300 	.word	0x00383300
  2f08a0:	00001a6c 	.word	0x00001a6c
