/* _GLOBAL__I_.._sources_Utils_CGameFactory.cpp
 * global constructors keyed to .._sources_Utils_CGameFactory.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 5510
 * Address: 0x002da99d  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:CGameFactory.cpp
 * Source file candidate: CGameFactory.cpp
 * Section: .text
 * Local source marker: (5474, 'CGameFactory.cpp')
 * Alias local source evidence: [(5474, 'CGameFactory.cpp')]
 * Alias symbol indices: 5510
 * Status: analysis listing
 */

002da99c <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp>:
  2da99c:	b510      	push	{r4, lr}
  2da99e:	4b0c      	ldr	r3, [pc, #48]	(2da9d0 <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp+0x34>)
  2da9a0:	4a0c      	ldr	r2, [pc, #48]	(2da9d4 <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp+0x38>)
  2da9a2:	21fc      	movs	r1, #252
  2da9a4:	447b      	add	r3, pc
  2da9a6:	189a      	adds	r2, r3, r2
  2da9a8:	0589      	lsls	r1, r1, #22
  2da9aa:	6011      	str	r1, [r2, #0]
  2da9ac:	6051      	str	r1, [r2, #4]
  2da9ae:	6091      	str	r1, [r2, #8]
  2da9b0:	4a09      	ldr	r2, [pc, #36]	(2da9d8 <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp+0x3c>)
  2da9b2:	5898      	ldr	r0, [r3, r2]
  2da9b4:	2200      	movs	r2, #0
  2da9b6:	6042      	str	r2, [r0, #4]
  2da9b8:	7002      	strb	r2, [r0, #0]
  2da9ba:	6102      	str	r2, [r0, #16]
  2da9bc:	4a07      	ldr	r2, [pc, #28]	(2da9dc <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp+0x40>)
  2da9be:	6080      	str	r0, [r0, #8]
  2da9c0:	60c0      	str	r0, [r0, #12]
  2da9c2:	5899      	ldr	r1, [r3, r2]
  2da9c4:	4a06      	ldr	r2, [pc, #24]	(2da9e0 <_GLOBAL__I_.._sources_Utils_CGameFactory.cpp+0x44>)
  2da9c6:	589a      	ldr	r2, [r3, r2]
  2da9c8:	f7a3 ef3c 	blx	27e844 <_stack+0x1fe844>
  2da9cc:	bd10      	pop	{r4, pc}
  2da9ce:	46c0      	nop			(mov r8, r8)
  2da9d0:	003991e0 	.word	0x003991e0
  2da9d4:	00431b4c 	.word	0x00431b4c
  2da9d8:	00001bb8 	.word	0x00001bb8
  2da9dc:	0000104c 	.word	0x0000104c
  2da9e0:	00001220 	.word	0x00001220
