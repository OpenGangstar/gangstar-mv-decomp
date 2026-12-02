/* _ZN16PhysicAttributes9InitWorldEv
 * PhysicAttributes::InitWorld()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68695
 * Address: 0x002a574d  Size: 0x17c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68695
 * Status: analysis listing
 */

002a574c <_ZN16PhysicAttributes9InitWorldEv>:
  2a574c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a574e:	4657      	mov	r7, sl
  2a5750:	4646      	mov	r6, r8
  2a5752:	b4c0      	push	{r6, r7}
  2a5754:	4b45      	ldr	r3, [pc, #276]	(2a586c <_ZN16PhysicAttributes9InitWorldEv+0x120>)
  2a5756:	b087      	sub	sp, #28
  2a5758:	466d      	mov	r5, sp
  2a575a:	4c45      	ldr	r4, [pc, #276]	(2a5870 <_ZN16PhysicAttributes9InitWorldEv+0x124>)
  2a575c:	9300      	str	r3, [sp, #0]
  2a575e:	606b      	str	r3, [r5, #4]
  2a5760:	4e44      	ldr	r6, [pc, #272]	(2a5874 <_ZN16PhysicAttributes9InitWorldEv+0x128>)
  2a5762:	4b45      	ldr	r3, [pc, #276]	(2a5878 <_ZN16PhysicAttributes9InitWorldEv+0x12c>)
  2a5764:	447c      	add	r4, pc
  2a5766:	19a6      	adds	r6, r4, r6
  2a5768:	aa04      	add	r2, sp, #16
  2a576a:	60ab      	str	r3, [r5, #8]
  2a576c:	60eb      	str	r3, [r5, #12]
  2a576e:	2300      	movs	r3, #0
  2a5770:	1c31      	adds	r1, r6, #0
  2a5772:	4690      	mov	r8, r2
  2a5774:	9304      	str	r3, [sp, #16]
  2a5776:	6053      	str	r3, [r2, #4]
  2a5778:	4840      	ldr	r0, [pc, #256]	(2a587c <_ZN16PhysicAttributes9InitWorldEv+0x130>)
  2a577a:	4a41      	ldr	r2, [pc, #260]	(2a5880 <_ZN16PhysicAttributes9InitWorldEv+0x134>)
  2a577c:	2301      	movs	r3, #1
  2a577e:	f7db fecf 	bl	281520 <_Z11CustomAllocjPKcii>
  2a5782:	4669      	mov	r1, sp
  2a5784:	4642      	mov	r2, r8
  2a5786:	2301      	movs	r3, #1
  2a5788:	1c07      	adds	r7, r0, #0
  2a578a:	f2c7 fb01 	bl	56cd90 <_ZN7b2WorldC1ERK6b2AABBRK6b2Vec2b>
  2a578e:	4b3d      	ldr	r3, [pc, #244]	(2a5884 <_ZN16PhysicAttributes9InitWorldEv+0x138>)
  2a5790:	2201      	movs	r2, #1
  2a5792:	2100      	movs	r1, #0
  2a5794:	58e5      	ldr	r5, [r4, r3]
  2a5796:	4b3c      	ldr	r3, [pc, #240]	(2a5888 <_ZN16PhysicAttributes9InitWorldEv+0x13c>)
  2a5798:	2004      	movs	r0, #4
  2a579a:	602f      	str	r7, [r5, #0]
  2a579c:	54fa      	strb	r2, [r7, r3]
  2a579e:	682a      	ldr	r2, [r5, #0]
  2a57a0:	3301      	adds	r3, #1
  2a57a2:	54d1      	strb	r1, [r2, r3]
  2a57a4:	1c31      	adds	r1, r6, #0
  2a57a6:	4a39      	ldr	r2, [pc, #228]	(2a588c <_ZN16PhysicAttributes9InitWorldEv+0x140>)
  2a57a8:	2301      	movs	r3, #1
  2a57aa:	f7db feb9 	bl	281520 <_Z11CustomAllocjPKcii>
  2a57ae:	4b38      	ldr	r3, [pc, #224]	(2a5890 <_ZN16PhysicAttributes9InitWorldEv+0x144>)
  2a57b0:	1c31      	adds	r1, r6, #0
  2a57b2:	4a38      	ldr	r2, [pc, #224]	(2a5894 <_ZN16PhysicAttributes9InitWorldEv+0x148>)
  2a57b4:	58e3      	ldr	r3, [r4, r3]
  2a57b6:	3308      	adds	r3, #8
  2a57b8:	6003      	str	r3, [r0, #0]
  2a57ba:	4b37      	ldr	r3, [pc, #220]	(2a5898 <_ZN16PhysicAttributes9InitWorldEv+0x14c>)
  2a57bc:	58e7      	ldr	r7, [r4, r3]
  2a57be:	2301      	movs	r3, #1
  2a57c0:	6038      	str	r0, [r7, #0]
  2a57c2:	2004      	movs	r0, #4
  2a57c4:	f7db feac 	bl	281520 <_Z11CustomAllocjPKcii>
  2a57c8:	4b34      	ldr	r3, [pc, #208]	(2a589c <_ZN16PhysicAttributes9InitWorldEv+0x150>)
  2a57ca:	1c31      	adds	r1, r6, #0
  2a57cc:	4a34      	ldr	r2, [pc, #208]	(2a58a0 <_ZN16PhysicAttributes9InitWorldEv+0x154>)
  2a57ce:	58e3      	ldr	r3, [r4, r3]
  2a57d0:	3308      	adds	r3, #8
  2a57d2:	6003      	str	r3, [r0, #0]
  2a57d4:	4b33      	ldr	r3, [pc, #204]	(2a58a4 <_ZN16PhysicAttributes9InitWorldEv+0x158>)
  2a57d6:	58e3      	ldr	r3, [r4, r3]
  2a57d8:	4698      	mov	r8, r3
  2a57da:	6018      	str	r0, [r3, #0]
  2a57dc:	2301      	movs	r3, #1
  2a57de:	2004      	movs	r0, #4
  2a57e0:	f7db fe9e 	bl	281520 <_Z11CustomAllocjPKcii>
  2a57e4:	4b30      	ldr	r3, [pc, #192]	(2a58a8 <_ZN16PhysicAttributes9InitWorldEv+0x15c>)
  2a57e6:	58e3      	ldr	r3, [r4, r3]
  2a57e8:	3308      	adds	r3, #8
  2a57ea:	6003      	str	r3, [r0, #0]
  2a57ec:	4b2f      	ldr	r3, [pc, #188]	(2a58ac <_ZN16PhysicAttributes9InitWorldEv+0x160>)
  2a57ee:	6839      	ldr	r1, [r7, #0]
  2a57f0:	58e3      	ldr	r3, [r4, r3]
  2a57f2:	6018      	str	r0, [r3, #0]
  2a57f4:	6828      	ldr	r0, [r5, #0]
  2a57f6:	469a      	mov	sl, r3
  2a57f8:	f2c6 fa8a 	bl	56bd10 <_ZN7b2World18SetContactListenerEP17b2ContactListener>
  2a57fc:	4643      	mov	r3, r8
  2a57fe:	6819      	ldr	r1, [r3, #0]
  2a5800:	6828      	ldr	r0, [r5, #0]
  2a5802:	f2c6 fa7f 	bl	56bd04 <_ZN7b2World16SetContactFilterEP15b2ContactFilter>
  2a5806:	4652      	mov	r2, sl
  2a5808:	6828      	ldr	r0, [r5, #0]
  2a580a:	6811      	ldr	r1, [r2, #0]
  2a580c:	f2c6 fa6e 	bl	56bcec <_ZN7b2World22SetDestructionListenerEP21b2DestructionListener>
  2a5810:	6829      	ldr	r1, [r5, #0]
  2a5812:	4b27      	ldr	r3, [pc, #156]	(2a58b0 <_ZN16PhysicAttributes9InitWorldEv+0x164>)
  2a5814:	4a27      	ldr	r2, [pc, #156]	(2a58b4 <_ZN16PhysicAttributes9InitWorldEv+0x168>)
  2a5816:	58e3      	ldr	r3, [r4, r3]
  2a5818:	588a      	ldr	r2, [r1, r2]
  2a581a:	601a      	str	r2, [r3, #0]
  2a581c:	4b26      	ldr	r3, [pc, #152]	(2a58b8 <_ZN16PhysicAttributes9InitWorldEv+0x16c>)
  2a581e:	58e5      	ldr	r5, [r4, r3]
  2a5820:	1c28      	adds	r0, r5, #0
  2a5822:	f7fd fe57 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a5826:	2399      	movs	r3, #153
  2a5828:	011b      	lsls	r3, r3, #4
  2a582a:	18e8      	adds	r0, r5, r3
  2a582c:	f7fd fe52 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a5830:	2299      	movs	r2, #153
  2a5832:	0152      	lsls	r2, r2, #5
  2a5834:	18a8      	adds	r0, r5, r2
  2a5836:	f7fd fe4d 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a583a:	4b20      	ldr	r3, [pc, #128]	(2a58bc <_ZN16PhysicAttributes9InitWorldEv+0x170>)
  2a583c:	18e8      	adds	r0, r5, r3
  2a583e:	f7fd fe49 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a5842:	2299      	movs	r2, #153
  2a5844:	0192      	lsls	r2, r2, #6
  2a5846:	18a8      	adds	r0, r5, r2
  2a5848:	f7fd fe44 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a584c:	1c31      	adds	r1, r6, #0
  2a584e:	4a1c      	ldr	r2, [pc, #112]	(2a58c0 <_ZN16PhysicAttributes9InitWorldEv+0x174>)
  2a5850:	2301      	movs	r3, #1
  2a5852:	2008      	movs	r0, #8
  2a5854:	f7db fe64 	bl	281520 <_Z11CustomAllocjPKcii>
  2a5858:	4b1a      	ldr	r3, [pc, #104]	(2a58c4 <_ZN16PhysicAttributes9InitWorldEv+0x178>)
  2a585a:	b007      	add	sp, #28
  2a585c:	6000      	str	r0, [r0, #0]
  2a585e:	58e3      	ldr	r3, [r4, r3]
  2a5860:	6040      	str	r0, [r0, #4]
  2a5862:	6018      	str	r0, [r3, #0]
  2a5864:	bc0c      	pop	{r2, r3}
  2a5866:	4690      	mov	r8, r2
  2a5868:	469a      	mov	sl, r3
  2a586a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a586c:	c4fa0000 	.word	0xc4fa0000
  2a5870:	003ce420 	.word	0x003ce420
  2a5874:	fff459bc 	.word	0xfff459bc
  2a5878:	44fa0000 	.word	0x44fa0000
  2a587c:	00019278 	.word	0x00019278
  2a5880:	00000cdf 	.word	0x00000cdf
  2a5884:	000012ac 	.word	0x000012ac
  2a5888:	00019275 	.word	0x00019275
  2a588c:	00000ce4 	.word	0x00000ce4
  2a5890:	00001da8 	.word	0x00001da8
  2a5894:	00000ce5 	.word	0x00000ce5
  2a5898:	000005e0 	.word	0x000005e0
  2a589c:	00001750 	.word	0x00001750
  2a58a0:	00000ce6 	.word	0x00000ce6
  2a58a4:	0000346c 	.word	0x0000346c
  2a58a8:	00001b00 	.word	0x00001b00
  2a58ac:	00001110 	.word	0x00001110
  2a58b0:	00001c10 	.word	0x00001c10
  2a58b4:	00019254 	.word	0x00019254
  2a58b8:	00000800 	.word	0x00000800
  2a58bc:	00001cb0 	.word	0x00001cb0
  2a58c0:	00000cf5 	.word	0x00000cf5
  2a58c4:	00001794 	.word	0x00001794
