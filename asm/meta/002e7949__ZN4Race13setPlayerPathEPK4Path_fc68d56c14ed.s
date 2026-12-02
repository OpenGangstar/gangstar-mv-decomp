/* _ZN4Race13setPlayerPathEPK4Path
 * Race::setPlayerPath(Path const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67273
 * Address: 0x002e7949  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Race
 * Source file candidate: Race.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67273
 * Status: analysis listing
 */

002e7948 <_ZN4Race13setPlayerPathEPK4Path>:
  2e7948:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e794a:	4647      	mov	r7, r8
  2e794c:	b480      	push	{r7}
  2e794e:	4c29      	ldr	r4, [pc, #164]	(2e79f4 <_ZN4Race13setPlayerPathEPK4Path+0xac>)
  2e7950:	4f29      	ldr	r7, [pc, #164]	(2e79f8 <_ZN4Race13setPlayerPathEPK4Path+0xb0>)
  2e7952:	1c06      	adds	r6, r0, #0
  2e7954:	447c      	add	r4, pc
  2e7956:	59e5      	ldr	r5, [r4, r7]
  2e7958:	b084      	sub	sp, #16
  2e795a:	2200      	movs	r2, #0
  2e795c:	6828      	ldr	r0, [r5, #0]
  2e795e:	2301      	movs	r3, #1
  2e7960:	4688      	mov	r8, r1
  2e7962:	3004      	adds	r0, #4
  2e7964:	f024 fc1c 	bl	30c1a0 <_ZN9Character13setFollowPathEPK4Pathbi>
  2e7968:	682a      	ldr	r2, [r5, #0]
  2e796a:	23be      	movs	r3, #190
  2e796c:	00db      	lsls	r3, r3, #3
  2e796e:	2100      	movs	r1, #0
  2e7970:	50d1      	str	r1, [r2, r3]
  2e7972:	ad01      	add	r5, sp, #4
  2e7974:	2300      	movs	r3, #0
  2e7976:	606b      	str	r3, [r5, #4]
  2e7978:	60ab      	str	r3, [r5, #8]
  2e797a:	9301      	str	r3, [sp, #4]
  2e797c:	6873      	ldr	r3, [r6, #4]
  2e797e:	2b00      	cmp	r3, #0
  2e7980:	d02c      	beq.n	2e79dc <_ZN4Race13setPlayerPathEPK4Path+0x94>
  2e7982:	59e3      	ldr	r3, [r4, r7]
  2e7984:	4640      	mov	r0, r8
  2e7986:	681a      	ldr	r2, [r3, #0]
  2e7988:	23be      	movs	r3, #190
  2e798a:	00db      	lsls	r3, r3, #3
  2e798c:	58d1      	ldr	r1, [r2, r3]
  2e798e:	1c2a      	adds	r2, r5, #0
  2e7990:	f03f fa02 	bl	326d98 <_ZNK4Path11getWaypointEiRN6glitch4core8vector3dIfEE>
  2e7994:	2800      	cmp	r0, #0
  2e7996:	d012      	beq.n	2e79be <_ZN4Race13setPlayerPathEPK4Path+0x76>
  2e7998:	1c29      	adds	r1, r5, #0
  2e799a:	1c30      	adds	r0, r6, #0
  2e799c:	f7ff fcb8 	bl	2e7310 <_ZN4Race19setNextTurnRotationERKN6glitch4core8vector3dIfEE>
  2e79a0:	6870      	ldr	r0, [r6, #4]
  2e79a2:	23a8      	movs	r3, #168
  2e79a4:	6802      	ldr	r2, [r0, #0]
  2e79a6:	58d3      	ldr	r3, [r2, r3]
  2e79a8:	4798      	blx	r3
  2e79aa:	6870      	ldr	r0, [r6, #4]
  2e79ac:	1c29      	adds	r1, r5, #0
  2e79ae:	6803      	ldr	r3, [r0, #0]
  2e79b0:	6edb      	ldr	r3, [r3, #108]
  2e79b2:	4798      	blx	r3
  2e79b4:	6870      	ldr	r0, [r6, #4]
  2e79b6:	2101      	movs	r1, #1
  2e79b8:	2201      	movs	r2, #1
  2e79ba:	f7ce ffbf 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e79be:	59e2      	ldr	r2, [r4, r7]
  2e79c0:	23b4      	movs	r3, #180
  2e79c2:	00db      	lsls	r3, r3, #3
  2e79c4:	6811      	ldr	r1, [r2, #0]
  2e79c6:	2000      	movs	r0, #0
  2e79c8:	b004      	add	sp, #16
  2e79ca:	50c8      	str	r0, [r1, r3]
  2e79cc:	6811      	ldr	r1, [r2, #0]
  2e79ce:	4a0b      	ldr	r2, [pc, #44]	(2e79fc <_ZN4Race13setPlayerPathEPK4Path+0xb4>)
  2e79d0:	2301      	movs	r3, #1
  2e79d2:	425b      	negs	r3, r3
  2e79d4:	508b      	str	r3, [r1, r2]
  2e79d6:	bc04      	pop	{r2}
  2e79d8:	4690      	mov	r8, r2
  2e79da:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e79dc:	4808      	ldr	r0, [pc, #32]	(2e7a00 <_ZN4Race13setPlayerPathEPK4Path+0xb8>)
  2e79de:	1820      	adds	r0, r4, r0
  2e79e0:	f020 fade 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  2e79e4:	6070      	str	r0, [r6, #4]
  2e79e6:	4807      	ldr	r0, [pc, #28]	(2e7a04 <_ZN4Race13setPlayerPathEPK4Path+0xbc>)
  2e79e8:	1820      	adds	r0, r4, r0
  2e79ea:	f020 fad9 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  2e79ee:	60b0      	str	r0, [r6, #8]
  2e79f0:	e7c7      	b.n	2e7982 <_ZN4Race13setPlayerPathEPK4Path+0x3a>
  2e79f2:	46c0      	nop			(mov r8, r8)
  2e79f4:	0038c230 	.word	0x0038c230
  2e79f8:	00002844 	.word	0x00002844
  2e79fc:	000005a4 	.word	0x000005a4
  2e7a00:	fff48938 	.word	0xfff48938
  2e7a04:	fff48950 	.word	0xfff48950
