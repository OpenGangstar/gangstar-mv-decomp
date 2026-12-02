/* _ZN14ScriptCommands10CineFadeIn6createEP6Script
 * ScriptCommands::CineFadeIn::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47799
 * Address: 0x002fc269  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47799
 * Status: analysis listing
 */

002fc268 <_ZN14ScriptCommands10CineFadeIn6createEP6Script>:
  2fc268:	b570      	push	{r4, r5, r6, lr}
  2fc26a:	4b08      	ldr	r3, [pc, #32]	(2fc28c <_ZN14ScriptCommands10CineFadeIn6createEP6Script+0x24>)
  2fc26c:	4908      	ldr	r1, [pc, #32]	(2fc290 <_ZN14ScriptCommands10CineFadeIn6createEP6Script+0x28>)
  2fc26e:	1c05      	adds	r5, r0, #0
  2fc270:	447b      	add	r3, pc
  2fc272:	1859      	adds	r1, r3, r1
  2fc274:	4a07      	ldr	r2, [pc, #28]	(2fc294 <_ZN14ScriptCommands10CineFadeIn6createEP6Script+0x2c>)
  2fc276:	2014      	movs	r0, #20
  2fc278:	2301      	movs	r3, #1
  2fc27a:	f785 f951 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc27e:	1c29      	adds	r1, r5, #0
  2fc280:	1c04      	adds	r4, r0, #0
  2fc282:	f7ed fce9 	bl	2e9c58 <_ZN14ScriptCommands10CineFadeInC1EP6Script>
  2fc286:	1c20      	adds	r0, r4, #0
  2fc288:	bd70      	pop	{r4, r5, r6, pc}
  2fc28a:	46c0      	nop			(mov r8, r8)
  2fc28c:	00377914 	.word	0x00377914
  2fc290:	fff48c28 	.word	0xfff48c28
  2fc294:	00000aae 	.word	0x00000aae
