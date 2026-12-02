/* _ZN11ASpriteData5Frame4SwapEv
 * ASpriteData::Frame::Swap()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54900
 * Address: 0x0036580d  Size: 0x19a
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASpriteData
 * Source file candidate: ASpriteData.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54900
 * Status: analysis listing
 */

0036580c <_ZN11ASpriteData5Frame4SwapEv>:
  36580c:	b530      	push	{r4, r5, lr}
  36580e:	b083      	sub	sp, #12
  365810:	2301      	movs	r3, #1
  365812:	9301      	str	r3, [sp, #4]
  365814:	a901      	add	r1, sp, #4
  365816:	780b      	ldrb	r3, [r1, #0]
  365818:	2b00      	cmp	r3, #0
  36581a:	d10f      	bne.n	36583c <_ZN11ASpriteData5Frame4SwapEv+0x30>
  36581c:	1c03      	adds	r3, r0, #0
  36581e:	1c42      	adds	r2, r0, #1
  365820:	7815      	ldrb	r5, [r2, #0]
  365822:	781c      	ldrb	r4, [r3, #0]
  365824:	406c      	eors	r4, r5
  365826:	701c      	strb	r4, [r3, #0]
  365828:	7815      	ldrb	r5, [r2, #0]
  36582a:	406c      	eors	r4, r5
  36582c:	7014      	strb	r4, [r2, #0]
  36582e:	781d      	ldrb	r5, [r3, #0]
  365830:	3a01      	subs	r2, #1
  365832:	406c      	eors	r4, r5
  365834:	701c      	strb	r4, [r3, #0]
  365836:	3301      	adds	r3, #1
  365838:	4293      	cmp	r3, r2
  36583a:	d3f1      	bcc.n	365820 <_ZN11ASpriteData5Frame4SwapEv+0x14>
  36583c:	2301      	movs	r3, #1
  36583e:	9301      	str	r3, [sp, #4]
  365840:	780b      	ldrb	r3, [r1, #0]
  365842:	2b00      	cmp	r3, #0
  365844:	d10f      	bne.n	365866 <_ZN11ASpriteData5Frame4SwapEv+0x5a>
  365846:	1c83      	adds	r3, r0, #2
  365848:	1cc2      	adds	r2, r0, #3
  36584a:	7815      	ldrb	r5, [r2, #0]
  36584c:	781c      	ldrb	r4, [r3, #0]
  36584e:	406c      	eors	r4, r5
  365850:	701c      	strb	r4, [r3, #0]
  365852:	7815      	ldrb	r5, [r2, #0]
  365854:	406c      	eors	r4, r5
  365856:	7014      	strb	r4, [r2, #0]
  365858:	781d      	ldrb	r5, [r3, #0]
  36585a:	3a01      	subs	r2, #1
  36585c:	406c      	eors	r4, r5
  36585e:	701c      	strb	r4, [r3, #0]
  365860:	3301      	adds	r3, #1
  365862:	4293      	cmp	r3, r2
  365864:	d3f1      	bcc.n	36584a <_ZN11ASpriteData5Frame4SwapEv+0x3e>
  365866:	2301      	movs	r3, #1
  365868:	9301      	str	r3, [sp, #4]
  36586a:	780b      	ldrb	r3, [r1, #0]
  36586c:	2b00      	cmp	r3, #0
  36586e:	d10f      	bne.n	365890 <_ZN11ASpriteData5Frame4SwapEv+0x84>
  365870:	1d03      	adds	r3, r0, #4
  365872:	1dc2      	adds	r2, r0, #7
  365874:	7815      	ldrb	r5, [r2, #0]
  365876:	781c      	ldrb	r4, [r3, #0]
  365878:	406c      	eors	r4, r5
  36587a:	701c      	strb	r4, [r3, #0]
  36587c:	7815      	ldrb	r5, [r2, #0]
  36587e:	406c      	eors	r4, r5
  365880:	7014      	strb	r4, [r2, #0]
  365882:	781d      	ldrb	r5, [r3, #0]
  365884:	3a01      	subs	r2, #1
  365886:	406c      	eors	r4, r5
  365888:	701c      	strb	r4, [r3, #0]
  36588a:	3301      	adds	r3, #1
  36588c:	4293      	cmp	r3, r2
  36588e:	d3f1      	bcc.n	365874 <_ZN11ASpriteData5Frame4SwapEv+0x68>
  365890:	2301      	movs	r3, #1
  365892:	9301      	str	r3, [sp, #4]
  365894:	780b      	ldrb	r3, [r1, #0]
  365896:	2b00      	cmp	r3, #0
  365898:	d111      	bne.n	3658be <_ZN11ASpriteData5Frame4SwapEv+0xb2>
  36589a:	1c03      	adds	r3, r0, #0
  36589c:	1c02      	adds	r2, r0, #0
  36589e:	3308      	adds	r3, #8
  3658a0:	320b      	adds	r2, #11
  3658a2:	7815      	ldrb	r5, [r2, #0]
  3658a4:	781c      	ldrb	r4, [r3, #0]
  3658a6:	406c      	eors	r4, r5
  3658a8:	701c      	strb	r4, [r3, #0]
  3658aa:	7815      	ldrb	r5, [r2, #0]
  3658ac:	406c      	eors	r4, r5
  3658ae:	7014      	strb	r4, [r2, #0]
  3658b0:	781d      	ldrb	r5, [r3, #0]
  3658b2:	3a01      	subs	r2, #1
  3658b4:	406c      	eors	r4, r5
  3658b6:	701c      	strb	r4, [r3, #0]
  3658b8:	3301      	adds	r3, #1
  3658ba:	4293      	cmp	r3, r2
  3658bc:	d3f1      	bcc.n	3658a2 <_ZN11ASpriteData5Frame4SwapEv+0x96>
  3658be:	2301      	movs	r3, #1
  3658c0:	9301      	str	r3, [sp, #4]
  3658c2:	780b      	ldrb	r3, [r1, #0]
  3658c4:	2b00      	cmp	r3, #0
  3658c6:	d111      	bne.n	3658ec <_ZN11ASpriteData5Frame4SwapEv+0xe0>
  3658c8:	1c03      	adds	r3, r0, #0
  3658ca:	1c02      	adds	r2, r0, #0
  3658cc:	330c      	adds	r3, #12
  3658ce:	320f      	adds	r2, #15
  3658d0:	7815      	ldrb	r5, [r2, #0]
  3658d2:	781c      	ldrb	r4, [r3, #0]
  3658d4:	406c      	eors	r4, r5
  3658d6:	701c      	strb	r4, [r3, #0]
  3658d8:	7815      	ldrb	r5, [r2, #0]
  3658da:	406c      	eors	r4, r5
  3658dc:	7014      	strb	r4, [r2, #0]
  3658de:	781d      	ldrb	r5, [r3, #0]
  3658e0:	3a01      	subs	r2, #1
  3658e2:	406c      	eors	r4, r5
  3658e4:	701c      	strb	r4, [r3, #0]
  3658e6:	3301      	adds	r3, #1
  3658e8:	4293      	cmp	r3, r2
  3658ea:	d3f1      	bcc.n	3658d0 <_ZN11ASpriteData5Frame4SwapEv+0xc4>
  3658ec:	2301      	movs	r3, #1
  3658ee:	9301      	str	r3, [sp, #4]
  3658f0:	780b      	ldrb	r3, [r1, #0]
  3658f2:	2b00      	cmp	r3, #0
  3658f4:	d111      	bne.n	36591a <_ZN11ASpriteData5Frame4SwapEv+0x10e>
  3658f6:	1c03      	adds	r3, r0, #0
  3658f8:	1c02      	adds	r2, r0, #0
  3658fa:	3310      	adds	r3, #16
  3658fc:	3213      	adds	r2, #19
  3658fe:	7815      	ldrb	r5, [r2, #0]
  365900:	781c      	ldrb	r4, [r3, #0]
  365902:	406c      	eors	r4, r5
  365904:	701c      	strb	r4, [r3, #0]
  365906:	7815      	ldrb	r5, [r2, #0]
  365908:	406c      	eors	r4, r5
  36590a:	7014      	strb	r4, [r2, #0]
  36590c:	781d      	ldrb	r5, [r3, #0]
  36590e:	3a01      	subs	r2, #1
  365910:	406c      	eors	r4, r5
  365912:	701c      	strb	r4, [r3, #0]
  365914:	3301      	adds	r3, #1
  365916:	4293      	cmp	r3, r2
  365918:	d3f1      	bcc.n	3658fe <_ZN11ASpriteData5Frame4SwapEv+0xf2>
  36591a:	2301      	movs	r3, #1
  36591c:	9301      	str	r3, [sp, #4]
  36591e:	780b      	ldrb	r3, [r1, #0]
  365920:	2b00      	cmp	r3, #0
  365922:	d111      	bne.n	365948 <_ZN11ASpriteData5Frame4SwapEv+0x13c>
  365924:	1c03      	adds	r3, r0, #0
  365926:	1c02      	adds	r2, r0, #0
  365928:	3314      	adds	r3, #20
  36592a:	3215      	adds	r2, #21
  36592c:	7815      	ldrb	r5, [r2, #0]
  36592e:	781c      	ldrb	r4, [r3, #0]
  365930:	406c      	eors	r4, r5
  365932:	701c      	strb	r4, [r3, #0]
  365934:	7815      	ldrb	r5, [r2, #0]
  365936:	406c      	eors	r4, r5
  365938:	7014      	strb	r4, [r2, #0]
  36593a:	781d      	ldrb	r5, [r3, #0]
  36593c:	3a01      	subs	r2, #1
  36593e:	406c      	eors	r4, r5
  365940:	701c      	strb	r4, [r3, #0]
  365942:	3301      	adds	r3, #1
  365944:	4293      	cmp	r3, r2
  365946:	d3f1      	bcc.n	36592c <_ZN11ASpriteData5Frame4SwapEv+0x120>
  365948:	2301      	movs	r3, #1
  36594a:	9301      	str	r3, [sp, #4]
  36594c:	780b      	ldrb	r3, [r1, #0]
  36594e:	2b00      	cmp	r3, #0
  365950:	d111      	bne.n	365976 <_ZN11ASpriteData5Frame4SwapEv+0x16a>
  365952:	1c03      	adds	r3, r0, #0
  365954:	1c02      	adds	r2, r0, #0
  365956:	3316      	adds	r3, #22
  365958:	3217      	adds	r2, #23
  36595a:	7815      	ldrb	r5, [r2, #0]
  36595c:	781c      	ldrb	r4, [r3, #0]
  36595e:	406c      	eors	r4, r5
  365960:	701c      	strb	r4, [r3, #0]
  365962:	7815      	ldrb	r5, [r2, #0]
  365964:	406c      	eors	r4, r5
  365966:	7014      	strb	r4, [r2, #0]
  365968:	781d      	ldrb	r5, [r3, #0]
  36596a:	3a01      	subs	r2, #1
  36596c:	406c      	eors	r4, r5
  36596e:	701c      	strb	r4, [r3, #0]
  365970:	3301      	adds	r3, #1
  365972:	4293      	cmp	r3, r2
  365974:	d3f1      	bcc.n	36595a <_ZN11ASpriteData5Frame4SwapEv+0x14e>
  365976:	2301      	movs	r3, #1
  365978:	9301      	str	r3, [sp, #4]
  36597a:	780b      	ldrb	r3, [r1, #0]
  36597c:	2b00      	cmp	r3, #0
  36597e:	d110      	bne.n	3659a2 <_ZN11ASpriteData5Frame4SwapEv+0x196>
  365980:	1c03      	adds	r3, r0, #0
  365982:	3318      	adds	r3, #24
  365984:	301b      	adds	r0, #27
  365986:	7801      	ldrb	r1, [r0, #0]
  365988:	781a      	ldrb	r2, [r3, #0]
  36598a:	404a      	eors	r2, r1
  36598c:	701a      	strb	r2, [r3, #0]
  36598e:	7801      	ldrb	r1, [r0, #0]
  365990:	404a      	eors	r2, r1
  365992:	7002      	strb	r2, [r0, #0]
  365994:	7819      	ldrb	r1, [r3, #0]
  365996:	3801      	subs	r0, #1
  365998:	404a      	eors	r2, r1
  36599a:	701a      	strb	r2, [r3, #0]
  36599c:	3301      	adds	r3, #1
  36599e:	4283      	cmp	r3, r0
  3659a0:	d3f1      	bcc.n	365986 <_ZN11ASpriteData5Frame4SwapEv+0x17a>
  3659a2:	b003      	add	sp, #12
  3659a4:	bd30      	pop	{r4, r5, pc}
