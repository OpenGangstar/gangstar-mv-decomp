/* _ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE
 * RenderFX::SetLocalVariable(char const*, char const*, gameswf::as_value&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69563
 * Address: 0x003b327d  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69563
 * Status: analysis listing
 */

003b327c <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE>:
  3b327c:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b327e:	4657      	mov	r7, sl
  3b3280:	464e      	mov	r6, r9
  3b3282:	4645      	mov	r5, r8
  3b3284:	b4e0      	push	{r5, r6, r7}
  3b3286:	4c24      	ldr	r4, [pc, #144]	(3b3318 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x9c>)
  3b3288:	4f24      	ldr	r7, [pc, #144]	(3b331c <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0xa0>)
  3b328a:	4699      	mov	r9, r3
  3b328c:	447c      	add	r4, pc
  3b328e:	59e3      	ldr	r3, [r4, r7]
  3b3290:	b086      	sub	sp, #24
  3b3292:	4680      	mov	r8, r0
  3b3294:	681b      	ldr	r3, [r3, #0]
  3b3296:	468a      	mov	sl, r1
  3b3298:	4668      	mov	r0, sp
  3b329a:	1c11      	adds	r1, r2, #0
  3b329c:	9305      	str	r3, [sp, #20]
  3b329e:	f7a1 fd01 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b32a2:	4640      	mov	r0, r8
  3b32a4:	4651      	mov	r1, sl
  3b32a6:	466e      	mov	r6, sp
  3b32a8:	f7fe fae2 	bl	3b1870 <_ZN8RenderFX4FindEPKc>
  3b32ac:	1e05      	subs	r5, r0, #0
  3b32ae:	d026      	beq.n	3b32fe <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x82>
  3b32b0:	682b      	ldr	r3, [r5, #0]
  3b32b2:	1c28      	adds	r0, r5, #0
  3b32b4:	2102      	movs	r1, #2
  3b32b6:	689b      	ldr	r3, [r3, #8]
  3b32b8:	4798      	blx	r3
  3b32ba:	2800      	cmp	r0, #0
  3b32bc:	d10e      	bne.n	3b32dc <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x60>
  3b32be:	2300      	movs	r3, #0
  3b32c0:	56f3      	ldrsb	r3, [r6, r3]
  3b32c2:	3301      	adds	r3, #1
  3b32c4:	d016      	beq.n	3b32f4 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x78>
  3b32c6:	59e3      	ldr	r3, [r4, r7]
  3b32c8:	9a05      	ldr	r2, [sp, #20]
  3b32ca:	681b      	ldr	r3, [r3, #0]
  3b32cc:	429a      	cmp	r2, r3
  3b32ce:	d120      	bne.n	3b3312 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x96>
  3b32d0:	b006      	add	sp, #24
  3b32d2:	bc1c      	pop	{r2, r3, r4}
  3b32d4:	4690      	mov	r8, r2
  3b32d6:	4699      	mov	r9, r3
  3b32d8:	46a2      	mov	sl, r4
  3b32da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b32dc:	682b      	ldr	r3, [r5, #0]
  3b32de:	1c28      	adds	r0, r5, #0
  3b32e0:	6d9b      	ldr	r3, [r3, #88]
  3b32e2:	4798      	blx	r3
  3b32e4:	4669      	mov	r1, sp
  3b32e6:	464a      	mov	r2, r9
  3b32e8:	f018 fa7a 	bl	3cb7e0 <_ZN7gameswf14as_environment9set_localERKNS_9tu_stringERKNS_8as_valueE>
  3b32ec:	2300      	movs	r3, #0
  3b32ee:	56f3      	ldrsb	r3, [r6, r3]
  3b32f0:	3301      	adds	r3, #1
  3b32f2:	d1e8      	bne.n	3b32c6 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x4a>
  3b32f4:	68f0      	ldr	r0, [r6, #12]
  3b32f6:	68b1      	ldr	r1, [r6, #8]
  3b32f8:	f7c4 fab4 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b32fc:	e7e3      	b.n	3b32c6 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x4a>
  3b32fe:	4643      	mov	r3, r8
  3b3300:	6bd8      	ldr	r0, [r3, #60]
  3b3302:	f7d9 fce9 	bl	38ccd8 <_ZN7gameswf4root14get_root_movieEv>
  3b3306:	4651      	mov	r1, sl
  3b3308:	f7d3 fa6c 	bl	3867e4 <_ZN7gameswf9as_object11find_targetEPKc>
  3b330c:	1e05      	subs	r5, r0, #0
  3b330e:	d0d6      	beq.n	3b32be <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x42>
  3b3310:	e7ce      	b.n	3b32b0 <_ZN8RenderFX16SetLocalVariableEPKcS1_RN7gameswf8as_valueE+0x34>
  3b3312:	f6cb ea9e 	blx	27e850 <_stack+0x1fe850>
  3b3316:	46c0      	nop			(mov r8, r8)
  3b3318:	002c08f8 	.word	0x002c08f8
  3b331c:	00002ec8 	.word	0x00002ec8
