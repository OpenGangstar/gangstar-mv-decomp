/* _ZN14WeaponSelector19processTouchReleaseEv
 * WeaponSelector::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52461
 * Address: 0x002c0209  Size: 0x80
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52461
 * Status: analysis listing
 */

002c0208 <_ZN14WeaponSelector19processTouchReleaseEv>:
  2c0208:	b530      	push	{r4, r5, lr}
  2c020a:	68c2      	ldr	r2, [r0, #12]
  2c020c:	4b1b      	ldr	r3, [pc, #108]	(2c027c <_ZN14WeaponSelector19processTouchReleaseEv+0x74>)
  2c020e:	2103      	movs	r1, #3
  2c0210:	4011      	ands	r1, r2
  2c0212:	447b      	add	r3, pc
  2c0214:	b089      	sub	sp, #36
  2c0216:	1c04      	adds	r4, r0, #0
  2c0218:	2903      	cmp	r1, #3
  2c021a:	d113      	bne.n	2c0244 <_ZN14WeaponSelector19processTouchReleaseEv+0x3c>
  2c021c:	6e82      	ldr	r2, [r0, #104]
  2c021e:	2a02      	cmp	r2, #2
  2c0220:	d01b      	beq.n	2c025a <_ZN14WeaponSelector19processTouchReleaseEv+0x52>
  2c0222:	4a17      	ldr	r2, [pc, #92]	(2c0280 <_ZN14WeaponSelector19processTouchReleaseEv+0x78>)
  2c0224:	4669      	mov	r1, sp
  2c0226:	589a      	ldr	r2, [r3, r2]
  2c0228:	6810      	ldr	r0, [r2, #0]
  2c022a:	220d      	movs	r2, #13
  2c022c:	9201      	str	r2, [sp, #4]
  2c022e:	4a15      	ldr	r2, [pc, #84]	(2c0284 <_ZN14WeaponSelector19processTouchReleaseEv+0x7c>)
  2c0230:	589a      	ldr	r2, [r3, r2]
  2c0232:	2302      	movs	r3, #2
  2c0234:	9302      	str	r3, [sp, #8]
  2c0236:	3208      	adds	r2, #8
  2c0238:	2307      	movs	r3, #7
  2c023a:	9200      	str	r2, [sp, #0]
  2c023c:	9303      	str	r3, [sp, #12]
  2c023e:	f0b0 fedd 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c0242:	68e2      	ldr	r2, [r4, #12]
  2c0244:	07d3      	lsls	r3, r2, #31
  2c0246:	d506      	bpl.n	2c0256 <_ZN14WeaponSelector19processTouchReleaseEv+0x4e>
  2c0248:	2302      	movs	r3, #2
  2c024a:	439a      	bics	r2, r3
  2c024c:	2300      	movs	r3, #0
  2c024e:	6423      	str	r3, [r4, #64]
  2c0250:	23ff      	movs	r3, #255
  2c0252:	60e2      	str	r2, [r4, #12]
  2c0254:	6563      	str	r3, [r4, #84]
  2c0256:	b009      	add	sp, #36
  2c0258:	bd30      	pop	{r4, r5, pc}
  2c025a:	4909      	ldr	r1, [pc, #36]	(2c0280 <_ZN14WeaponSelector19processTouchReleaseEv+0x78>)
  2c025c:	250d      	movs	r5, #13
  2c025e:	5859      	ldr	r1, [r3, r1]
  2c0260:	6808      	ldr	r0, [r1, #0]
  2c0262:	a904      	add	r1, sp, #16
  2c0264:	604d      	str	r5, [r1, #4]
  2c0266:	4d07      	ldr	r5, [pc, #28]	(2c0284 <_ZN14WeaponSelector19processTouchReleaseEv+0x7c>)
  2c0268:	608a      	str	r2, [r1, #8]
  2c026a:	595d      	ldr	r5, [r3, r5]
  2c026c:	2308      	movs	r3, #8
  2c026e:	3508      	adds	r5, #8
  2c0270:	9504      	str	r5, [sp, #16]
  2c0272:	60cb      	str	r3, [r1, #12]
  2c0274:	f0b0 fec2 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2c0278:	68e2      	ldr	r2, [r4, #12]
  2c027a:	e7e3      	b.n	2c0244 <_ZN14WeaponSelector19processTouchReleaseEv+0x3c>
  2c027c:	003b3972 	.word	0x003b3972
  2c0280:	00000504 	.word	0x00000504
  2c0284:	00001724 	.word	0x00001724
