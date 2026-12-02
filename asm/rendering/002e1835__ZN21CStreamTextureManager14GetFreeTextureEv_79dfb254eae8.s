/* _ZN21CStreamTextureManager14GetFreeTextureEv
 * CStreamTextureManager::GetFreeTexture()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56347
 * Address: 0x002e1835  Size: 0x13c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56347
 * Status: analysis listing
 */

002e1834 <_ZN21CStreamTextureManager14GetFreeTextureEv>:
  2e1834:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e1836:	4647      	mov	r7, r8
  2e1838:	b480      	push	{r7}
  2e183a:	68c5      	ldr	r5, [r0, #12]
  2e183c:	6907      	ldr	r7, [r0, #16]
  2e183e:	4e47      	ldr	r6, [pc, #284]	(2e195c <_ZN21CStreamTextureManager14GetFreeTextureEv+0x128>)
  2e1840:	b08c      	sub	sp, #48
  2e1842:	1b7f      	subs	r7, r7, r5
  2e1844:	10bf      	asrs	r7, r7, #2
  2e1846:	447e      	add	r6, pc
  2e1848:	1c04      	adds	r4, r0, #0
  2e184a:	2f00      	cmp	r7, #0
  2e184c:	d00e      	beq.n	2e186c <_ZN21CStreamTextureManager14GetFreeTextureEv+0x38>
  2e184e:	682a      	ldr	r2, [r5, #0]
  2e1850:	2300      	movs	r3, #0
  2e1852:	2100      	movs	r1, #0
  2e1854:	7a10      	ldrb	r0, [r2, #8]
  2e1856:	2800      	cmp	r0, #0
  2e1858:	d005      	beq.n	2e1866 <_ZN21CStreamTextureManager14GetFreeTextureEv+0x32>
  2e185a:	e057      	b.n	2e190c <_ZN21CStreamTextureManager14GetFreeTextureEv+0xd8>
  2e185c:	0099      	lsls	r1, r3, #2
  2e185e:	586a      	ldr	r2, [r5, r1]
  2e1860:	7a10      	ldrb	r0, [r2, #8]
  2e1862:	2800      	cmp	r0, #0
  2e1864:	d152      	bne.n	2e190c <_ZN21CStreamTextureManager14GetFreeTextureEv+0xd8>
  2e1866:	3301      	adds	r3, #1
  2e1868:	42bb      	cmp	r3, r7
  2e186a:	d3f7      	bcc.n	2e185c <_ZN21CStreamTextureManager14GetFreeTextureEv+0x28>
  2e186c:	493c      	ldr	r1, [pc, #240]	(2e1960 <_ZN21CStreamTextureManager14GetFreeTextureEv+0x12c>)
  2e186e:	22bf      	movs	r2, #191
  2e1870:	2301      	movs	r3, #1
  2e1872:	1871      	adds	r1, r6, r1
  2e1874:	200c      	movs	r0, #12
  2e1876:	f79f fe53 	bl	281520 <_Z11CustomAllocjPKcii>
  2e187a:	2300      	movs	r3, #0
  2e187c:	6003      	str	r3, [r0, #0]
  2e187e:	6043      	str	r3, [r0, #4]
  2e1880:	7203      	strb	r3, [r0, #8]
  2e1882:	1c05      	adds	r5, r0, #0
  2e1884:	f7a0 fdc0 	bl	282408 <_ZN11Application11GetInstanceEv>
  2e1888:	4b36      	ldr	r3, [pc, #216]	(2e1964 <_ZN21CStreamTextureManager14GetFreeTextureEv+0x130>)
  2e188a:	58c3      	ldr	r3, [r0, r3]
  2e188c:	691a      	ldr	r2, [r3, #16]
  2e188e:	23e0      	movs	r3, #224
  2e1890:	58d1      	ldr	r1, [r2, r3]
  2e1892:	4b35      	ldr	r3, [pc, #212]	(2e1968 <_ZN21CStreamTextureManager14GetFreeTextureEv+0x134>)
  2e1894:	2219      	movs	r2, #25
  2e1896:	58f3      	ldr	r3, [r6, r3]
  2e1898:	781f      	ldrb	r7, [r3, #0]
  2e189a:	2f00      	cmp	r7, #0
  2e189c:	d034      	beq.n	2e1908 <_ZN21CStreamTextureManager14GetFreeTextureEv+0xd4>
  2e189e:	ab03      	add	r3, sp, #12
  2e18a0:	605a      	str	r2, [r3, #4]
  2e18a2:	2201      	movs	r2, #1
  2e18a4:	60da      	str	r2, [r3, #12]
  2e18a6:	4694      	mov	ip, r2
  2e18a8:	2280      	movs	r2, #128
  2e18aa:	00d2      	lsls	r2, r2, #3
  2e18ac:	615a      	str	r2, [r3, #20]
  2e18ae:	611a      	str	r2, [r3, #16]
  2e18b0:	4662      	mov	r2, ip
  2e18b2:	619a      	str	r2, [r3, #24]
  2e18b4:	4a2d      	ldr	r2, [pc, #180]	(2e196c <_ZN21CStreamTextureManager14GetFreeTextureEv+0x138>)
  2e18b6:	2000      	movs	r0, #0
  2e18b8:	6098      	str	r0, [r3, #8]
  2e18ba:	7758      	strb	r0, [r3, #29]
  2e18bc:	7798      	strb	r0, [r3, #30]
  2e18be:	771f      	strb	r7, [r3, #28]
  2e18c0:	9003      	str	r0, [sp, #12]
  2e18c2:	9000      	str	r0, [sp, #0]
  2e18c4:	18b2      	adds	r2, r6, r2
  2e18c6:	a80b      	add	r0, sp, #44
  2e18c8:	f165 fb58 	bl	446f7c <_ZN6glitch5video15CTextureManager10addTextureEPKcRKNS0_12STextureDescEb>
  2e18cc:	9b0b      	ldr	r3, [sp, #44]
  2e18ce:	602b      	str	r3, [r5, #0]
  2e18d0:	980b      	ldr	r0, [sp, #44]
  2e18d2:	2800      	cmp	r0, #0
  2e18d4:	d001      	beq.n	2e18da <_ZN21CStreamTextureManager14GetFreeTextureEv+0xa6>
  2e18d6:	f7a0 fc09 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2e18da:	2300      	movs	r3, #0
  2e18dc:	722b      	strb	r3, [r5, #8]
  2e18de:	6922      	ldr	r2, [r4, #16]
  2e18e0:	68e3      	ldr	r3, [r4, #12]
  2e18e2:	1ad3      	subs	r3, r2, r3
  2e18e4:	109b      	asrs	r3, r3, #2
  2e18e6:	606b      	str	r3, [r5, #4]
  2e18e8:	6926      	ldr	r6, [r4, #16]
  2e18ea:	6963      	ldr	r3, [r4, #20]
  2e18ec:	429e      	cmp	r6, r3
  2e18ee:	d012      	beq.n	2e1916 <_ZN21CStreamTextureManager14GetFreeTextureEv+0xe2>
  2e18f0:	6035      	str	r5, [r6, #0]
  2e18f2:	6923      	ldr	r3, [r4, #16]
  2e18f4:	68e7      	ldr	r7, [r4, #12]
  2e18f6:	3304      	adds	r3, #4
  2e18f8:	6123      	str	r3, [r4, #16]
  2e18fa:	686b      	ldr	r3, [r5, #4]
  2e18fc:	009b      	lsls	r3, r3, #2
  2e18fe:	59d8      	ldr	r0, [r3, r7]
  2e1900:	b00c      	add	sp, #48
  2e1902:	bc04      	pop	{r2}
  2e1904:	4690      	mov	r8, r2
  2e1906:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e1908:	220d      	movs	r2, #13
  2e190a:	e7c8      	b.n	2e189e <_ZN21CStreamTextureManager14GetFreeTextureEv+0x6a>
  2e190c:	2300      	movs	r3, #0
  2e190e:	7213      	strb	r3, [r2, #8]
  2e1910:	68e3      	ldr	r3, [r4, #12]
  2e1912:	5858      	ldr	r0, [r3, r1]
  2e1914:	e7f4      	b.n	2e1900 <_ZN21CStreamTextureManager14GetFreeTextureEv+0xcc>
  2e1916:	68e3      	ldr	r3, [r4, #12]
  2e1918:	2201      	movs	r2, #1
  2e191a:	1af3      	subs	r3, r6, r3
  2e191c:	109b      	asrs	r3, r3, #2
  2e191e:	2b00      	cmp	r3, #0
  2e1920:	d000      	beq.n	2e1924 <_ZN21CStreamTextureManager14GetFreeTextureEv+0xf0>
  2e1922:	1c1a      	adds	r2, r3, #0
  2e1924:	18d3      	adds	r3, r2, r3
  2e1926:	009b      	lsls	r3, r3, #2
  2e1928:	1c18      	adds	r0, r3, #0
  2e192a:	4698      	mov	r8, r3
  2e192c:	f79f febc 	bl	2816a8 <_Z11CustomAllocj>
  2e1930:	68e1      	ldr	r1, [r4, #12]
  2e1932:	1c07      	adds	r7, r0, #0
  2e1934:	1a76      	subs	r6, r6, r1
  2e1936:	2e00      	cmp	r6, #0
  2e1938:	d003      	beq.n	2e1942 <_ZN21CStreamTextureManager14GetFreeTextureEv+0x10e>
  2e193a:	1c32      	adds	r2, r6, #0
  2e193c:	f79c edfc 	blx	27e538 <_stack+0x1fe538>
  2e1940:	1980      	adds	r0, r0, r6
  2e1942:	1c06      	adds	r6, r0, #0
  2e1944:	c620      	stmia	r6!, {r5}
  2e1946:	68e0      	ldr	r0, [r4, #12]
  2e1948:	2100      	movs	r1, #0
  2e194a:	f79f fd35 	bl	2813b8 <_Z10CustomFreePvi>
  2e194e:	4642      	mov	r2, r8
  2e1950:	18bb      	adds	r3, r7, r2
  2e1952:	60e7      	str	r7, [r4, #12]
  2e1954:	6126      	str	r6, [r4, #16]
  2e1956:	6163      	str	r3, [r4, #20]
  2e1958:	e7cf      	b.n	2e18fa <_ZN21CStreamTextureManager14GetFreeTextureEv+0xc6>
  2e195a:	46c0      	nop			(mov r8, r8)
  2e195c:	0039233e 	.word	0x0039233e
  2e1960:	fff47b0c 	.word	0xfff47b0c
  2e1964:	000179bc 	.word	0x000179bc
  2e1968:	00001eec 	.word	0x00001eec
  2e196c:	fff47b60 	.word	0xfff47b60
