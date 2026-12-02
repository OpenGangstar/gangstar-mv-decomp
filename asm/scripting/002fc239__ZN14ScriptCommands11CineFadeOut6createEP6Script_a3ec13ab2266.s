/* _ZN14ScriptCommands11CineFadeOut6createEP6Script
 * ScriptCommands::CineFadeOut::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50836
 * Address: 0x002fc239  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50836
 * Status: analysis listing
 */

002fc238 <_ZN14ScriptCommands11CineFadeOut6createEP6Script>:
  2fc238:	b570      	push	{r4, r5, r6, lr}
  2fc23a:	4b08      	ldr	r3, [pc, #32]	(2fc25c <_ZN14ScriptCommands11CineFadeOut6createEP6Script+0x24>)
  2fc23c:	4908      	ldr	r1, [pc, #32]	(2fc260 <_ZN14ScriptCommands11CineFadeOut6createEP6Script+0x28>)
  2fc23e:	1c05      	adds	r5, r0, #0
  2fc240:	447b      	add	r3, pc
  2fc242:	1859      	adds	r1, r3, r1
  2fc244:	4a07      	ldr	r2, [pc, #28]	(2fc264 <_ZN14ScriptCommands11CineFadeOut6createEP6Script+0x2c>)
  2fc246:	2014      	movs	r0, #20
  2fc248:	2301      	movs	r3, #1
  2fc24a:	f785 f969 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc24e:	1c29      	adds	r1, r5, #0
  2fc250:	1c04      	adds	r4, r0, #0
  2fc252:	f7ed fd27 	bl	2e9ca4 <_ZN14ScriptCommands11CineFadeOutC1EP6Script>
  2fc256:	1c20      	adds	r0, r4, #0
  2fc258:	bd70      	pop	{r4, r5, r6, pc}
  2fc25a:	46c0      	nop			(mov r8, r8)
  2fc25c:	00377944 	.word	0x00377944
  2fc260:	fff48c28 	.word	0xfff48c28
  2fc264:	00000af7 	.word	0x00000af7
