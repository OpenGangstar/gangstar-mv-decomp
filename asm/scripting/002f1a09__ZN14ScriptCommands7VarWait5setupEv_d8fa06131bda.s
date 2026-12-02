/* _ZN14ScriptCommands7VarWait5setupEv
 * ScriptCommands::VarWait::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72429
 * Address: 0x002f1a09  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72429
 * Status: analysis listing
 */

002f1a08 <_ZN14ScriptCommands7VarWait5setupEv>:
  2f1a08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f1a0a:	4647      	mov	r7, r8
  2f1a0c:	b480      	push	{r7}
  2f1a0e:	4d13      	ldr	r5, [pc, #76]	(2f1a5c <_ZN14ScriptCommands7VarWait5setupEv+0x54>)
  2f1a10:	4f13      	ldr	r7, [pc, #76]	(2f1a60 <_ZN14ScriptCommands7VarWait5setupEv+0x58>)
  2f1a12:	447d      	add	r5, pc
  2f1a14:	59eb      	ldr	r3, [r5, r7]
  2f1a16:	685a      	ldr	r2, [r3, #4]
  2f1a18:	681b      	ldr	r3, [r3, #0]
  2f1a1a:	1ad3      	subs	r3, r2, r3
  2f1a1c:	109b      	asrs	r3, r3, #2
  2f1a1e:	2b00      	cmp	r3, #0
  2f1a20:	d019      	beq.n	2f1a56 <_ZN14ScriptCommands7VarWait5setupEv+0x4e>
  2f1a22:	4910      	ldr	r1, [pc, #64]	(2f1a64 <_ZN14ScriptCommands7VarWait5setupEv+0x5c>)
  2f1a24:	2600      	movs	r6, #0
  2f1a26:	2400      	movs	r4, #0
  2f1a28:	4688      	mov	r8, r1
  2f1a2a:	f017 f9ad 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f1a2e:	59eb      	ldr	r3, [r5, r7]
  2f1a30:	00b6      	lsls	r6, r6, #2
  2f1a32:	4641      	mov	r1, r8
  2f1a34:	681a      	ldr	r2, [r3, #0]
  2f1a36:	3401      	adds	r4, #1
  2f1a38:	5992      	ldr	r2, [r2, r6]
  2f1a3a:	32ee      	adds	r2, #238
  2f1a3c:	0092      	lsls	r2, r2, #2
  2f1a3e:	1880      	adds	r0, r0, r2
  2f1a40:	586a      	ldr	r2, [r5, r1]
  2f1a42:	6812      	ldr	r2, [r2, #0]
  2f1a44:	5992      	ldr	r2, [r2, r6]
  2f1a46:	1c26      	adds	r6, r4, #0
  2f1a48:	6042      	str	r2, [r0, #4]
  2f1a4a:	685a      	ldr	r2, [r3, #4]
  2f1a4c:	681b      	ldr	r3, [r3, #0]
  2f1a4e:	1ad3      	subs	r3, r2, r3
  2f1a50:	109b      	asrs	r3, r3, #2
  2f1a52:	42a3      	cmp	r3, r4
  2f1a54:	d8e9      	bhi.n	2f1a2a <_ZN14ScriptCommands7VarWait5setupEv+0x22>
  2f1a56:	bc04      	pop	{r2}
  2f1a58:	4690      	mov	r8, r2
  2f1a5a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f1a5c:	00382172 	.word	0x00382172
  2f1a60:	00002288 	.word	0x00002288
  2f1a64:	00001800 	.word	0x00001800
