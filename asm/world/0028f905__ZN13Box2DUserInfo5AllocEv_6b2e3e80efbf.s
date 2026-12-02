/* _ZN13Box2DUserInfo5AllocEv
 * Box2DUserInfo::Alloc()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58875
 * Address: 0x0028f905  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Box2DUserInfo; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58875
 * Status: analysis listing
 */

0028f904 <_ZN13Box2DUserInfo5AllocEv>:
  28f904:	b570      	push	{r4, r5, r6, lr}
  28f906:	4b0d      	ldr	r3, [pc, #52]	(28f93c <_ZN13Box2DUserInfo5AllocEv+0x38>)
  28f908:	4a0d      	ldr	r2, [pc, #52]	(28f940 <_ZN13Box2DUserInfo5AllocEv+0x3c>)
  28f90a:	480e      	ldr	r0, [pc, #56]	(28f944 <_ZN13Box2DUserInfo5AllocEv+0x40>)
  28f90c:	447b      	add	r3, pc
  28f90e:	589a      	ldr	r2, [r3, r2]
  28f910:	4d0d      	ldr	r5, [pc, #52]	(28f948 <_ZN13Box2DUserInfo5AllocEv+0x44>)
  28f912:	5818      	ldr	r0, [r3, r0]
  28f914:	6811      	ldr	r1, [r2, #0]
  28f916:	3101      	adds	r1, #1
  28f918:	6011      	str	r1, [r2, #0]
  28f91a:	4a0c      	ldr	r2, [pc, #48]	(28f94c <_ZN13Box2DUserInfo5AllocEv+0x48>)
  28f91c:	589a      	ldr	r2, [r3, r2]
  28f91e:	595b      	ldr	r3, [r3, r5]
  28f920:	6811      	ldr	r1, [r2, #0]
  28f922:	681b      	ldr	r3, [r3, #0]
  28f924:	1840      	adds	r0, r0, r1
  28f926:	1c04      	adds	r4, r0, #0
  28f928:	3424      	adds	r4, #36
  28f92a:	42a3      	cmp	r3, r4
  28f92c:	d902      	bls.n	28f934 <_ZN13Box2DUserInfo5AllocEv+0x30>
  28f92e:	3124      	adds	r1, #36
  28f930:	6011      	str	r1, [r2, #0]
  28f932:	bd70      	pop	{r4, r5, r6, pc}
  28f934:	2024      	movs	r0, #36
  28f936:	f7f1 feb7 	bl	2816a8 <_Z11CustomAllocj>
  28f93a:	e7fa      	b.n	28f932 <_ZN13Box2DUserInfo5AllocEv+0x2e>
  28f93c:	003e4278 	.word	0x003e4278
  28f940:	00001348 	.word	0x00001348
  28f944:	000027ec 	.word	0x000027ec
  28f948:	000020f8 	.word	0x000020f8
  28f94c:	00002000 	.word	0x00002000
