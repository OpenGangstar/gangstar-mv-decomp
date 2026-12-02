/* _ZN6MemMgrD1Ev
 * MemMgr::~MemMgr()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64013
 * Address: 0x002811d1  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemMgr
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64013
 * Status: analysis listing
 */

002811d0 <_ZN6MemMgrD1Ev>:
  2811d0:	b570      	push	{r4, r5, r6, lr}
  2811d2:	23c4      	movs	r3, #196
  2811d4:	58c5      	ldr	r5, [r0, r3]
  2811d6:	1c06      	adds	r6, r0, #0
  2811d8:	3d01      	subs	r5, #1
  2811da:	d40d      	bmi.n	2811f8 <_ZN6MemMgrD1Ev+0x28>
  2811dc:	006c      	lsls	r4, r5, #1
  2811de:	1964      	adds	r4, r4, r5
  2811e0:	00a4      	lsls	r4, r4, #2
  2811e2:	1904      	adds	r4, r0, r4
  2811e4:	3404      	adds	r4, #4
  2811e6:	68a0      	ldr	r0, [r4, #8]
  2811e8:	f7fe f988 	bl	27f4fc <destroy_mspace>
  2811ec:	6820      	ldr	r0, [r4, #0]
  2811ee:	f0f4 fcf7 	bl	375be0 <free>
  2811f2:	3c0c      	subs	r4, #12
  2811f4:	3d01      	subs	r5, #1
  2811f6:	d5f6      	bpl.n	2811e6 <_ZN6MemMgrD1Ev+0x16>
  2811f8:	2200      	movs	r2, #0
  2811fa:	23c4      	movs	r3, #196
  2811fc:	1c30      	adds	r0, r6, #0
  2811fe:	50f2      	str	r2, [r6, r3]
  281200:	bd70      	pop	{r4, r5, r6, pc}
