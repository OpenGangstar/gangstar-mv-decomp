/* _ZN14ScriptCommands16ActorStartHurdle5setupEv
 * ScriptCommands::ActorStartHurdle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55357
 * Address: 0x002f2e75  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55357
 * Status: analysis listing
 */

002f2e74 <_ZN14ScriptCommands16ActorStartHurdle5setupEv>:
  2f2e74:	b530      	push	{r4, r5, lr}
  2f2e76:	1c03      	adds	r3, r0, #0
  2f2e78:	b085      	sub	sp, #20
  2f2e7a:	6959      	ldr	r1, [r3, #20]
  2f2e7c:	6840      	ldr	r0, [r0, #4]
  2f2e7e:	f7f4 fffb 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2e82:	1c04      	adds	r4, r0, #0
  2f2e84:	f01d fe82 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  2f2e88:	2106      	movs	r1, #6
  2f2e8a:	6822      	ldr	r2, [r4, #0]
  2f2e8c:	9100      	str	r1, [sp, #0]
  2f2e8e:	217d      	movs	r1, #125
  2f2e90:	9101      	str	r1, [sp, #4]
  2f2e92:	23c4      	movs	r3, #196
  2f2e94:	2100      	movs	r1, #0
  2f2e96:	9102      	str	r1, [sp, #8]
  2f2e98:	005b      	lsls	r3, r3, #1
  2f2e9a:	58d5      	ldr	r5, [r2, r3]
  2f2e9c:	22fe      	movs	r2, #254
  2f2e9e:	1c20      	adds	r0, r4, #0
  2f2ea0:	2152      	movs	r1, #82
  2f2ea2:	0592      	lsls	r2, r2, #22
  2f2ea4:	2300      	movs	r3, #0
  2f2ea6:	47a8      	blx	r5
  2f2ea8:	b005      	add	sp, #20
  2f2eaa:	bd30      	pop	{r4, r5, pc}
