/* _ZN14ScriptCommands9ActorStop5setupEv
 * ScriptCommands::ActorStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72064
 * Address: 0x002f9fbd  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72064
 * Status: analysis listing
 */

002f9fbc <_ZN14ScriptCommands9ActorStop5setupEv>:
  2f9fbc:	b530      	push	{r4, r5, lr}
  2f9fbe:	1c03      	adds	r3, r0, #0
  2f9fc0:	b085      	sub	sp, #20
  2f9fc2:	6840      	ldr	r0, [r0, #4]
  2f9fc4:	6959      	ldr	r1, [r3, #20]
  2f9fc6:	f7ed ff57 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f9fca:	1c04      	adds	r4, r0, #0
  2f9fcc:	f794 fbc0 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2f9fd0:	2800      	cmp	r0, #0
  2f9fd2:	d10e      	bne.n	2f9ff2 <_ZN14ScriptCommands9ActorStop5setupEv+0x36>
  2f9fd4:	6822      	ldr	r2, [r4, #0]
  2f9fd6:	2106      	movs	r1, #6
  2f9fd8:	9100      	str	r1, [sp, #0]
  2f9fda:	23c4      	movs	r3, #196
  2f9fdc:	217d      	movs	r1, #125
  2f9fde:	005b      	lsls	r3, r3, #1
  2f9fe0:	9101      	str	r1, [sp, #4]
  2f9fe2:	9002      	str	r0, [sp, #8]
  2f9fe4:	58d5      	ldr	r5, [r2, r3]
  2f9fe6:	22fe      	movs	r2, #254
  2f9fe8:	1c20      	adds	r0, r4, #0
  2f9fea:	2153      	movs	r1, #83
  2f9fec:	0592      	lsls	r2, r2, #22
  2f9fee:	2300      	movs	r3, #0
  2f9ff0:	47a8      	blx	r5
  2f9ff2:	b005      	add	sp, #20
  2f9ff4:	bd30      	pop	{r4, r5, pc}
