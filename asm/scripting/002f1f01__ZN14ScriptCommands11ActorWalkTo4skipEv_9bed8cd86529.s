/* _ZN14ScriptCommands11ActorWalkTo4skipEv
 * ScriptCommands::ActorWalkTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52483
 * Address: 0x002f1f01  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52483
 * Status: analysis listing
 */

002f1f00 <_ZN14ScriptCommands11ActorWalkTo4skipEv>:
  2f1f00:	b570      	push	{r4, r5, r6, lr}
  2f1f02:	1c03      	adds	r3, r0, #0
  2f1f04:	69d9      	ldr	r1, [r3, #28]
  2f1f06:	6840      	ldr	r0, [r0, #4]
  2f1f08:	f7f5 ffb6 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1f0c:	6803      	ldr	r3, [r0, #0]
  2f1f0e:	1c04      	adds	r4, r0, #0
  2f1f10:	6a1b      	ldr	r3, [r3, #32]
  2f1f12:	4798      	blx	r3
  2f1f14:	6823      	ldr	r3, [r4, #0]
  2f1f16:	1c05      	adds	r5, r0, #0
  2f1f18:	2100      	movs	r1, #0
  2f1f1a:	1c20      	adds	r0, r4, #0
  2f1f1c:	69db      	ldr	r3, [r3, #28]
  2f1f1e:	4798      	blx	r3
  2f1f20:	6822      	ldr	r2, [r4, #0]
  2f1f22:	23a2      	movs	r3, #162
  2f1f24:	005b      	lsls	r3, r3, #1
  2f1f26:	1c29      	adds	r1, r5, #0
  2f1f28:	58d3      	ldr	r3, [r2, r3]
  2f1f2a:	1c20      	adds	r0, r4, #0
  2f1f2c:	4798      	blx	r3
  2f1f2e:	bd70      	pop	{r4, r5, r6, pc}
