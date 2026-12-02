/* _ZN14ScriptCommands16ScriptRewindStop6createEP6Script
 * ScriptCommands::ScriptRewindStop::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47368
 * Address: 0x002fbb2d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47368
 * Status: analysis listing
 */

002fbb2c <_ZN14ScriptCommands16ScriptRewindStop6createEP6Script>:
  2fbb2c:	b570      	push	{r4, r5, r6, lr}
  2fbb2e:	4b08      	ldr	r3, [pc, #32]	(2fbb50 <_ZN14ScriptCommands16ScriptRewindStop6createEP6Script+0x24>)
  2fbb30:	4908      	ldr	r1, [pc, #32]	(2fbb54 <_ZN14ScriptCommands16ScriptRewindStop6createEP6Script+0x28>)
  2fbb32:	2281      	movs	r2, #129
  2fbb34:	447b      	add	r3, pc
  2fbb36:	1c05      	adds	r5, r0, #0
  2fbb38:	1859      	adds	r1, r3, r1
  2fbb3a:	0152      	lsls	r2, r2, #5
  2fbb3c:	2010      	movs	r0, #16
  2fbb3e:	2301      	movs	r3, #1
  2fbb40:	f785 fcee 	bl	281520 <_Z11CustomAllocjPKcii>
  2fbb44:	1c29      	adds	r1, r5, #0
  2fbb46:	1c04      	adds	r4, r0, #0
  2fbb48:	f7ee fe32 	bl	2ea7b0 <_ZN14ScriptCommands16ScriptRewindStopC1EP6Script>
  2fbb4c:	1c20      	adds	r0, r4, #0
  2fbb4e:	bd70      	pop	{r4, r5, r6, pc}
  2fbb50:	00378050 	.word	0x00378050
  2fbb54:	fff48c28 	.word	0xfff48c28
