/* _ZN7Vehicle4initEv
 * Vehicle::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66941
 * Address: 0x0034e825  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66941
 * Status: analysis listing
 */

0034e824 <_ZN7Vehicle4initEv>:
  34e824:	b570      	push	{r4, r5, r6, lr}
  34e826:	2394      	movs	r3, #148
  34e828:	009b      	lsls	r3, r3, #2
  34e82a:	58c3      	ldr	r3, [r0, r3]
  34e82c:	1c04      	adds	r4, r0, #0
  34e82e:	2b00      	cmp	r3, #0
  34e830:	d04d      	beq.n	34e8ce <_ZN7Vehicle4initEv+0xaa>
  34e832:	2384      	movs	r3, #132
  34e834:	58e3      	ldr	r3, [r4, r3]
  34e836:	2b00      	cmp	r3, #0
  34e838:	dd0d      	ble.n	34e856 <_ZN7Vehicle4initEv+0x32>
  34e83a:	2200      	movs	r2, #0
  34e83c:	2300      	movs	r3, #0
  34e83e:	2688      	movs	r6, #136
  34e840:	2500      	movs	r5, #0
  34e842:	2084      	movs	r0, #132
  34e844:	59a1      	ldr	r1, [r4, r6]
  34e846:	3301      	adds	r3, #1
  34e848:	1889      	adds	r1, r1, r2
  34e84a:	3134      	adds	r1, #52
  34e84c:	700d      	strb	r5, [r1, #0]
  34e84e:	5821      	ldr	r1, [r4, r0]
  34e850:	3248      	adds	r2, #72
  34e852:	4299      	cmp	r1, r3
  34e854:	dcf6      	bgt.n	34e844 <_ZN7Vehicle4initEv+0x20>
  34e856:	4a1f      	ldr	r2, [pc, #124]	(34e8d4 <_ZN7Vehicle4initEv+0xb0>)
  34e858:	23f9      	movs	r3, #249
  34e85a:	009b      	lsls	r3, r3, #2
  34e85c:	2100      	movs	r1, #0
  34e85e:	50e1      	str	r1, [r4, r3]
  34e860:	2300      	movs	r3, #0
  34e862:	54a3      	strb	r3, [r4, r2]
  34e864:	3201      	adds	r2, #1
  34e866:	54a3      	strb	r3, [r4, r2]
  34e868:	22a9      	movs	r2, #169
  34e86a:	0092      	lsls	r2, r2, #2
  34e86c:	50a3      	str	r3, [r4, r2]
  34e86e:	22ab      	movs	r2, #171
  34e870:	0092      	lsls	r2, r2, #2
  34e872:	54a3      	strb	r3, [r4, r2]
  34e874:	22ad      	movs	r2, #173
  34e876:	0092      	lsls	r2, r2, #2
  34e878:	54a3      	strb	r3, [r4, r2]
  34e87a:	22e9      	movs	r2, #233
  34e87c:	0092      	lsls	r2, r2, #2
  34e87e:	50a3      	str	r3, [r4, r2]
  34e880:	23f5      	movs	r3, #245
  34e882:	009b      	lsls	r3, r3, #2
  34e884:	50e1      	str	r1, [r4, r3]
  34e886:	23a8      	movs	r3, #168
  34e888:	009b      	lsls	r3, r3, #2
  34e88a:	58e2      	ldr	r2, [r4, r3]
  34e88c:	23c0      	movs	r3, #192
  34e88e:	005b      	lsls	r3, r3, #1
  34e890:	58e3      	ldr	r3, [r4, r3]
  34e892:	0099      	lsls	r1, r3, #2
  34e894:	d402      	bmi.n	34e89c <_ZN7Vehicle4initEv+0x78>
  34e896:	23a7      	movs	r3, #167
  34e898:	009b      	lsls	r3, r3, #2
  34e89a:	50e2      	str	r2, [r4, r3]
  34e89c:	1c20      	adds	r0, r4, #0
  34e89e:	2100      	movs	r1, #0
  34e8a0:	f7ff fd5e 	bl	34e360 <_ZN7Vehicle6repairEb>
  34e8a4:	23d4      	movs	r3, #212
  34e8a6:	2201      	movs	r2, #1
  34e8a8:	005b      	lsls	r3, r3, #1
  34e8aa:	54e2      	strb	r2, [r4, r3]
  34e8ac:	4b0a      	ldr	r3, [pc, #40]	(34e8d8 <_ZN7Vehicle4initEv+0xb4>)
  34e8ae:	2500      	movs	r5, #0
  34e8b0:	1c20      	adds	r0, r4, #0
  34e8b2:	54e5      	strb	r5, [r4, r3]
  34e8b4:	2100      	movs	r1, #0
  34e8b6:	f7ff fc1f 	bl	34e0f8 <_ZN7Vehicle5SetUvEb>
  34e8ba:	238a      	movs	r3, #138
  34e8bc:	005b      	lsls	r3, r3, #1
  34e8be:	50e5      	str	r5, [r4, r3]
  34e8c0:	23bc      	movs	r3, #188
  34e8c2:	009b      	lsls	r3, r3, #2
  34e8c4:	18e0      	adds	r0, r4, r3
  34e8c6:	2100      	movs	r1, #0
  34e8c8:	f7f7 f8c6 	bl	345a58 <_ZN7Vehicle13LightNodeInfo10SetVisibleEb>
  34e8cc:	bd70      	pop	{r4, r5, r6, pc}
  34e8ce:	f7fc fe45 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  34e8d2:	e7ae      	b.n	34e832 <_ZN7Vehicle4initEv+0xe>
  34e8d4:	00000225 	.word	0x00000225
  34e8d8:	00000125 	.word	0x00000125
