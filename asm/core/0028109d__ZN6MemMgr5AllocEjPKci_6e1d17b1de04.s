/* _ZN6MemMgr5AllocEjPKci
 * MemMgr::Alloc(unsigned int, char const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65061
 * Address: 0x0028109d  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemMgr
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65061
 * Status: analysis listing
 */

0028109c <_ZN6MemMgr5AllocEjPKci>:
  28109c:	b5f0      	push	{r4, r5, r6, r7, lr}
  28109e:	4647      	mov	r7, r8
  2810a0:	b480      	push	{r7}
  2810a2:	23dc      	movs	r3, #220
  2810a4:	58c2      	ldr	r2, [r0, r3]
  2810a6:	4688      	mov	r8, r1
  2810a8:	1c06      	adds	r6, r0, #0
  2810aa:	1c0b      	adds	r3, r1, #0
  2810ac:	4590      	cmp	r8, r2
  2810ae:	d200      	bcs.n	2810b2 <_ZN6MemMgr5AllocEjPKci+0x16>
  2810b0:	1c13      	adds	r3, r2, #0
  2810b2:	22dc      	movs	r2, #220
  2810b4:	50b3      	str	r3, [r6, r2]
  2810b6:	23c8      	movs	r3, #200
  2810b8:	58f2      	ldr	r2, [r6, r3]
  2810ba:	3201      	adds	r2, #1
  2810bc:	50f2      	str	r2, [r6, r3]
  2810be:	22cc      	movs	r2, #204
  2810c0:	58b3      	ldr	r3, [r6, r2]
  2810c2:	4443      	add	r3, r8
  2810c4:	50b3      	str	r3, [r6, r2]
  2810c6:	22d0      	movs	r2, #208
  2810c8:	58b2      	ldr	r2, [r6, r2]
  2810ca:	4293      	cmp	r3, r2
  2810cc:	d200      	bcs.n	2810d0 <_ZN6MemMgr5AllocEjPKci+0x34>
  2810ce:	1c13      	adds	r3, r2, #0
  2810d0:	22d0      	movs	r2, #208
  2810d2:	50b3      	str	r3, [r6, r2]
  2810d4:	23c4      	movs	r3, #196
  2810d6:	58f3      	ldr	r3, [r6, r3]
  2810d8:	2b00      	cmp	r3, #0
  2810da:	d011      	beq.n	281100 <_ZN6MemMgr5AllocEjPKci+0x64>
  2810dc:	1c34      	adds	r4, r6, #0
  2810de:	2500      	movs	r5, #0
  2810e0:	27c4      	movs	r7, #196
  2810e2:	e004      	b.n	2810ee <_ZN6MemMgr5AllocEjPKci+0x52>
  2810e4:	59f3      	ldr	r3, [r6, r7]
  2810e6:	3501      	adds	r5, #1
  2810e8:	340c      	adds	r4, #12
  2810ea:	42ab      	cmp	r3, r5
  2810ec:	d908      	bls.n	281100 <_ZN6MemMgr5AllocEjPKci+0x64>
  2810ee:	68e0      	ldr	r0, [r4, #12]
  2810f0:	4641      	mov	r1, r8
  2810f2:	f7fe fed5 	bl	27fea0 <mspace_malloc>
  2810f6:	2800      	cmp	r0, #0
  2810f8:	d0f4      	beq.n	2810e4 <_ZN6MemMgr5AllocEjPKci+0x48>
  2810fa:	bc04      	pop	{r2}
  2810fc:	4690      	mov	r8, r2
  2810fe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  281100:	22d4      	movs	r2, #212
  281102:	58b3      	ldr	r3, [r6, r2]
  281104:	4443      	add	r3, r8
  281106:	50b3      	str	r3, [r6, r2]
  281108:	22d8      	movs	r2, #216
  28110a:	58b1      	ldr	r1, [r6, r2]
  28110c:	428b      	cmp	r3, r1
  28110e:	d900      	bls.n	281112 <_ZN6MemMgr5AllocEjPKci+0x76>
  281110:	50b3      	str	r3, [r6, r2]
  281112:	4640      	mov	r0, r8
  281114:	f0f5 fa38 	bl	376588 <malloc>
  281118:	e7ef      	b.n	2810fa <_ZN6MemMgr5AllocEjPKci+0x5e>
