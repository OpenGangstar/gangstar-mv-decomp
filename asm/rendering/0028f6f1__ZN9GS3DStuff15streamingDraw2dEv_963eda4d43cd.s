/* _ZN9GS3DStuff15streamingDraw2dEv
 * GS3DStuff::streamingDraw2d()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69763
 * Address: 0x0028f6f1  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69763
 * Status: analysis listing
 */

0028f6f0 <_ZN9GS3DStuff15streamingDraw2dEv>:
  28f6f0:	b530      	push	{r4, r5, lr}
  28f6f2:	4b23      	ldr	r3, [pc, #140]	(28f780 <_ZN9GS3DStuff15streamingDraw2dEv+0x90>)
  28f6f4:	4a23      	ldr	r2, [pc, #140]	(28f784 <_ZN9GS3DStuff15streamingDraw2dEv+0x94>)
  28f6f6:	b089      	sub	sp, #36
  28f6f8:	447b      	add	r3, pc
  28f6fa:	589a      	ldr	r2, [r3, r2]
  28f6fc:	6812      	ldr	r2, [r2, #0]
  28f6fe:	2a02      	cmp	r2, #2
  28f700:	d03b      	beq.n	28f77a <_ZN9GS3DStuff15streamingDraw2dEv+0x8a>
  28f702:	2a03      	cmp	r2, #3
  28f704:	d02d      	beq.n	28f762 <_ZN9GS3DStuff15streamingDraw2dEv+0x72>
  28f706:	2a01      	cmp	r2, #1
  28f708:	d001      	beq.n	28f70e <_ZN9GS3DStuff15streamingDraw2dEv+0x1e>
  28f70a:	b009      	add	sp, #36
  28f70c:	bd30      	pop	{r4, r5, pc}
  28f70e:	4a1e      	ldr	r2, [pc, #120]	(28f788 <_ZN9GS3DStuff15streamingDraw2dEv+0x98>)
  28f710:	589a      	ldr	r2, [r3, r2]
  28f712:	6812      	ldr	r2, [r2, #0]
  28f714:	0210      	lsls	r0, r2, #8
  28f716:	1a80      	subs	r0, r0, r2
  28f718:	4a1c      	ldr	r2, [pc, #112]	(28f78c <_ZN9GS3DStuff15streamingDraw2dEv+0x9c>)
  28f71a:	589b      	ldr	r3, [r3, r2]
  28f71c:	6819      	ldr	r1, [r3, #0]
  28f71e:	f7ef e86e 	blx	27e7fc <_stack+0x1fe7fc>
  28f722:	2800      	cmp	r0, #0
  28f724:	ddf1      	ble.n	28f70a <_ZN9GS3DStuff15streamingDraw2dEv+0x1a>
  28f726:	0605      	lsls	r5, r0, #24
  28f728:	0e2d      	lsrs	r5, r5, #24
  28f72a:	f7f2 fe6d 	bl	282408 <_ZN11Application11GetInstanceEv>
  28f72e:	4b18      	ldr	r3, [pc, #96]	(28f790 <_ZN9GS3DStuff15streamingDraw2dEv+0xa0>)
  28f730:	a907      	add	r1, sp, #28
  28f732:	aa06      	add	r2, sp, #24
  28f734:	58c3      	ldr	r3, [r0, r3]
  28f736:	695c      	ldr	r4, [r3, #20]
  28f738:	f7f3 ffc8 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  28f73c:	aa05      	add	r2, sp, #20
  28f73e:	2300      	movs	r3, #0
  28f740:	70d5      	strb	r5, [r2, #3]
  28f742:	7013      	strb	r3, [r2, #0]
  28f744:	7053      	strb	r3, [r2, #1]
  28f746:	7093      	strb	r3, [r2, #2]
  28f748:	aa01      	add	r2, sp, #4
  28f74a:	6053      	str	r3, [r2, #4]
  28f74c:	9301      	str	r3, [sp, #4]
  28f74e:	9b07      	ldr	r3, [sp, #28]
  28f750:	1c20      	adds	r0, r4, #0
  28f752:	9905      	ldr	r1, [sp, #20]
  28f754:	6093      	str	r3, [r2, #8]
  28f756:	9b06      	ldr	r3, [sp, #24]
  28f758:	60d3      	str	r3, [r2, #12]
  28f75a:	2300      	movs	r3, #0
  28f75c:	f1d8 fdb4 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  28f760:	e7d3      	b.n	28f70a <_ZN9GS3DStuff15streamingDraw2dEv+0x1a>
  28f762:	4a09      	ldr	r2, [pc, #36]	(28f788 <_ZN9GS3DStuff15streamingDraw2dEv+0x98>)
  28f764:	589a      	ldr	r2, [r3, r2]
  28f766:	6812      	ldr	r2, [r2, #0]
  28f768:	0210      	lsls	r0, r2, #8
  28f76a:	1a10      	subs	r0, r2, r0
  28f76c:	4a07      	ldr	r2, [pc, #28]	(28f78c <_ZN9GS3DStuff15streamingDraw2dEv+0x9c>)
  28f76e:	589b      	ldr	r3, [r3, r2]
  28f770:	6819      	ldr	r1, [r3, #0]
  28f772:	f7ef e844 	blx	27e7fc <_stack+0x1fe7fc>
  28f776:	30ff      	adds	r0, #255
  28f778:	e7d3      	b.n	28f722 <_ZN9GS3DStuff15streamingDraw2dEv+0x32>
  28f77a:	25ff      	movs	r5, #255
  28f77c:	e7d5      	b.n	28f72a <_ZN9GS3DStuff15streamingDraw2dEv+0x3a>
  28f77e:	46c0      	nop			(mov r8, r8)
  28f780:	003e448c 	.word	0x003e448c
  28f784:	00000aa4 	.word	0x00000aa4
  28f788:	00002b64 	.word	0x00002b64
  28f78c:	00002244 	.word	0x00002244
  28f790:	000179bc 	.word	0x000179bc
