/* _ZN14ScriptCommands12HudHighlight6createEP6Script
 * ScriptCommands::HudHighlight::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51412
 * Address: 0x002fc17d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51412
 * Status: analysis listing
 */

002fc17c <_ZN14ScriptCommands12HudHighlight6createEP6Script>:
  2fc17c:	b570      	push	{r4, r5, r6, lr}
  2fc17e:	4b08      	ldr	r3, [pc, #32]	(2fc1a0 <_ZN14ScriptCommands12HudHighlight6createEP6Script+0x24>)
  2fc180:	4908      	ldr	r1, [pc, #32]	(2fc1a4 <_ZN14ScriptCommands12HudHighlight6createEP6Script+0x28>)
  2fc182:	1c05      	adds	r5, r0, #0
  2fc184:	447b      	add	r3, pc
  2fc186:	1859      	adds	r1, r3, r1
  2fc188:	4a07      	ldr	r2, [pc, #28]	(2fc1a8 <_ZN14ScriptCommands12HudHighlight6createEP6Script+0x2c>)
  2fc18a:	2014      	movs	r0, #20
  2fc18c:	2301      	movs	r3, #1
  2fc18e:	f785 f9c7 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc192:	1c29      	adds	r1, r5, #0
  2fc194:	1c04      	adds	r4, r0, #0
  2fc196:	f7ed fe27 	bl	2e9de8 <_ZN14ScriptCommands12HudHighlightC1EP6Script>
  2fc19a:	1c20      	adds	r0, r4, #0
  2fc19c:	bd70      	pop	{r4, r5, r6, pc}
  2fc19e:	46c0      	nop			(mov r8, r8)
  2fc1a0:	00377a00 	.word	0x00377a00
  2fc1a4:	fff48c28 	.word	0xfff48c28
  2fc1a8:	00000c42 	.word	0x00000c42
