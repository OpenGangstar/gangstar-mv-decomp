/* _ZN12SoundManager4initEv
 * SoundManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61848
 * Address: 0x0036f819  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61848
 * Status: analysis listing
 */

0036f818 <_ZN12SoundManager4initEv>:
  36f818:	b5f0      	push	{r4, r5, r6, r7, lr}
  36f81a:	465f      	mov	r7, fp
  36f81c:	4656      	mov	r6, sl
  36f81e:	464d      	mov	r5, r9
  36f820:	4644      	mov	r4, r8
  36f822:	b4f0      	push	{r4, r5, r6, r7}
  36f824:	238c      	movs	r3, #140
  36f826:	009b      	lsls	r3, r3, #2
  36f828:	4f3c      	ldr	r7, [pc, #240]	(36f91c <_ZN12SoundManager4initEv+0x104>)
  36f82a:	58c2      	ldr	r2, [r0, r3]
  36f82c:	2502      	movs	r5, #2
  36f82e:	447f      	add	r7, pc
  36f830:	b091      	sub	sp, #68
  36f832:	1c04      	adds	r4, r0, #0
  36f834:	422a      	tst	r2, r5
  36f836:	d006      	beq.n	36f846 <_ZN12SoundManager4initEv+0x2e>
  36f838:	b011      	add	sp, #68
  36f83a:	bc3c      	pop	{r2, r3, r4, r5}
  36f83c:	4690      	mov	r8, r2
  36f83e:	4699      	mov	r9, r3
  36f840:	46a2      	mov	sl, r4
  36f842:	46ab      	mov	fp, r5
  36f844:	bdf0      	pop	{r4, r5, r6, r7, pc}
  36f846:	432a      	orrs	r2, r5
  36f848:	50c2      	str	r2, [r0, r3]
  36f84a:	f1d9 fdd1 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  36f84e:	2102      	movs	r1, #2
  36f850:	2204      	movs	r2, #4
  36f852:	9004      	str	r0, [sp, #16]
  36f854:	f1d9 f816 	bl	548884 <_ZN3vox9VoxEngine22Set3DGeneralParameteriEii>
  36f858:	9804      	ldr	r0, [sp, #16]
  36f85a:	2100      	movs	r1, #0
  36f85c:	4a30      	ldr	r2, [pc, #192]	(36f920 <_ZN12SoundManager4initEv+0x108>)
  36f85e:	f1d9 f821 	bl	5488a4 <_ZN3vox9VoxEngine22Set3DGeneralParameterfEif>
  36f862:	230a      	movs	r3, #10
  36f864:	9804      	ldr	r0, [sp, #16]
  36f866:	2101      	movs	r1, #1
  36f868:	4a2e      	ldr	r2, [pc, #184]	(36f924 <_ZN12SoundManager4initEv+0x10c>)
  36f86a:	9500      	str	r5, [sp, #0]
  36f86c:	f1d9 fcde 	bl	54922c <_ZN3vox9VoxEngine15SetPriorityBankEiiiNS_20PriorityBankBehaviorE>
  36f870:	2395      	movs	r3, #149
  36f872:	009b      	lsls	r3, r3, #2
  36f874:	58e3      	ldr	r3, [r4, r3]
  36f876:	2b00      	cmp	r3, #0
  36f878:	ddde      	ble.n	36f838 <_ZN12SoundManager4initEv+0x20>
  36f87a:	4b2b      	ldr	r3, [pc, #172]	(36f928 <_ZN12SoundManager4initEv+0x110>)
  36f87c:	4a2b      	ldr	r2, [pc, #172]	(36f92c <_ZN12SoundManager4initEv+0x114>)
  36f87e:	2500      	movs	r5, #0
  36f880:	19db      	adds	r3, r3, r7
  36f882:	469b      	mov	fp, r3
  36f884:	ab06      	add	r3, sp, #24
  36f886:	469a      	mov	sl, r3
  36f888:	4b29      	ldr	r3, [pc, #164]	(36f930 <_ZN12SoundManager4initEv+0x118>)
  36f88a:	4691      	mov	r9, r2
  36f88c:	2600      	movs	r6, #0
  36f88e:	18fb      	adds	r3, r7, r3
  36f890:	9303      	str	r3, [sp, #12]
  36f892:	4b28      	ldr	r3, [pc, #160]	(36f934 <_ZN12SoundManager4initEv+0x11c>)
  36f894:	18fb      	adds	r3, r7, r3
  36f896:	9305      	str	r3, [sp, #20]
  36f898:	4653      	mov	r3, sl
  36f89a:	46ba      	mov	sl, r7
  36f89c:	1c1f      	adds	r7, r3, #0
  36f89e:	1c29      	adds	r1, r5, #0
  36f8a0:	1c20      	adds	r0, r4, #0
  36f8a2:	f7fe fd69 	bl	36e378 <_ZN12SoundManager9_getResIdEi>
  36f8a6:	4652      	mov	r2, sl
  36f8a8:	444a      	add	r2, r9
  36f8aa:	6813      	ldr	r3, [r2, #0]
  36f8ac:	1c01      	adds	r1, r0, #0
  36f8ae:	6818      	ldr	r0, [r3, #0]
  36f8b0:	f712 f828 	bl	281904 <_ZN11FileManager11_GetDvdNameEi>
  36f8b4:	4659      	mov	r1, fp
  36f8b6:	4680      	mov	r8, r0
  36f8b8:	f70f eba8 	blx	27f00c <_stack+0x1ff00c>
  36f8bc:	2800      	cmp	r0, #0
  36f8be:	d026      	beq.n	36f90e <_ZN12SoundManager4initEv+0xf6>
  36f8c0:	2301      	movs	r3, #1
  36f8c2:	1c38      	adds	r0, r7, #0
  36f8c4:	1c21      	adds	r1, r4, #0
  36f8c6:	1c2a      	adds	r2, r5, #0
  36f8c8:	f7ff fc4e 	bl	36f168 <_ZN12SoundManager14_getDataHandleEib>
  36f8cc:	1c2b      	adds	r3, r5, #0
  36f8ce:	3bcf      	subs	r3, #207
  36f8d0:	2b34      	cmp	r3, #52
  36f8d2:	d809      	bhi.n	36f8e8 <_ZN12SoundManager4initEv+0xd0>
  36f8d4:	9a03      	ldr	r2, [sp, #12]
  36f8d6:	009b      	lsls	r3, r3, #2
  36f8d8:	58d3      	ldr	r3, [r2, r3]
  36f8da:	189b      	adds	r3, r3, r2
  36f8dc:	469f      	mov	pc, r3
  36f8de:	9804      	ldr	r0, [sp, #16]
  36f8e0:	1c39      	adds	r1, r7, #0
  36f8e2:	2201      	movs	r2, #1
  36f8e4:	f1d9 fbe6 	bl	5490b4 <_ZN3vox9VoxEngine17SetPriorityBankIdERNS_10DataHandleEi>
  36f8e8:	1c38      	adds	r0, r7, #0
  36f8ea:	f1de fabb 	bl	54de64 <_ZN3vox10DataHandleD1Ev>
  36f8ee:	0128      	lsls	r0, r5, #4
  36f8f0:	2300      	movs	r3, #0
  36f8f2:	69e1      	ldr	r1, [r4, #28]
  36f8f4:	009a      	lsls	r2, r3, #2
  36f8f6:	3301      	adds	r3, #1
  36f8f8:	188a      	adds	r2, r1, r2
  36f8fa:	5016      	str	r6, [r2, r0]
  36f8fc:	2b04      	cmp	r3, #4
  36f8fe:	d1f8      	bne.n	36f8f2 <_ZN12SoundManager4initEv+0xda>
  36f900:	2395      	movs	r3, #149
  36f902:	009b      	lsls	r3, r3, #2
  36f904:	58e3      	ldr	r3, [r4, r3]
  36f906:	3501      	adds	r5, #1
  36f908:	42ab      	cmp	r3, r5
  36f90a:	dcc8      	bgt.n	36f89e <_ZN12SoundManager4initEv+0x86>
  36f90c:	e794      	b.n	36f838 <_ZN12SoundManager4initEv+0x20>
  36f90e:	4640      	mov	r0, r8
  36f910:	9905      	ldr	r1, [sp, #20]
  36f912:	f70f eb7c 	blx	27f00c <_stack+0x1ff00c>
  36f916:	2800      	cmp	r0, #0
  36f918:	d1d2      	bne.n	36f8c0 <_ZN12SoundManager4initEv+0xa8>
  36f91a:	e7e8      	b.n	36f8ee <_ZN12SoundManager4initEv+0xd6>
  36f91c:	00304356 	.word	0x00304356
  36f920:	3f8ccccd 	.word	0x3f8ccccd
  36f924:	fffffc18 	.word	0xfffffc18
  36f928:	fff5182c 	.word	0xfff5182c
  36f92c:	00002900 	.word	0x00002900
  36f930:	fff516ec 	.word	0xfff516ec
  36f934:	fff518bc 	.word	0xfff518bc
