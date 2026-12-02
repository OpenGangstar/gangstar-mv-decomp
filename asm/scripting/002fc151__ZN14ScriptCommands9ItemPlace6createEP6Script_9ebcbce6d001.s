/* _ZN14ScriptCommands9ItemPlace6createEP6Script
 * ScriptCommands::ItemPlace::create(Script*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59563
 * Address: 0x002fc151  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59563
 * Status: analysis listing
 */

002fc150 <_ZN14ScriptCommands9ItemPlace6createEP6Script>:
  2fc150:	b570      	push	{r4, r5, r6, lr}
  2fc152:	4b08      	ldr	r3, [pc, #32]	(2fc174 <_ZN14ScriptCommands9ItemPlace6createEP6Script+0x24>)
  2fc154:	4908      	ldr	r1, [pc, #32]	(2fc178 <_ZN14ScriptCommands9ItemPlace6createEP6Script+0x28>)
  2fc156:	22c6      	movs	r2, #198
  2fc158:	447b      	add	r3, pc
  2fc15a:	1c05      	adds	r5, r0, #0
  2fc15c:	1859      	adds	r1, r3, r1
  2fc15e:	0112      	lsls	r2, r2, #4
  2fc160:	201c      	movs	r0, #28
  2fc162:	2301      	movs	r3, #1
  2fc164:	f785 f9dc 	bl	281520 <_Z11CustomAllocjPKcii>
  2fc168:	1c29      	adds	r1, r5, #0
  2fc16a:	1c04      	adds	r4, r0, #0
  2fc16c:	f7ed fe64 	bl	2e9e38 <_ZN14ScriptCommands9ItemPlaceC1EP6Script>
  2fc170:	1c20      	adds	r0, r4, #0
  2fc172:	bd70      	pop	{r4, r5, r6, pc}
  2fc174:	00377a2c 	.word	0x00377a2c
  2fc178:	fff48c28 	.word	0xfff48c28
