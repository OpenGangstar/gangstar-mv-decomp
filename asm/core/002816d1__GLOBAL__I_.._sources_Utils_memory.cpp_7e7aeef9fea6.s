/* _GLOBAL__I_.._sources_Utils_memory.cpp
 * global constructors keyed to .._sources_Utils_memory.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 168
 * Address: 0x002816d1  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:memory.cpp
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: (109, 'memory.cpp')
 * Alias local source evidence: [(109, 'memory.cpp')]
 * Alias symbol indices: 168
 * Status: analysis listing
 */

002816d0 <_GLOBAL__I_.._sources_Utils_memory.cpp>:
  2816d0:	b570      	push	{r4, r5, r6, lr}
  2816d2:	4c0e      	ldr	r4, [pc, #56]	(28170c <_GLOBAL__I_.._sources_Utils_memory.cpp+0x3c>)
  2816d4:	4b0e      	ldr	r3, [pc, #56]	(281710 <_GLOBAL__I_.._sources_Utils_memory.cpp+0x40>)
  2816d6:	22fc      	movs	r2, #252
  2816d8:	447c      	add	r4, pc
  2816da:	18e3      	adds	r3, r4, r3
  2816dc:	0592      	lsls	r2, r2, #22
  2816de:	669a      	str	r2, [r3, #104]
  2816e0:	66da      	str	r2, [r3, #108]
  2816e2:	671a      	str	r2, [r3, #112]
  2816e4:	20c8      	movs	r0, #200
  2816e6:	f7ff ffef 	bl	2816c8 <_Znaj>
  2816ea:	4b0a      	ldr	r3, [pc, #40]	(281714 <_GLOBAL__I_.._sources_Utils_memory.cpp+0x44>)
  2816ec:	58e3      	ldr	r3, [r4, r3]
  2816ee:	6018      	str	r0, [r3, #0]
  2816f0:	4b09      	ldr	r3, [pc, #36]	(281718 <_GLOBAL__I_.._sources_Utils_memory.cpp+0x48>)
  2816f2:	58e5      	ldr	r5, [r4, r3]
  2816f4:	1c28      	adds	r0, r5, #0
  2816f6:	f28f fa87 	bl	510c08 <_ZN3glf5MutexC1Ev>
  2816fa:	4b08      	ldr	r3, [pc, #32]	(28171c <_GLOBAL__I_.._sources_Utils_memory.cpp+0x4c>)
  2816fc:	1c28      	adds	r0, r5, #0
  2816fe:	58e1      	ldr	r1, [r4, r3]
  281700:	4b07      	ldr	r3, [pc, #28]	(281720 <_GLOBAL__I_.._sources_Utils_memory.cpp+0x50>)
  281702:	58e2      	ldr	r2, [r4, r3]
  281704:	f7fd e89e 	blx	27e844 <_stack+0x1fe844>
  281708:	bd70      	pop	{r4, r5, r6, pc}
  28170a:	46c0      	nop			(mov r8, r8)
  28170c:	003f24ac 	.word	0x003f24ac
  281710:	0000d590 	.word	0x0000d590
  281714:	00002260 	.word	0x00002260
  281718:	00002e3c 	.word	0x00002e3c
  28171c:	000020d4 	.word	0x000020d4
  281720:	00001220 	.word	0x00001220
