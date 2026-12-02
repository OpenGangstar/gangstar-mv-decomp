/* _ZN7Vehicle12cleanTargetsEv
 * Vehicle::cleanTargets()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61421
 * Address: 0x00347025  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61421
 * Status: analysis listing
 */

00347024 <_ZN7Vehicle12cleanTargetsEv>:
  347024:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  347026:	465f      	mov	r7, fp
  347028:	4656      	mov	r6, sl
  34702a:	464d      	mov	r5, r9
  34702c:	4644      	mov	r4, r8
  34702e:	b4f0      	push	{r4, r5, r6, r7}
  347030:	4e33      	ldr	r6, [pc, #204]	(347100 <_ZN7Vehicle12cleanTargetsEv+0xdc>)
  347032:	4b34      	ldr	r3, [pc, #208]	(347104 <_ZN7Vehicle12cleanTargetsEv+0xe0>)
  347034:	1c05      	adds	r5, r0, #0
  347036:	447e      	add	r6, pc
  347038:	58f3      	ldr	r3, [r6, r3]
  34703a:	2100      	movs	r1, #0
  34703c:	6818      	ldr	r0, [r3, #0]
  34703e:	f756 fd0f 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  347042:	1e04      	subs	r4, r0, #0
  347044:	d037      	beq.n	3470b6 <_ZN7Vehicle12cleanTargetsEv+0x92>
  347046:	4b30      	ldr	r3, [pc, #192]	(347108 <_ZN7Vehicle12cleanTargetsEv+0xe4>)
  347048:	2224      	movs	r2, #36
  34704a:	4692      	mov	sl, r2
  34704c:	58f3      	ldr	r3, [r6, r3]
  34704e:	26ac      	movs	r6, #172
  347050:	4f2e      	ldr	r7, [pc, #184]	(34710c <_ZN7Vehicle12cleanTargetsEv+0xe8>)
  347052:	4698      	mov	r8, r3
  347054:	2386      	movs	r3, #134
  347056:	005a      	lsls	r2, r3, #1
  347058:	2384      	movs	r3, #132
  34705a:	4691      	mov	r9, r2
  34705c:	005a      	lsls	r2, r3, #1
  34705e:	00f6      	lsls	r6, r6, #3
  347060:	4693      	mov	fp, r2
  347062:	e015      	b.n	347090 <_ZN7Vehicle12cleanTargetsEv+0x6c>
  347064:	59e3      	ldr	r3, [r4, r7]
  347066:	429d      	cmp	r5, r3
  347068:	d046      	beq.n	3470f8 <_ZN7Vehicle12cleanTargetsEv+0xd4>
  34706a:	59a3      	ldr	r3, [r4, r6]
  34706c:	429d      	cmp	r5, r3
  34706e:	d028      	beq.n	3470c2 <_ZN7Vehicle12cleanTargetsEv+0x9e>
  347070:	6823      	ldr	r3, [r4, #0]
  347072:	464a      	mov	r2, r9
  347074:	1c20      	adds	r0, r4, #0
  347076:	589b      	ldr	r3, [r3, r2]
  347078:	4798      	blx	r3
  34707a:	4285      	cmp	r5, r0
  34707c:	d02a      	beq.n	3470d4 <_ZN7Vehicle12cleanTargetsEv+0xb0>
  34707e:	6823      	ldr	r3, [r4, #0]
  347080:	1c20      	adds	r0, r4, #0
  347082:	6a1b      	ldr	r3, [r3, #32]
  347084:	4798      	blx	r3
  347086:	4285      	cmp	r5, r0
  347088:	d030      	beq.n	3470ec <_ZN7Vehicle12cleanTargetsEv+0xc8>
  34708a:	68e4      	ldr	r4, [r4, #12]
  34708c:	2c00      	cmp	r4, #0
  34708e:	d012      	beq.n	3470b6 <_ZN7Vehicle12cleanTargetsEv+0x92>
  347090:	4652      	mov	r2, sl
  347092:	5ca3      	ldrb	r3, [r4, r2]
  347094:	4642      	mov	r2, r8
  347096:	56d3      	ldrsb	r3, [r2, r3]
  347098:	2b08      	cmp	r3, #8
  34709a:	d0e3      	beq.n	347064 <_ZN7Vehicle12cleanTargetsEv+0x40>
  34709c:	1c20      	adds	r0, r4, #0
  34709e:	f756 fb69 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  3470a2:	2800      	cmp	r0, #0
  3470a4:	d0f1      	beq.n	34708a <_ZN7Vehicle12cleanTargetsEv+0x66>
  3470a6:	6f63      	ldr	r3, [r4, #116]
  3470a8:	429d      	cmp	r5, r3
  3470aa:	d1ee      	bne.n	34708a <_ZN7Vehicle12cleanTargetsEv+0x66>
  3470ac:	2300      	movs	r3, #0
  3470ae:	6763      	str	r3, [r4, #116]
  3470b0:	68e4      	ldr	r4, [r4, #12]
  3470b2:	2c00      	cmp	r4, #0
  3470b4:	d1ec      	bne.n	347090 <_ZN7Vehicle12cleanTargetsEv+0x6c>
  3470b6:	bc3c      	pop	{r2, r3, r4, r5}
  3470b8:	4690      	mov	r8, r2
  3470ba:	4699      	mov	r9, r3
  3470bc:	46a2      	mov	sl, r4
  3470be:	46ab      	mov	fp, r5
  3470c0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3470c2:	6823      	ldr	r3, [r4, #0]
  3470c4:	2200      	movs	r2, #0
  3470c6:	51a2      	str	r2, [r4, r6]
  3470c8:	464a      	mov	r2, r9
  3470ca:	589b      	ldr	r3, [r3, r2]
  3470cc:	1c20      	adds	r0, r4, #0
  3470ce:	4798      	blx	r3
  3470d0:	4285      	cmp	r5, r0
  3470d2:	d1d4      	bne.n	34707e <_ZN7Vehicle12cleanTargetsEv+0x5a>
  3470d4:	6823      	ldr	r3, [r4, #0]
  3470d6:	465a      	mov	r2, fp
  3470d8:	1c20      	adds	r0, r4, #0
  3470da:	589b      	ldr	r3, [r3, r2]
  3470dc:	2100      	movs	r1, #0
  3470de:	4798      	blx	r3
  3470e0:	6823      	ldr	r3, [r4, #0]
  3470e2:	1c20      	adds	r0, r4, #0
  3470e4:	6a1b      	ldr	r3, [r3, #32]
  3470e6:	4798      	blx	r3
  3470e8:	4285      	cmp	r5, r0
  3470ea:	d1ce      	bne.n	34708a <_ZN7Vehicle12cleanTargetsEv+0x66>
  3470ec:	6823      	ldr	r3, [r4, #0]
  3470ee:	1c20      	adds	r0, r4, #0
  3470f0:	2100      	movs	r1, #0
  3470f2:	69db      	ldr	r3, [r3, #28]
  3470f4:	4798      	blx	r3
  3470f6:	e7c8      	b.n	34708a <_ZN7Vehicle12cleanTargetsEv+0x66>
  3470f8:	2300      	movs	r3, #0
  3470fa:	51e3      	str	r3, [r4, r7]
  3470fc:	e7b5      	b.n	34706a <_ZN7Vehicle12cleanTargetsEv+0x46>
  3470fe:	46c0      	nop			(mov r8, r8)
  347100:	0032cb4e 	.word	0x0032cb4e
  347104:	000021ac 	.word	0x000021ac
  347108:	000005a4 	.word	0x000005a4
  34710c:	0000064c 	.word	0x0000064c
