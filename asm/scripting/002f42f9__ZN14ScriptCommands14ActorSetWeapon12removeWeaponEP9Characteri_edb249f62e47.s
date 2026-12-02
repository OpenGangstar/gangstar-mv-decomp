/* _ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri
 * ScriptCommands::ActorSetWeapon::removeWeapon(Character*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63308
 * Address: 0x002f42f9  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63308
 * Status: analysis listing
 */

002f42f8 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri>:
  2f42f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f42fa:	4647      	mov	r7, r8
  2f42fc:	b480      	push	{r7}
  2f42fe:	4d17      	ldr	r5, [pc, #92]	(2f435c <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x64>)
  2f4300:	4680      	mov	r8, r0
  2f4302:	1c08      	adds	r0, r1, #0
  2f4304:	447d      	add	r5, pc
  2f4306:	1c0c      	adds	r4, r1, #0
  2f4308:	1c17      	adds	r7, r2, #0
  2f430a:	f018 f8a1 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f430e:	2800      	cmp	r0, #0
  2f4310:	d017      	beq.n	2f4342 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x4a>
  2f4312:	2f01      	cmp	r7, #1
  2f4314:	d015      	beq.n	2f4342 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x4a>
  2f4316:	1c23      	adds	r3, r4, #0
  2f4318:	1e5a      	subs	r2, r3, #1
  2f431a:	4193      	sbcs	r3, r2
  2f431c:	425b      	negs	r3, r3
  2f431e:	1f26      	subs	r6, r4, #4
  2f4320:	401e      	ands	r6, r3
  2f4322:	4b0f      	ldr	r3, [pc, #60]	(2f4360 <_ZN14ScriptCommands14ActorSetWeapon12removeWeaponEP9Characteri+0x68>)
  2f4324:	6832      	ldr	r2, [r6, #0]
  2f4326:	1c30      	adds	r0, r6, #0
  2f4328:	58eb      	ldr	r3, [r5, r3]
  2f432a:	681d      	ldr	r5, [r3, #0]
  2f432c:	2390      	movs	r3, #144
  2f432e:	58d3      	ldr	r3, [r2, r3]
  2f4330:	4798      	blx	r3
  2f4332:	1c39      	adds	r1, r7, #0
  2f4334:	1c02      	adds	r2, r0, #0
  2f4336:	1c28      	adds	r0, r5, #0
  2f4338:	f7d3 fe78 	bl	2c802c <_ZN13WeaponManager10lockWeaponEiR11WeaponInfos>
  2f433c:	1c30      	adds	r0, r6, #0
  2f433e:	f036 faa5 	bl	32a88c <_ZN6Player12delockTargetEv>
  2f4342:	4640      	mov	r0, r8
  2f4344:	1c3a      	adds	r2, r7, #0
  2f4346:	1c21      	adds	r1, r4, #0
  2f4348:	f7ff ffae 	bl	2f42a8 <_ZN14ScriptCommands14ActorSetWeapon21restorePreviousWeaponEP9Characteri>
  2f434c:	1c20      	adds	r0, r4, #0
  2f434e:	2101      	movs	r1, #1
  2f4350:	f023 f820 	bl	317394 <_ZN9Character11lowerWeaponEb>
  2f4354:	bc04      	pop	{r2}
  2f4356:	4690      	mov	r8, r2
  2f4358:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f435a:	46c0      	nop			(mov r8, r8)
  2f435c:	0037f880 	.word	0x0037f880
  2f4360:	00001224 	.word	0x00001224
