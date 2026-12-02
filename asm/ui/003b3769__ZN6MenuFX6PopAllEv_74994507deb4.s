/* _ZN6MenuFX6PopAllEv
 * MenuFX::PopAll()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69744
 * Address: 0x003b3769  Size: 0x86
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69744
 * Status: analysis listing
 */

003b3768 <_ZN6MenuFX6PopAllEv>:
  3b3768:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b376a:	4657      	mov	r7, sl
  3b376c:	464e      	mov	r6, r9
  3b376e:	4645      	mov	r5, r8
  3b3770:	b4e0      	push	{r5, r6, r7}
  3b3772:	268c      	movs	r6, #140
  3b3774:	0076      	lsls	r6, r6, #1
  3b3776:	5985      	ldr	r5, [r0, r6]
  3b3778:	1c04      	adds	r4, r0, #0
  3b377a:	2d00      	cmp	r5, #0
  3b377c:	dd27      	ble.n	3b37ce <_ZN6MenuFX6PopAllEv+0x66>
  3b377e:	218a      	movs	r1, #138
  3b3780:	0049      	lsls	r1, r1, #1
  3b3782:	1809      	adds	r1, r1, r0
  3b3784:	238e      	movs	r3, #142
  3b3786:	4689      	mov	r9, r1
  3b3788:	278a      	movs	r7, #138
  3b378a:	2202      	movs	r2, #2
  3b378c:	0059      	lsls	r1, r3, #1
  3b378e:	007f      	lsls	r7, r7, #1
  3b3790:	4692      	mov	sl, r2
  3b3792:	4688      	mov	r8, r1
  3b3794:	59e3      	ldr	r3, [r4, r7]
  3b3796:	3d01      	subs	r5, #1
  3b3798:	00ad      	lsls	r5, r5, #2
  3b379a:	58e8      	ldr	r0, [r5, r3]
  3b379c:	6803      	ldr	r3, [r0, #0]
  3b379e:	691b      	ldr	r3, [r3, #16]
  3b37a0:	4798      	blx	r3
  3b37a2:	59a1      	ldr	r1, [r4, r6]
  3b37a4:	59e2      	ldr	r2, [r4, r7]
  3b37a6:	238c      	movs	r3, #140
  3b37a8:	3901      	subs	r1, #1
  3b37aa:	0089      	lsls	r1, r1, #2
  3b37ac:	588a      	ldr	r2, [r1, r2]
  3b37ae:	4651      	mov	r1, sl
  3b37b0:	005b      	lsls	r3, r3, #1
  3b37b2:	6591      	str	r1, [r2, #88]
  3b37b4:	59a5      	ldr	r5, [r4, r6]
  3b37b6:	3d01      	subs	r5, #1
  3b37b8:	2d00      	cmp	r5, #0
  3b37ba:	d007      	beq.n	3b37cc <_ZN6MenuFX6PopAllEv+0x64>
  3b37bc:	4642      	mov	r2, r8
  3b37be:	58a3      	ldr	r3, [r4, r2]
  3b37c0:	429d      	cmp	r5, r3
  3b37c2:	dc0e      	bgt.n	3b37e2 <_ZN6MenuFX6PopAllEv+0x7a>
  3b37c4:	51a5      	str	r5, [r4, r6]
  3b37c6:	2d00      	cmp	r5, #0
  3b37c8:	dce4      	bgt.n	3b3794 <_ZN6MenuFX6PopAllEv+0x2c>
  3b37ca:	e000      	b.n	3b37ce <_ZN6MenuFX6PopAllEv+0x66>
  3b37cc:	50e5      	str	r5, [r4, r3]
  3b37ce:	6be3      	ldr	r3, [r4, #60]
  3b37d0:	1c20      	adds	r0, r4, #0
  3b37d2:	6919      	ldr	r1, [r3, #16]
  3b37d4:	f7fd f99e 	bl	3b0b14 <_ZN8RenderFX10SetContextEPN7gameswf9characterE>
  3b37d8:	bc1c      	pop	{r2, r3, r4}
  3b37da:	4690      	mov	r8, r2
  3b37dc:	4699      	mov	r9, r3
  3b37de:	46a2      	mov	sl, r4
  3b37e0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b37e2:	1069      	asrs	r1, r5, #1
  3b37e4:	1949      	adds	r1, r1, r5
  3b37e6:	4648      	mov	r0, r9
  3b37e8:	f7fd fa06 	bl	3b0bf8 <_ZN7gameswf5arrayIPN6MenuFX5StateEE7reserveEi>
  3b37ec:	e7ea      	b.n	3b37c4 <_ZN6MenuFX6PopAllEv+0x5c>
