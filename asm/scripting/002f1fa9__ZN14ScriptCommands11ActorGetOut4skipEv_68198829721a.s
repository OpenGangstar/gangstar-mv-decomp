/* _ZN14ScriptCommands11ActorGetOut4skipEv
 * ScriptCommands::ActorGetOut::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69738
 * Address: 0x002f1fa9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69738
 * Status: analysis listing
 */

002f1fa8 <_ZN14ScriptCommands11ActorGetOut4skipEv>:
  2f1fa8:	b570      	push	{r4, r5, r6, lr}
  2f1faa:	1c05      	adds	r5, r0, #0
  2f1fac:	69a9      	ldr	r1, [r5, #24]
  2f1fae:	6840      	ldr	r0, [r0, #4]
  2f1fb0:	f7f5 ff62 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1fb4:	6802      	ldr	r2, [r0, #0]
  2f1fb6:	2386      	movs	r3, #134
  2f1fb8:	005b      	lsls	r3, r3, #1
  2f1fba:	58d3      	ldr	r3, [r2, r3]
  2f1fbc:	1c04      	adds	r4, r0, #0
  2f1fbe:	4798      	blx	r3
  2f1fc0:	2800      	cmp	r0, #0
  2f1fc2:	d00d      	beq.n	2f1fe0 <_ZN14ScriptCommands11ActorGetOut4skipEv+0x38>
  2f1fc4:	7c2b      	ldrb	r3, [r5, #16]
  2f1fc6:	2b00      	cmp	r3, #0
  2f1fc8:	d10b      	bne.n	2f1fe2 <_ZN14ScriptCommands11ActorGetOut4skipEv+0x3a>
  2f1fca:	23ce      	movs	r3, #206
  2f1fcc:	00db      	lsls	r3, r3, #3
  2f1fce:	2202      	movs	r2, #2
  2f1fd0:	50e2      	str	r2, [r4, r3]
  2f1fd2:	6822      	ldr	r2, [r4, #0]
  2f1fd4:	23a6      	movs	r3, #166
  2f1fd6:	005b      	lsls	r3, r3, #1
  2f1fd8:	58d3      	ldr	r3, [r2, r3]
  2f1fda:	1c20      	adds	r0, r4, #0
  2f1fdc:	2101      	movs	r1, #1
  2f1fde:	4798      	blx	r3
  2f1fe0:	bd70      	pop	{r4, r5, r6, pc}
  2f1fe2:	23ce      	movs	r3, #206
  2f1fe4:	00db      	lsls	r3, r3, #3
  2f1fe6:	2201      	movs	r2, #1
  2f1fe8:	50e2      	str	r2, [r4, r3]
  2f1fea:	e7f2      	b.n	2f1fd2 <_ZN14ScriptCommands11ActorGetOut4skipEv+0x2a>
