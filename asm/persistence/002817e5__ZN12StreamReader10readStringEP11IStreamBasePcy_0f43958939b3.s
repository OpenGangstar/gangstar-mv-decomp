/* _ZN12StreamReader10readStringEP11IStreamBasePcy
 * StreamReader::readString(IStreamBase*, char*, unsigned long long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61067
 * Address: 0x002817e5  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StreamReader
 * Source file candidate: StreamReader.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61067
 * Status: analysis listing
 */

002817e4 <_ZN12StreamReader10readStringEP11IStreamBasePcy>:
  2817e4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2817e6:	4647      	mov	r7, r8
  2817e8:	b480      	push	{r7}
  2817ea:	b084      	sub	sp, #16
  2817ec:	9200      	str	r2, [sp, #0]
  2817ee:	9301      	str	r3, [sp, #4]
  2817f0:	6803      	ldr	r3, [r0, #0]
  2817f2:	1c0f      	adds	r7, r1, #0
  2817f4:	a903      	add	r1, sp, #12
  2817f6:	695d      	ldr	r5, [r3, #20]
  2817f8:	2204      	movs	r2, #4
  2817fa:	2300      	movs	r3, #0
  2817fc:	1c04      	adds	r4, r0, #0
  2817fe:	47a8      	blx	r5
  281800:	9a03      	ldr	r2, [sp, #12]
  281802:	2501      	movs	r5, #1
  281804:	426d      	negs	r5, r5
  281806:	17ee      	asrs	r6, r5, #31
  281808:	4690      	mov	r8, r2
  28180a:	9a00      	ldr	r2, [sp, #0]
  28180c:	9b01      	ldr	r3, [sp, #4]
  28180e:	18ad      	adds	r5, r5, r2
  281810:	415e      	adcs	r6, r3
  281812:	2e00      	cmp	r6, #0
  281814:	d11a      	bne.n	28184c <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x68>
  281816:	4545      	cmp	r5, r8
  281818:	d818      	bhi.n	28184c <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x68>
  28181a:	6823      	ldr	r3, [r4, #0]
  28181c:	1c39      	adds	r1, r7, #0
  28181e:	1c20      	adds	r0, r4, #0
  281820:	695b      	ldr	r3, [r3, #20]
  281822:	1c2a      	adds	r2, r5, #0
  281824:	197f      	adds	r7, r7, r5
  281826:	469c      	mov	ip, r3
  281828:	1c33      	adds	r3, r6, #0
  28182a:	47e0      	blx	ip
  28182c:	2300      	movs	r3, #0
  28182e:	703b      	strb	r3, [r7, #0]
  281830:	9b01      	ldr	r3, [sp, #4]
  281832:	2000      	movs	r0, #0
  281834:	2b00      	cmp	r3, #0
  281836:	d102      	bne.n	28183e <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x5a>
  281838:	9a00      	ldr	r2, [sp, #0]
  28183a:	4542      	cmp	r2, r8
  28183c:	d900      	bls.n	281840 <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x5c>
  28183e:	2001      	movs	r0, #1
  281840:	b004      	add	sp, #16
  281842:	0600      	lsls	r0, r0, #24
  281844:	0e00      	lsrs	r0, r0, #24
  281846:	bc04      	pop	{r2}
  281848:	4690      	mov	r8, r2
  28184a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28184c:	2300      	movs	r3, #0
  28184e:	4645      	mov	r5, r8
  281850:	1c1e      	adds	r6, r3, #0
  281852:	e7e2      	b.n	28181a <_ZN12StreamReader10readStringEP11IStreamBasePcy+0x36>
