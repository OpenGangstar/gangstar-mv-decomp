/* _ZN14ScriptCommands15ActorStartClimb5setupEv
 * ScriptCommands::ActorStartClimb::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58554
 * Address: 0x002f2e25  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58554
 * Status: analysis listing
 */

002f2e24 <_ZN14ScriptCommands15ActorStartClimb5setupEv>:
  2f2e24:	b530      	push	{r4, r5, lr}
  2f2e26:	1c03      	adds	r3, r0, #0
  2f2e28:	6959      	ldr	r1, [r3, #20]
  2f2e2a:	b085      	sub	sp, #20
  2f2e2c:	6840      	ldr	r0, [r0, #4]
  2f2e2e:	f7f5 f823 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2e32:	1c04      	adds	r4, r0, #0
  2f2e34:	f01d feaa 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  2f2e38:	6822      	ldr	r2, [r4, #0]
  2f2e3a:	23c4      	movs	r3, #196
  2f2e3c:	005b      	lsls	r3, r3, #1
  2f2e3e:	58d5      	ldr	r5, [r2, r3]
  2f2e40:	4b0b      	ldr	r3, [pc, #44]	(2f2e70 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x4c>)
  2f2e42:	2124      	movs	r1, #36
  2f2e44:	5ce3      	ldrb	r3, [r4, r3]
  2f2e46:	2b00      	cmp	r3, #0
  2f2e48:	d105      	bne.n	2f2e56 <_ZN14ScriptCommands15ActorStartClimb5setupEv+0x32>
  2f2e4a:	238b      	movs	r3, #139
  2f2e4c:	00db      	lsls	r3, r3, #3
  2f2e4e:	5ce1      	ldrb	r1, [r4, r3]
  2f2e50:	1e4b      	subs	r3, r1, #1
  2f2e52:	4199      	sbcs	r1, r3
  2f2e54:	3122      	adds	r1, #34
  2f2e56:	2306      	movs	r3, #6
  2f2e58:	9300      	str	r3, [sp, #0]
  2f2e5a:	237d      	movs	r3, #125
  2f2e5c:	9301      	str	r3, [sp, #4]
  2f2e5e:	22fe      	movs	r2, #254
  2f2e60:	2300      	movs	r3, #0
  2f2e62:	9302      	str	r3, [sp, #8]
  2f2e64:	1c20      	adds	r0, r4, #0
  2f2e66:	0592      	lsls	r2, r2, #22
  2f2e68:	47a8      	blx	r5
  2f2e6a:	b005      	add	sp, #20
  2f2e6c:	bd30      	pop	{r4, r5, pc}
  2f2e6e:	46c0      	nop			(mov r8, r8)
  2f2e70:	00000459 	.word	0x00000459
