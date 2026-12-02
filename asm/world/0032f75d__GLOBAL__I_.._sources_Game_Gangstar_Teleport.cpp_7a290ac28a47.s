/* _GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp
 * global constructors keyed to .._sources_Game_Gangstar_Teleport.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13273
 * Address: 0x0032f75d  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Teleport.cpp
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: (13255, 'Teleport.cpp')
 * Alias local source evidence: [(13255, 'Teleport.cpp')]
 * Alias symbol indices: 13273
 * Status: analysis listing
 */

0032f75c <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp>:
  32f75c:	b510      	push	{r4, lr}
  32f75e:	4b12      	ldr	r3, [pc, #72]	(32f7a8 <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x4c>)
  32f760:	4a12      	ldr	r2, [pc, #72]	(32f7ac <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x50>)
  32f762:	21fc      	movs	r1, #252
  32f764:	447b      	add	r3, pc
  32f766:	189a      	adds	r2, r3, r2
  32f768:	0589      	lsls	r1, r1, #22
  32f76a:	6011      	str	r1, [r2, #0]
  32f76c:	6051      	str	r1, [r2, #4]
  32f76e:	6091      	str	r1, [r2, #8]
  32f770:	490f      	ldr	r1, [pc, #60]	(32f7b0 <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x54>)
  32f772:	2009      	movs	r0, #9
  32f774:	6110      	str	r0, [r2, #16]
  32f776:	1859      	adds	r1, r3, r1
  32f778:	60d1      	str	r1, [r2, #12]
  32f77a:	3124      	adds	r1, #36
  32f77c:	6151      	str	r1, [r2, #20]
  32f77e:	2121      	movs	r1, #33
  32f780:	6191      	str	r1, [r2, #24]
  32f782:	490c      	ldr	r1, [pc, #48]	(32f7b4 <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x58>)
  32f784:	1859      	adds	r1, r3, r1
  32f786:	3128      	adds	r1, #40
  32f788:	61d1      	str	r1, [r2, #28]
  32f78a:	2112      	movs	r1, #18
  32f78c:	6211      	str	r1, [r2, #32]
  32f78e:	4a0a      	ldr	r2, [pc, #40]	(32f7b8 <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x5c>)
  32f790:	5898      	ldr	r0, [r3, r2]
  32f792:	2200      	movs	r2, #0
  32f794:	6002      	str	r2, [r0, #0]
  32f796:	6042      	str	r2, [r0, #4]
  32f798:	6082      	str	r2, [r0, #8]
  32f79a:	4a08      	ldr	r2, [pc, #32]	(32f7bc <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x60>)
  32f79c:	5899      	ldr	r1, [r3, r2]
  32f79e:	4a08      	ldr	r2, [pc, #32]	(32f7c0 <_GLOBAL__I_.._sources_Game_Gangstar_Teleport.cpp+0x64>)
  32f7a0:	589a      	ldr	r2, [r3, r2]
  32f7a2:	f74f e850 	blx	27e844 <_stack+0x1fe844>
  32f7a6:	bd10      	pop	{r4, pc}
  32f7a8:	00344420 	.word	0x00344420
  32f7ac:	00433b18 	.word	0x00433b18
  32f7b0:	fff4a738 	.word	0xfff4a738
  32f7b4:	fff4a7b8 	.word	0xfff4a7b8
  32f7b8:	00002c38 	.word	0x00002c38
  32f7bc:	00002fdc 	.word	0x00002fdc
  32f7c0:	00001220 	.word	0x00001220
