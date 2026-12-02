/* _ZN6MemMgr7ReallocEPvjPKci
 * MemMgr::Realloc(void*, unsigned int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50834
 * Address: 0x0028111d  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemMgr
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50834
 * Status: analysis listing
 */

0028111c <_ZN6MemMgr7ReallocEPvjPKci>:
  28111c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28111e:	4657      	mov	r7, sl
  281120:	464e      	mov	r6, r9
  281122:	4645      	mov	r5, r8
  281124:	b4e0      	push	{r5, r6, r7}
  281126:	23dc      	movs	r3, #220
  281128:	4690      	mov	r8, r2
  28112a:	58c2      	ldr	r2, [r0, r3]
  28112c:	1c06      	adds	r6, r0, #0
  28112e:	468a      	mov	sl, r1
  281130:	4643      	mov	r3, r8
  281132:	4590      	cmp	r8, r2
  281134:	d200      	bcs.n	281138 <_ZN6MemMgr7ReallocEPvjPKci+0x1c>
  281136:	1c13      	adds	r3, r2, #0
  281138:	22dc      	movs	r2, #220
  28113a:	4651      	mov	r1, sl
  28113c:	50b3      	str	r3, [r6, r2]
  28113e:	2900      	cmp	r1, #0
  281140:	d043      	beq.n	2811ca <_ZN6MemMgr7ReallocEPvjPKci+0xae>
  281142:	4650      	mov	r0, sl
  281144:	f0f3 fae6 	bl	374714 <malloc_usable_size>
  281148:	4681      	mov	r9, r0
  28114a:	1c03      	adds	r3, r0, #0
  28114c:	4642      	mov	r2, r8
  28114e:	1ad3      	subs	r3, r2, r3
  281150:	22cc      	movs	r2, #204
  281152:	58b1      	ldr	r1, [r6, r2]
  281154:	185b      	adds	r3, r3, r1
  281156:	50b3      	str	r3, [r6, r2]
  281158:	22d0      	movs	r2, #208
  28115a:	58b2      	ldr	r2, [r6, r2]
  28115c:	4293      	cmp	r3, r2
  28115e:	d200      	bcs.n	281162 <_ZN6MemMgr7ReallocEPvjPKci+0x46>
  281160:	1c13      	adds	r3, r2, #0
  281162:	22d0      	movs	r2, #208
  281164:	50b3      	str	r3, [r6, r2]
  281166:	23c4      	movs	r3, #196
  281168:	58f3      	ldr	r3, [r6, r3]
  28116a:	2b00      	cmp	r3, #0
  28116c:	d014      	beq.n	281198 <_ZN6MemMgr7ReallocEPvjPKci+0x7c>
  28116e:	1c34      	adds	r4, r6, #0
  281170:	2500      	movs	r5, #0
  281172:	27c4      	movs	r7, #196
  281174:	e004      	b.n	281180 <_ZN6MemMgr7ReallocEPvjPKci+0x64>
  281176:	59f3      	ldr	r3, [r6, r7]
  281178:	3501      	adds	r5, #1
  28117a:	340c      	adds	r4, #12
  28117c:	42ab      	cmp	r3, r5
  28117e:	d90b      	bls.n	281198 <_ZN6MemMgr7ReallocEPvjPKci+0x7c>
  281180:	68e0      	ldr	r0, [r4, #12]
  281182:	4651      	mov	r1, sl
  281184:	4642      	mov	r2, r8
  281186:	f7ff fe13 	bl	280db0 <mspace_realloc>
  28118a:	2800      	cmp	r0, #0
  28118c:	d0f3      	beq.n	281176 <_ZN6MemMgr7ReallocEPvjPKci+0x5a>
  28118e:	bc1c      	pop	{r2, r3, r4}
  281190:	4690      	mov	r8, r2
  281192:	4699      	mov	r9, r3
  281194:	46a2      	mov	sl, r4
  281196:	bdf0      	pop	{r4, r5, r6, r7, pc}
  281198:	22d4      	movs	r2, #212
  28119a:	58b3      	ldr	r3, [r6, r2]
  28119c:	4649      	mov	r1, r9
  28119e:	4443      	add	r3, r8
  2811a0:	1a5b      	subs	r3, r3, r1
  2811a2:	50b3      	str	r3, [r6, r2]
  2811a4:	22d8      	movs	r2, #216
  2811a6:	58b2      	ldr	r2, [r6, r2]
  2811a8:	4293      	cmp	r3, r2
  2811aa:	d306      	bcc.n	2811ba <_ZN6MemMgr7ReallocEPvjPKci+0x9e>
  2811ac:	22d4      	movs	r2, #212
  2811ae:	50b3      	str	r3, [r6, r2]
  2811b0:	4650      	mov	r0, sl
  2811b2:	4641      	mov	r1, r8
  2811b4:	f0f5 fe1e 	bl	376df4 <realloc>
  2811b8:	e7e9      	b.n	28118e <_ZN6MemMgr7ReallocEPvjPKci+0x72>
  2811ba:	1c13      	adds	r3, r2, #0
  2811bc:	22d4      	movs	r2, #212
  2811be:	50b3      	str	r3, [r6, r2]
  2811c0:	4650      	mov	r0, sl
  2811c2:	4641      	mov	r1, r8
  2811c4:	f0f5 fe16 	bl	376df4 <realloc>
  2811c8:	e7e1      	b.n	28118e <_ZN6MemMgr7ReallocEPvjPKci+0x72>
  2811ca:	2300      	movs	r3, #0
  2811cc:	4699      	mov	r9, r3
  2811ce:	e7bd      	b.n	28114c <_ZN6MemMgr7ReallocEPvjPKci+0x30>
