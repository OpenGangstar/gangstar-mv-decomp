/* _ZN4Data19AnimationDescriptor4readEP11IStreamBase
 * Data::AnimationDescriptor::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72466
 * Address: 0x00332985  Size: 0x126
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:AnimationDescriptor:Data::AnimationDescriptor
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72466
 * Status: analysis listing
 */

00332984 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase>:
  332984:	b5f0      	push	{r4, r5, r6, r7, lr}
  332986:	1d07      	adds	r7, r0, #4
  332988:	b083      	sub	sp, #12
  33298a:	1c04      	adds	r4, r0, #0
  33298c:	1c0d      	adds	r5, r1, #0
  33298e:	1c08      	adds	r0, r1, #0
  332990:	1c39      	adds	r1, r7, #0
  332992:	f796 fb65 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332996:	2301      	movs	r3, #1
  332998:	9301      	str	r3, [sp, #4]
  33299a:	ae01      	add	r6, sp, #4
  33299c:	7833      	ldrb	r3, [r6, #0]
  33299e:	2b00      	cmp	r3, #0
  3329a0:	d10e      	bne.n	3329c0 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x3c>
  3329a2:	1de3      	adds	r3, r4, #7
  3329a4:	7819      	ldrb	r1, [r3, #0]
  3329a6:	783a      	ldrb	r2, [r7, #0]
  3329a8:	404a      	eors	r2, r1
  3329aa:	703a      	strb	r2, [r7, #0]
  3329ac:	7819      	ldrb	r1, [r3, #0]
  3329ae:	404a      	eors	r2, r1
  3329b0:	701a      	strb	r2, [r3, #0]
  3329b2:	7839      	ldrb	r1, [r7, #0]
  3329b4:	3b01      	subs	r3, #1
  3329b6:	404a      	eors	r2, r1
  3329b8:	703a      	strb	r2, [r7, #0]
  3329ba:	3701      	adds	r7, #1
  3329bc:	429f      	cmp	r7, r3
  3329be:	d3f1      	bcc.n	3329a4 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x20>
  3329c0:	1c27      	adds	r7, r4, #0
  3329c2:	3708      	adds	r7, #8
  3329c4:	1c28      	adds	r0, r5, #0
  3329c6:	1c39      	adds	r1, r7, #0
  3329c8:	f796 fb4a 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  3329cc:	2301      	movs	r3, #1
  3329ce:	9301      	str	r3, [sp, #4]
  3329d0:	7833      	ldrb	r3, [r6, #0]
  3329d2:	2b00      	cmp	r3, #0
  3329d4:	d10f      	bne.n	3329f6 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x72>
  3329d6:	1c23      	adds	r3, r4, #0
  3329d8:	330b      	adds	r3, #11
  3329da:	7819      	ldrb	r1, [r3, #0]
  3329dc:	783a      	ldrb	r2, [r7, #0]
  3329de:	404a      	eors	r2, r1
  3329e0:	703a      	strb	r2, [r7, #0]
  3329e2:	7819      	ldrb	r1, [r3, #0]
  3329e4:	404a      	eors	r2, r1
  3329e6:	701a      	strb	r2, [r3, #0]
  3329e8:	7839      	ldrb	r1, [r7, #0]
  3329ea:	3b01      	subs	r3, #1
  3329ec:	404a      	eors	r2, r1
  3329ee:	703a      	strb	r2, [r7, #0]
  3329f0:	3701      	adds	r7, #1
  3329f2:	429f      	cmp	r7, r3
  3329f4:	d3f1      	bcc.n	3329da <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x56>
  3329f6:	682b      	ldr	r3, [r5, #0]
  3329f8:	1c21      	adds	r1, r4, #0
  3329fa:	310c      	adds	r1, #12
  3329fc:	695f      	ldr	r7, [r3, #20]
  3329fe:	1c28      	adds	r0, r5, #0
  332a00:	2201      	movs	r2, #1
  332a02:	2300      	movs	r3, #0
  332a04:	47b8      	blx	r7
  332a06:	1c27      	adds	r7, r4, #0
  332a08:	3710      	adds	r7, #16
  332a0a:	1c28      	adds	r0, r5, #0
  332a0c:	1c39      	adds	r1, r7, #0
  332a0e:	f796 fb27 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332a12:	2301      	movs	r3, #1
  332a14:	9301      	str	r3, [sp, #4]
  332a16:	7833      	ldrb	r3, [r6, #0]
  332a18:	2b00      	cmp	r3, #0
  332a1a:	d10f      	bne.n	332a3c <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0xb8>
  332a1c:	1c23      	adds	r3, r4, #0
  332a1e:	3313      	adds	r3, #19
  332a20:	7819      	ldrb	r1, [r3, #0]
  332a22:	783a      	ldrb	r2, [r7, #0]
  332a24:	404a      	eors	r2, r1
  332a26:	703a      	strb	r2, [r7, #0]
  332a28:	7819      	ldrb	r1, [r3, #0]
  332a2a:	404a      	eors	r2, r1
  332a2c:	701a      	strb	r2, [r3, #0]
  332a2e:	7839      	ldrb	r1, [r7, #0]
  332a30:	3b01      	subs	r3, #1
  332a32:	404a      	eors	r2, r1
  332a34:	703a      	strb	r2, [r7, #0]
  332a36:	3701      	adds	r7, #1
  332a38:	429f      	cmp	r7, r3
  332a3a:	d3f1      	bcc.n	332a20 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x9c>
  332a3c:	1c27      	adds	r7, r4, #0
  332a3e:	3714      	adds	r7, #20
  332a40:	1c28      	adds	r0, r5, #0
  332a42:	1c39      	adds	r1, r7, #0
  332a44:	f796 fb0c 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332a48:	2301      	movs	r3, #1
  332a4a:	9301      	str	r3, [sp, #4]
  332a4c:	7833      	ldrb	r3, [r6, #0]
  332a4e:	2b00      	cmp	r3, #0
  332a50:	d10f      	bne.n	332a72 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0xee>
  332a52:	1c23      	adds	r3, r4, #0
  332a54:	3317      	adds	r3, #23
  332a56:	7819      	ldrb	r1, [r3, #0]
  332a58:	783a      	ldrb	r2, [r7, #0]
  332a5a:	404a      	eors	r2, r1
  332a5c:	703a      	strb	r2, [r7, #0]
  332a5e:	7819      	ldrb	r1, [r3, #0]
  332a60:	404a      	eors	r2, r1
  332a62:	701a      	strb	r2, [r3, #0]
  332a64:	7839      	ldrb	r1, [r7, #0]
  332a66:	3b01      	subs	r3, #1
  332a68:	404a      	eors	r2, r1
  332a6a:	703a      	strb	r2, [r7, #0]
  332a6c:	3701      	adds	r7, #1
  332a6e:	429f      	cmp	r7, r3
  332a70:	d3f1      	bcc.n	332a56 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0xd2>
  332a72:	1c27      	adds	r7, r4, #0
  332a74:	3718      	adds	r7, #24
  332a76:	1c28      	adds	r0, r5, #0
  332a78:	1c39      	adds	r1, r7, #0
  332a7a:	f796 faf1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  332a7e:	2301      	movs	r3, #1
  332a80:	9301      	str	r3, [sp, #4]
  332a82:	7833      	ldrb	r3, [r6, #0]
  332a84:	2b00      	cmp	r3, #0
  332a86:	d10e      	bne.n	332aa6 <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x122>
  332a88:	341b      	adds	r4, #27
  332a8a:	7822      	ldrb	r2, [r4, #0]
  332a8c:	783b      	ldrb	r3, [r7, #0]
  332a8e:	4053      	eors	r3, r2
  332a90:	703b      	strb	r3, [r7, #0]
  332a92:	7822      	ldrb	r2, [r4, #0]
  332a94:	4053      	eors	r3, r2
  332a96:	7023      	strb	r3, [r4, #0]
  332a98:	783a      	ldrb	r2, [r7, #0]
  332a9a:	3c01      	subs	r4, #1
  332a9c:	4053      	eors	r3, r2
  332a9e:	703b      	strb	r3, [r7, #0]
  332aa0:	3701      	adds	r7, #1
  332aa2:	42a7      	cmp	r7, r4
  332aa4:	d3f1      	bcc.n	332a8a <_ZN4Data19AnimationDescriptor4readEP11IStreamBase+0x106>
  332aa6:	b003      	add	sp, #12
  332aa8:	bdf0      	pop	{r4, r5, r6, r7, pc}
