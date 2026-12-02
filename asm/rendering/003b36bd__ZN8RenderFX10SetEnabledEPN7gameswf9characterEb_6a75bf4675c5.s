/* _ZN8RenderFX10SetEnabledEPN7gameswf9characterEb
 * RenderFX::SetEnabled(gameswf::character*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68202
 * Address: 0x003b36bd  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68202
 * Status: analysis listing
 */

003b36bc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb>:
  3b36bc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  3b36be:	4d16      	ldr	r5, [pc, #88]	(3b3718 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x5c>)
  3b36c0:	1c07      	adds	r7, r0, #0
  3b36c2:	1c0c      	adds	r4, r1, #0
  3b36c4:	447d      	add	r5, pc
  3b36c6:	1c16      	adds	r6, r2, #0
  3b36c8:	2900      	cmp	r1, #0
  3b36ca:	d019      	beq.n	3b3700 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x44>
  3b36cc:	680b      	ldr	r3, [r1, #0]
  3b36ce:	1c08      	adds	r0, r1, #0
  3b36d0:	2102      	movs	r1, #2
  3b36d2:	689b      	ldr	r3, [r3, #8]
  3b36d4:	4798      	blx	r3
  3b36d6:	2800      	cmp	r0, #0
  3b36d8:	d012      	beq.n	3b3700 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x44>
  3b36da:	23fa      	movs	r3, #250
  3b36dc:	5ce3      	ldrb	r3, [r4, r3]
  3b36de:	42b3      	cmp	r3, r6
  3b36e0:	d00c      	beq.n	3b36fc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x40>
  3b36e2:	23f8      	movs	r3, #248
  3b36e4:	58fb      	ldr	r3, [r7, r3]
  3b36e6:	065a      	lsls	r2, r3, #25
  3b36e8:	d408      	bmi.n	3b36fc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x40>
  3b36ea:	2e00      	cmp	r6, #0
  3b36ec:	d109      	bne.n	3b3702 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x46>
  3b36ee:	4a0b      	ldr	r2, [pc, #44]	(3b371c <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x60>)
  3b36f0:	18aa      	adds	r2, r5, r2
  3b36f2:	1c38      	adds	r0, r7, #0
  3b36f4:	1c21      	adds	r1, r4, #0
  3b36f6:	2300      	movs	r3, #0
  3b36f8:	f7ff ffda 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b36fc:	23fa      	movs	r3, #250
  3b36fe:	54e6      	strb	r6, [r4, r3]
  3b3700:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3b3702:	4a07      	ldr	r2, [pc, #28]	(3b3720 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x64>)
  3b3704:	1c38      	adds	r0, r7, #0
  3b3706:	1c21      	adds	r1, r4, #0
  3b3708:	18aa      	adds	r2, r5, r2
  3b370a:	2300      	movs	r3, #0
  3b370c:	f7ff ffd0 	bl	3b36b0 <_ZN8RenderFX8PlayAnimEPN7gameswf9characterEPKci>
  3b3710:	2800      	cmp	r0, #0
  3b3712:	d1f3      	bne.n	3b36fc <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x40>
  3b3714:	4a03      	ldr	r2, [pc, #12]	(3b3724 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x68>)
  3b3716:	e7eb      	b.n	3b36f0 <_ZN8RenderFX10SetEnabledEPN7gameswf9characterEb+0x34>
  3b3718:	002c04c0 	.word	0x002c04c0
  3b371c:	fff50f2c 	.word	0xfff50f2c
  3b3720:	fff50f38 	.word	0xfff50f38
  3b3724:	fff545d0 	.word	0xfff545d0
