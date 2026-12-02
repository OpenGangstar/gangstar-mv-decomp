/* _GLOBAL__I_.._sources_Debug_DebugConsole.cpp
 * global constructors keyed to .._sources_Debug_DebugConsole.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16995
 * Address: 0x003727c9  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:DebugConsole.cpp
 * Source file candidate: DebugConsole.cpp
 * Section: .text
 * Local source marker: (16947, 'DebugConsole.cpp')
 * Alias local source evidence: [(16947, 'DebugConsole.cpp')]
 * Alias symbol indices: 16995
 * Status: analysis listing
 */

003727c8 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp>:
  3727c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3727ca:	4647      	mov	r7, r8
  3727cc:	b480      	push	{r7}
  3727ce:	4c25      	ldr	r4, [pc, #148]	(372864 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0x9c>)
  3727d0:	4b25      	ldr	r3, [pc, #148]	(372868 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xa0>)
  3727d2:	22fc      	movs	r2, #252
  3727d4:	447c      	add	r4, pc
  3727d6:	18e3      	adds	r3, r4, r3
  3727d8:	0592      	lsls	r2, r2, #22
  3727da:	605a      	str	r2, [r3, #4]
  3727dc:	609a      	str	r2, [r3, #8]
  3727de:	60da      	str	r2, [r3, #12]
  3727e0:	4a22      	ldr	r2, [pc, #136]	(37286c <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xa4>)
  3727e2:	2109      	movs	r1, #9
  3727e4:	6159      	str	r1, [r3, #20]
  3727e6:	18a2      	adds	r2, r4, r2
  3727e8:	611a      	str	r2, [r3, #16]
  3727ea:	3224      	adds	r2, #36
  3727ec:	619a      	str	r2, [r3, #24]
  3727ee:	2221      	movs	r2, #33
  3727f0:	61da      	str	r2, [r3, #28]
  3727f2:	4a1f      	ldr	r2, [pc, #124]	(372870 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xa8>)
  3727f4:	2600      	movs	r6, #0
  3727f6:	18a2      	adds	r2, r4, r2
  3727f8:	3228      	adds	r2, #40
  3727fa:	621a      	str	r2, [r3, #32]
  3727fc:	2212      	movs	r2, #18
  3727fe:	625a      	str	r2, [r3, #36]
  372800:	4b1c      	ldr	r3, [pc, #112]	(372874 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xac>)
  372802:	58e5      	ldr	r5, [r4, r3]
  372804:	1c2b      	adds	r3, r5, #0
  372806:	3310      	adds	r3, #16
  372808:	616b      	str	r3, [r5, #20]
  37280a:	1c28      	adds	r0, r5, #0
  37280c:	612d      	str	r5, [r5, #16]
  37280e:	f7ff ffd9 	bl	3727c4 <_ZN9stlp_priv12_String_baseIcN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE17_M_allocate_blockEj.clone.3>
  372812:	692b      	ldr	r3, [r5, #16]
  372814:	1c28      	adds	r0, r5, #0
  372816:	701e      	strb	r6, [r3, #0]
  372818:	4b17      	ldr	r3, [pc, #92]	(372878 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xb0>)
  37281a:	58e3      	ldr	r3, [r4, r3]
  37281c:	4698      	mov	r8, r3
  37281e:	4b17      	ldr	r3, [pc, #92]	(37287c <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xb4>)
  372820:	4641      	mov	r1, r8
  372822:	58e7      	ldr	r7, [r4, r3]
  372824:	1c3a      	adds	r2, r7, #0
  372826:	f70c e80e 	blx	27e844 <_stack+0x1fe844>
  37282a:	4b15      	ldr	r3, [pc, #84]	(372880 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xb8>)
  37282c:	58e5      	ldr	r5, [r4, r3]
  37282e:	1c2b      	adds	r3, r5, #0
  372830:	3310      	adds	r3, #16
  372832:	616b      	str	r3, [r5, #20]
  372834:	1c28      	adds	r0, r5, #0
  372836:	612d      	str	r5, [r5, #16]
  372838:	f7ff ffc4 	bl	3727c4 <_ZN9stlp_priv12_String_baseIcN6glitch4core10SAllocatorIcLNS1_6memory13E_MEMORY_HINTE0EEEE17_M_allocate_blockEj.clone.3>
  37283c:	692b      	ldr	r3, [r5, #16]
  37283e:	4641      	mov	r1, r8
  372840:	1c3a      	adds	r2, r7, #0
  372842:	701e      	strb	r6, [r3, #0]
  372844:	1c28      	adds	r0, r5, #0
  372846:	f70b effe 	blx	27e844 <_stack+0x1fe844>
  37284a:	4b0e      	ldr	r3, [pc, #56]	(372884 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xbc>)
  37284c:	1c3a      	adds	r2, r7, #0
  37284e:	58e0      	ldr	r0, [r4, r3]
  372850:	4b0d      	ldr	r3, [pc, #52]	(372888 <_GLOBAL__I_.._sources_Debug_DebugConsole.cpp+0xc0>)
  372852:	6006      	str	r6, [r0, #0]
  372854:	6046      	str	r6, [r0, #4]
  372856:	6086      	str	r6, [r0, #8]
  372858:	58e1      	ldr	r1, [r4, r3]
  37285a:	f70b eff4 	blx	27e844 <_stack+0x1fe844>
  37285e:	bc04      	pop	{r2}
  372860:	4690      	mov	r8, r2
  372862:	bdf0      	pop	{r4, r5, r6, r7, pc}
  372864:	003013b0 	.word	0x003013b0
  372868:	0043749c 	.word	0x0043749c
  37286c:	fff51e60 	.word	0xfff51e60
  372870:	fff51ee0 	.word	0xfff51ee0
  372874:	000035d8 	.word	0x000035d8
  372878:	0000094c 	.word	0x0000094c
  37287c:	00001220 	.word	0x00001220
  372880:	00002040 	.word	0x00002040
  372884:	00001e88 	.word	0x00001e88
  372888:	00002dc8 	.word	0x00002dc8
