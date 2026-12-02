/* _ZN14ScriptCommands20ActorSearchForWanted5setupEv
 * ScriptCommands::ActorSearchForWanted::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64595
 * Address: 0x002f2bd1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64595
 * Status: analysis listing
 */

002f2bd0 <_ZN14ScriptCommands20ActorSearchForWanted5setupEv>:
  2f2bd0:	b530      	push	{r4, r5, lr}
  2f2bd2:	1c03      	adds	r3, r0, #0
  2f2bd4:	6959      	ldr	r1, [r3, #20]
  2f2bd6:	b085      	sub	sp, #20
  2f2bd8:	6840      	ldr	r0, [r0, #4]
  2f2bda:	f7f5 f94d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2bde:	4b08      	ldr	r3, [pc, #32]	(2f2c00 <_ZN14ScriptCommands20ActorSearchForWanted5setupEv+0x30>)
  2f2be0:	1c04      	adds	r4, r0, #0
  2f2be2:	58c1      	ldr	r1, [r0, r3]
  2f2be4:	2900      	cmp	r1, #0
  2f2be6:	d009      	beq.n	2f2bfc <_ZN14ScriptCommands20ActorSearchForWanted5setupEv+0x2c>
  2f2be8:	680b      	ldr	r3, [r1, #0]
  2f2bea:	ad01      	add	r5, sp, #4
  2f2bec:	1c28      	adds	r0, r5, #0
  2f2bee:	6ddb      	ldr	r3, [r3, #92]
  2f2bf0:	4798      	blx	r3
  2f2bf2:	1c20      	adds	r0, r4, #0
  2f2bf4:	1c29      	adds	r1, r5, #0
  2f2bf6:	2264      	movs	r2, #100
  2f2bf8:	f019 fd3a 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2f2bfc:	b005      	add	sp, #20
  2f2bfe:	bd30      	pop	{r4, r5, pc}
  2f2c00:	0000064c 	.word	0x0000064c
