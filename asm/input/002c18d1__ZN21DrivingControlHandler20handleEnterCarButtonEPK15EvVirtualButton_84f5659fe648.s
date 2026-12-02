/* _ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton
 * DrivingControlHandler::handleEnterCarButton(EvVirtualButton const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53481
 * Address: 0x002c18d1  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:DrivingControlHandler
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53481
 * Status: analysis listing
 */

002c18d0 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton>:
  2c18d0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2c18d2:	4657      	mov	r7, sl
  2c18d4:	4646      	mov	r6, r8
  2c18d6:	b4c0      	push	{r6, r7}
  2c18d8:	4c2d      	ldr	r4, [pc, #180]	(2c1990 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xc0>)
  2c18da:	688b      	ldr	r3, [r1, #8]
  2c18dc:	1c05      	adds	r5, r0, #0
  2c18de:	447c      	add	r4, pc
  2c18e0:	2b02      	cmp	r3, #2
  2c18e2:	d003      	beq.n	2c18ec <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x1c>
  2c18e4:	bc0c      	pop	{r2, r3}
  2c18e6:	4690      	mov	r8, r2
  2c18e8:	469a      	mov	sl, r3
  2c18ea:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2c18ec:	2001      	movs	r0, #1
  2c18ee:	f022 fe7d 	bl	2e45ec <_ZN18SideMissionManager4stopEb>
  2c18f2:	686e      	ldr	r6, [r5, #4]
  2c18f4:	2389      	movs	r3, #137
  2c18f6:	009b      	lsls	r3, r3, #2
  2c18f8:	5cf3      	ldrb	r3, [r6, r3]
  2c18fa:	2b00      	cmp	r3, #0
  2c18fc:	d136      	bne.n	2c196c <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x9c>
  2c18fe:	6833      	ldr	r3, [r6, #0]
  2c1900:	2296      	movs	r2, #150
  2c1902:	0052      	lsls	r2, r2, #1
  2c1904:	589b      	ldr	r3, [r3, r2]
  2c1906:	4690      	mov	r8, r2
  2c1908:	469a      	mov	sl, r3
  2c190a:	4b22      	ldr	r3, [pc, #136]	(2c1994 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xc4>)
  2c190c:	58e7      	ldr	r7, [r4, r3]
  2c190e:	683b      	ldr	r3, [r7, #0]
  2c1910:	1d18      	adds	r0, r3, #4
  2c1912:	685b      	ldr	r3, [r3, #4]
  2c1914:	6fdb      	ldr	r3, [r3, #124]
  2c1916:	4798      	blx	r3
  2c1918:	2101      	movs	r1, #1
  2c191a:	1c02      	adds	r2, r0, #0
  2c191c:	1c30      	adds	r0, r6, #0
  2c191e:	47d0      	blx	sl
  2c1920:	2800      	cmp	r0, #0
  2c1922:	d119      	bne.n	2c1958 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x88>
  2c1924:	686e      	ldr	r6, [r5, #4]
  2c1926:	4642      	mov	r2, r8
  2c1928:	6833      	ldr	r3, [r6, #0]
  2c192a:	589b      	ldr	r3, [r3, r2]
  2c192c:	4698      	mov	r8, r3
  2c192e:	683b      	ldr	r3, [r7, #0]
  2c1930:	1d18      	adds	r0, r3, #4
  2c1932:	685b      	ldr	r3, [r3, #4]
  2c1934:	6fdb      	ldr	r3, [r3, #124]
  2c1936:	4798      	blx	r3
  2c1938:	2100      	movs	r1, #0
  2c193a:	1c02      	adds	r2, r0, #0
  2c193c:	1c30      	adds	r0, r6, #0
  2c193e:	47c0      	blx	r8
  2c1940:	2800      	cmp	r0, #0
  2c1942:	d11a      	bne.n	2c197a <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xaa>
  2c1944:	686a      	ldr	r2, [r5, #4]
  2c1946:	23a0      	movs	r3, #160
  2c1948:	009b      	lsls	r3, r3, #2
  2c194a:	58d0      	ldr	r0, [r2, r3]
  2c194c:	4b12      	ldr	r3, [pc, #72]	(2c1998 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0xc8>)
  2c194e:	58e3      	ldr	r3, [r4, r3]
  2c1950:	8819      	ldrh	r1, [r3, #0]
  2c1952:	f054 fee9 	bl	316728 <_ZN9Character25teleportToNearestTriangleEt>
  2c1956:	e7c5      	b.n	2c18e4 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c1958:	f08f fa88 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c195c:	2100      	movs	r1, #0
  2c195e:	f08f f929 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c1962:	6838      	ldr	r0, [r7, #0]
  2c1964:	2101      	movs	r1, #1
  2c1966:	f067 fda1 	bl	3294ac <_ZN6Player11stopDrivingEb>
  2c196a:	e7bb      	b.n	2c18e4 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c196c:	1c30      	adds	r0, r6, #0
  2c196e:	f085 fff1 	bl	347954 <_ZNK7Vehicle9isInWaterEv>
  2c1972:	2800      	cmp	r0, #0
  2c1974:	d0b6      	beq.n	2c18e4 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c1976:	686e      	ldr	r6, [r5, #4]
  2c1978:	e7c1      	b.n	2c18fe <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x2e>
  2c197a:	f08f fa77 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c197e:	2100      	movs	r1, #0
  2c1980:	f08f f918 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  2c1984:	6838      	ldr	r0, [r7, #0]
  2c1986:	2100      	movs	r1, #0
  2c1988:	f067 fd90 	bl	3294ac <_ZN6Player11stopDrivingEb>
  2c198c:	e7aa      	b.n	2c18e4 <_ZN21DrivingControlHandler20handleEnterCarButtonEPK15EvVirtualButton+0x14>
  2c198e:	46c0      	nop			(mov r8, r8)
  2c1990:	003b22a6 	.word	0x003b22a6
  2c1994:	00002844 	.word	0x00002844
  2c1998:	00001b2c 	.word	0x00001b2c
