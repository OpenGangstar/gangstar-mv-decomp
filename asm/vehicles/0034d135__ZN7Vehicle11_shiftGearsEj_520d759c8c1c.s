/* _ZN7Vehicle11_shiftGearsEj
 * Vehicle::_shiftGears(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55074
 * Address: 0x0034d135  Size: 0xec
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55074
 * Status: analysis listing
 */

0034d134 <_ZN7Vehicle11_shiftGearsEj>:
  34d134:	b5f0      	push	{r4, r5, r6, r7, lr}
  34d136:	465f      	mov	r7, fp
  34d138:	4656      	mov	r6, sl
  34d13a:	464d      	mov	r5, r9
  34d13c:	4644      	mov	r4, r8
  34d13e:	b4f0      	push	{r4, r5, r6, r7}
  34d140:	4d35      	ldr	r5, [pc, #212]	(34d218 <_ZN7Vehicle11_shiftGearsEj+0xe4>)
  34d142:	b085      	sub	sp, #20
  34d144:	1c04      	adds	r4, r0, #0
  34d146:	447d      	add	r5, pc
  34d148:	9102      	str	r1, [sp, #8]
  34d14a:	f7ff ff8d 	bl	34d068 <_ZN7Vehicle11getVelDirecEv>
  34d14e:	2803      	cmp	r0, #3
  34d150:	d05c      	beq.n	34d20c <_ZN7Vehicle11_shiftGearsEj+0xd8>
  34d152:	23ca      	movs	r3, #202
  34d154:	005b      	lsls	r3, r3, #1
  34d156:	58e6      	ldr	r6, [r4, r3]
  34d158:	46b1      	mov	r9, r6
  34d15a:	1c72      	adds	r2, r6, #1
  34d15c:	d051      	beq.n	34d202 <_ZN7Vehicle11_shiftGearsEj+0xce>
  34d15e:	238c      	movs	r3, #140
  34d160:	005b      	lsls	r3, r3, #1
  34d162:	58e7      	ldr	r7, [r4, r3]
  34d164:	4b2d      	ldr	r3, [pc, #180]	(34d21c <_ZN7Vehicle11_shiftGearsEj+0xe8>)
  34d166:	46a8      	mov	r8, r5
  34d168:	469b      	mov	fp, r3
  34d16a:	007b      	lsls	r3, r7, #1
  34d16c:	9301      	str	r3, [sp, #4]
  34d16e:	19db      	adds	r3, r3, r7
  34d170:	00db      	lsls	r3, r3, #3
  34d172:	1c1a      	adds	r2, r3, #0
  34d174:	44d8      	add	r8, fp
  34d176:	4442      	add	r2, r8
  34d178:	469a      	mov	sl, r3
  34d17a:	6813      	ldr	r3, [r2, #0]
  34d17c:	454b      	cmp	r3, r9
  34d17e:	d825      	bhi.n	34d1cc <_ZN7Vehicle11_shiftGearsEj+0x98>
  34d180:	2e01      	cmp	r6, #1
  34d182:	dd1c      	ble.n	34d1be <_ZN7Vehicle11_shiftGearsEj+0x8a>
  34d184:	9802      	ldr	r0, [sp, #8]
  34d186:	f731 eb4c 	blx	27e820 <_stack+0x1fe820>
  34d18a:	9b01      	ldr	r3, [sp, #4]
  34d18c:	445d      	add	r5, fp
  34d18e:	4649      	mov	r1, r9
  34d190:	19df      	adds	r7, r3, r7
  34d192:	00ff      	lsls	r7, r7, #3
  34d194:	19ed      	adds	r5, r5, r7
  34d196:	692a      	ldr	r2, [r5, #16]
  34d198:	3902      	subs	r1, #2
  34d19a:	23fe      	movs	r3, #254
  34d19c:	0089      	lsls	r1, r1, #2
  34d19e:	005b      	lsls	r3, r3, #1
  34d1a0:	4680      	mov	r8, r0
  34d1a2:	5888      	ldr	r0, [r1, r2]
  34d1a4:	58e1      	ldr	r1, [r4, r3]
  34d1a6:	f731 eff2 	blx	27f18c <_stack+0x1ff18c>
  34d1aa:	1c01      	adds	r1, r0, #0
  34d1ac:	4640      	mov	r0, r8
  34d1ae:	f731 ed18 	blx	27ebe0 <_stack+0x1febe0>
  34d1b2:	2800      	cmp	r0, #0
  34d1b4:	d003      	beq.n	34d1be <_ZN7Vehicle11_shiftGearsEj+0x8a>
  34d1b6:	23ca      	movs	r3, #202
  34d1b8:	005b      	lsls	r3, r3, #1
  34d1ba:	3e01      	subs	r6, #1
  34d1bc:	50e6      	str	r6, [r4, r3]
  34d1be:	b005      	add	sp, #20
  34d1c0:	bc3c      	pop	{r2, r3, r4, r5}
  34d1c2:	4690      	mov	r8, r2
  34d1c4:	4699      	mov	r9, r3
  34d1c6:	46a2      	mov	sl, r4
  34d1c8:	46ab      	mov	fp, r5
  34d1ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34d1cc:	9802      	ldr	r0, [sp, #8]
  34d1ce:	f731 eb28 	blx	27e820 <_stack+0x1fe820>
  34d1d2:	4643      	mov	r3, r8
  34d1d4:	9003      	str	r0, [sp, #12]
  34d1d6:	4453      	add	r3, sl
  34d1d8:	691a      	ldr	r2, [r3, #16]
  34d1da:	4649      	mov	r1, r9
  34d1dc:	3901      	subs	r1, #1
  34d1de:	23fe      	movs	r3, #254
  34d1e0:	0089      	lsls	r1, r1, #2
  34d1e2:	005b      	lsls	r3, r3, #1
  34d1e4:	5888      	ldr	r0, [r1, r2]
  34d1e6:	58e1      	ldr	r1, [r4, r3]
  34d1e8:	f731 efd0 	blx	27f18c <_stack+0x1ff18c>
  34d1ec:	1c01      	adds	r1, r0, #0
  34d1ee:	9803      	ldr	r0, [sp, #12]
  34d1f0:	f731 ebc4 	blx	27e97c <_stack+0x1fe97c>
  34d1f4:	2800      	cmp	r0, #0
  34d1f6:	d0c3      	beq.n	34d180 <_ZN7Vehicle11_shiftGearsEj+0x4c>
  34d1f8:	23ca      	movs	r3, #202
  34d1fa:	005b      	lsls	r3, r3, #1
  34d1fc:	3601      	adds	r6, #1
  34d1fe:	50e6      	str	r6, [r4, r3]
  34d200:	e7dd      	b.n	34d1be <_ZN7Vehicle11_shiftGearsEj+0x8a>
  34d202:	2201      	movs	r2, #1
  34d204:	50e2      	str	r2, [r4, r3]
  34d206:	4691      	mov	r9, r2
  34d208:	2601      	movs	r6, #1
  34d20a:	e7a8      	b.n	34d15e <_ZN7Vehicle11_shiftGearsEj+0x2a>
  34d20c:	23ca      	movs	r3, #202
  34d20e:	2201      	movs	r2, #1
  34d210:	005b      	lsls	r3, r3, #1
  34d212:	4252      	negs	r2, r2
  34d214:	50e2      	str	r2, [r4, r3]
  34d216:	e7d2      	b.n	34d1be <_ZN7Vehicle11_shiftGearsEj+0x8a>
  34d218:	00326a3e 	.word	0x00326a3e
  34d21c:	00434190 	.word	0x00434190
