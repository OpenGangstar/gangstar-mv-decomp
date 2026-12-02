/* _ZN13ScriptManagerC2Ev
 * ScriptManager::ScriptManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69423
 * Address: 0x003097bd  Size: 0xb1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69423
 * Status: analysis listing
 */

003097bc <_ZN13ScriptManagerC2Ev>:
  3097bc:	b570      	push	{r4, r5, r6, lr}
  3097be:	4de0      	ldr	r5, [pc, #896]	(309b40 <_ZN13ScriptManagerC2Ev+0x384>)
  3097c0:	4be0      	ldr	r3, [pc, #896]	(309b44 <_ZN13ScriptManagerC2Ev+0x388>)
  3097c2:	2230      	movs	r2, #48
  3097c4:	447d      	add	r5, pc
  3097c6:	58eb      	ldr	r3, [r5, r3]
  3097c8:	2101      	movs	r1, #1
  3097ca:	6381      	str	r1, [r0, #56]
  3097cc:	3308      	adds	r3, #8
  3097ce:	6003      	str	r3, [r0, #0]
  3097d0:	2301      	movs	r3, #1
  3097d2:	425b      	negs	r3, r3
  3097d4:	6043      	str	r3, [r0, #4]
  3097d6:	2300      	movs	r3, #0
  3097d8:	5483      	strb	r3, [r0, r2]
  3097da:	2231      	movs	r2, #49
  3097dc:	5483      	strb	r3, [r0, r2]
  3097de:	2232      	movs	r2, #50
  3097e0:	5481      	strb	r1, [r0, r2]
  3097e2:	22c0      	movs	r2, #192
  3097e4:	0092      	lsls	r2, r2, #2
  3097e6:	5083      	str	r3, [r0, r2]
  3097e8:	22c1      	movs	r2, #193
  3097ea:	0092      	lsls	r2, r2, #2
  3097ec:	5083      	str	r3, [r0, r2]
  3097ee:	22c2      	movs	r2, #194
  3097f0:	0092      	lsls	r2, r2, #2
  3097f2:	5083      	str	r3, [r0, r2]
  3097f4:	22c3      	movs	r2, #195
  3097f6:	0092      	lsls	r2, r2, #2
  3097f8:	5083      	str	r3, [r0, r2]
  3097fa:	22c4      	movs	r2, #196
  3097fc:	0092      	lsls	r2, r2, #2
  3097fe:	5083      	str	r3, [r0, r2]
  309800:	22c5      	movs	r2, #197
  309802:	0092      	lsls	r2, r2, #2
  309804:	5083      	str	r3, [r0, r2]
  309806:	22c6      	movs	r2, #198
  309808:	0092      	lsls	r2, r2, #2
  30980a:	5083      	str	r3, [r0, r2]
  30980c:	22c7      	movs	r2, #199
  30980e:	0092      	lsls	r2, r2, #2
  309810:	5481      	strb	r1, [r0, r2]
  309812:	22c8      	movs	r2, #200
  309814:	0092      	lsls	r2, r2, #2
  309816:	5083      	str	r3, [r0, r2]
  309818:	22c9      	movs	r2, #201
  30981a:	0092      	lsls	r2, r2, #2
  30981c:	5083      	str	r3, [r0, r2]
  30981e:	6083      	str	r3, [r0, #8]
  309820:	60c3      	str	r3, [r0, #12]
  309822:	6103      	str	r3, [r0, #16]
  309824:	63c3      	str	r3, [r0, #60]
  309826:	6443      	str	r3, [r0, #68]
  309828:	23cc      	movs	r3, #204
  30982a:	009b      	lsls	r3, r3, #2
  30982c:	18c1      	adds	r1, r0, r3
  30982e:	1c04      	adds	r4, r0, #0
  309830:	2300      	movs	r3, #0
  309832:	2200      	movs	r2, #0
  309834:	50ca      	str	r2, [r1, r3]
  309836:	3310      	adds	r3, #16
  309838:	2b80      	cmp	r3, #128
  30983a:	d1fb      	bne.n	309834 <_ZN13ScriptManagerC2Ev+0x78>
  30983c:	23ec      	movs	r3, #236
  30983e:	009b      	lsls	r3, r3, #2
  309840:	2108      	movs	r1, #8
  309842:	50e1      	str	r1, [r4, r3]
  309844:	23ed      	movs	r3, #237
  309846:	009b      	lsls	r3, r3, #2
  309848:	50e2      	str	r2, [r4, r3]
  30984a:	21ba      	movs	r1, #186
  30984c:	23ee      	movs	r3, #238
  30984e:	009b      	lsls	r3, r3, #2
  309850:	0089      	lsls	r1, r1, #2
  309852:	54e2      	strb	r2, [r4, r3]
  309854:	1863      	adds	r3, r4, r1
  309856:	3108      	adds	r1, #8
  309858:	601a      	str	r2, [r3, #0]
  30985a:	605a      	str	r2, [r3, #4]
  30985c:	1863      	adds	r3, r4, r1
  30985e:	3108      	adds	r1, #8
  309860:	601a      	str	r2, [r3, #0]
  309862:	605a      	str	r2, [r3, #4]
  309864:	1863      	adds	r3, r4, r1
  309866:	601a      	str	r2, [r3, #0]
  309868:	605a      	str	r2, [r3, #4]
  30986a:	1c20      	adds	r0, r4, #0
  30986c:	22a8      	movs	r2, #168
  30986e:	2100      	movs	r1, #0
  309870:	0092      	lsls	r2, r2, #2
  309872:	3048      	adds	r0, #72
  309874:	f775 e870 	blx	27e958 <_stack+0x1fe958>
  309878:	23ef      	movs	r3, #239
  30987a:	009b      	lsls	r3, r3, #2
  30987c:	18e0      	adds	r0, r4, r3
  30987e:	2100      	movs	r1, #0
  309880:	2248      	movs	r2, #72
  309882:	f775 e86a 	blx	27e958 <_stack+0x1fe958>
  309886:	4bb0      	ldr	r3, [pc, #704]	(309b48 <_ZN13ScriptManagerC2Ev+0x38c>)
  309888:	2101      	movs	r1, #1
  30988a:	1c20      	adds	r0, r4, #0
  30988c:	58ea      	ldr	r2, [r5, r3]
  30988e:	f7fd f9f5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309892:	4bae      	ldr	r3, [pc, #696]	(309b4c <_ZN13ScriptManagerC2Ev+0x390>)
  309894:	2107      	movs	r1, #7
  309896:	1c20      	adds	r0, r4, #0
  309898:	58ea      	ldr	r2, [r5, r3]
  30989a:	f7fd f9ef 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30989e:	4bac      	ldr	r3, [pc, #688]	(309b50 <_ZN13ScriptManagerC2Ev+0x394>)
  3098a0:	2100      	movs	r1, #0
  3098a2:	1c20      	adds	r0, r4, #0
  3098a4:	58ea      	ldr	r2, [r5, r3]
  3098a6:	f7fd f9e9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098aa:	4baa      	ldr	r3, [pc, #680]	(309b54 <_ZN13ScriptManagerC2Ev+0x398>)
  3098ac:	2108      	movs	r1, #8
  3098ae:	1c20      	adds	r0, r4, #0
  3098b0:	58ea      	ldr	r2, [r5, r3]
  3098b2:	f7fd f9e3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098b6:	4ba8      	ldr	r3, [pc, #672]	(309b58 <_ZN13ScriptManagerC2Ev+0x39c>)
  3098b8:	2102      	movs	r1, #2
  3098ba:	1c20      	adds	r0, r4, #0
  3098bc:	58ea      	ldr	r2, [r5, r3]
  3098be:	f7fd f9dd 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098c2:	4ba6      	ldr	r3, [pc, #664]	(309b5c <_ZN13ScriptManagerC2Ev+0x3a0>)
  3098c4:	2103      	movs	r1, #3
  3098c6:	1c20      	adds	r0, r4, #0
  3098c8:	58ea      	ldr	r2, [r5, r3]
  3098ca:	f7fd f9d7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098ce:	4ba4      	ldr	r3, [pc, #656]	(309b60 <_ZN13ScriptManagerC2Ev+0x3a4>)
  3098d0:	2104      	movs	r1, #4
  3098d2:	1c20      	adds	r0, r4, #0
  3098d4:	58ea      	ldr	r2, [r5, r3]
  3098d6:	f7fd f9d1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098da:	4ba2      	ldr	r3, [pc, #648]	(309b64 <_ZN13ScriptManagerC2Ev+0x3a8>)
  3098dc:	2105      	movs	r1, #5
  3098de:	1c20      	adds	r0, r4, #0
  3098e0:	58ea      	ldr	r2, [r5, r3]
  3098e2:	f7fd f9cb 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098e6:	4ba0      	ldr	r3, [pc, #640]	(309b68 <_ZN13ScriptManagerC2Ev+0x3ac>)
  3098e8:	2106      	movs	r1, #6
  3098ea:	1c20      	adds	r0, r4, #0
  3098ec:	58ea      	ldr	r2, [r5, r3]
  3098ee:	f7fd f9c5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098f2:	4b9e      	ldr	r3, [pc, #632]	(309b6c <_ZN13ScriptManagerC2Ev+0x3b0>)
  3098f4:	210f      	movs	r1, #15
  3098f6:	1c20      	adds	r0, r4, #0
  3098f8:	58ea      	ldr	r2, [r5, r3]
  3098fa:	f7fd f9bf 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3098fe:	4b9c      	ldr	r3, [pc, #624]	(309b70 <_ZN13ScriptManagerC2Ev+0x3b4>)
  309900:	2110      	movs	r1, #16
  309902:	1c20      	adds	r0, r4, #0
  309904:	58ea      	ldr	r2, [r5, r3]
  309906:	f7fd f9b9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30990a:	4b9a      	ldr	r3, [pc, #616]	(309b74 <_ZN13ScriptManagerC2Ev+0x3b8>)
  30990c:	2111      	movs	r1, #17
  30990e:	1c20      	adds	r0, r4, #0
  309910:	58ea      	ldr	r2, [r5, r3]
  309912:	f7fd f9b3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309916:	4b98      	ldr	r3, [pc, #608]	(309b78 <_ZN13ScriptManagerC2Ev+0x3bc>)
  309918:	2112      	movs	r1, #18
  30991a:	1c20      	adds	r0, r4, #0
  30991c:	58ea      	ldr	r2, [r5, r3]
  30991e:	f7fd f9ad 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309922:	4b96      	ldr	r3, [pc, #600]	(309b7c <_ZN13ScriptManagerC2Ev+0x3c0>)
  309924:	210a      	movs	r1, #10
  309926:	1c20      	adds	r0, r4, #0
  309928:	58ea      	ldr	r2, [r5, r3]
  30992a:	f7fd f9a7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30992e:	4b94      	ldr	r3, [pc, #592]	(309b80 <_ZN13ScriptManagerC2Ev+0x3c4>)
  309930:	210b      	movs	r1, #11
  309932:	1c20      	adds	r0, r4, #0
  309934:	58ea      	ldr	r2, [r5, r3]
  309936:	f7fd f9a1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30993a:	4b92      	ldr	r3, [pc, #584]	(309b84 <_ZN13ScriptManagerC2Ev+0x3c8>)
  30993c:	210c      	movs	r1, #12
  30993e:	1c20      	adds	r0, r4, #0
  309940:	58ea      	ldr	r2, [r5, r3]
  309942:	f7fd f99b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309946:	4b90      	ldr	r3, [pc, #576]	(309b88 <_ZN13ScriptManagerC2Ev+0x3cc>)
  309948:	210d      	movs	r1, #13
  30994a:	1c20      	adds	r0, r4, #0
  30994c:	58ea      	ldr	r2, [r5, r3]
  30994e:	f7fd f995 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309952:	4b8e      	ldr	r3, [pc, #568]	(309b8c <_ZN13ScriptManagerC2Ev+0x3d0>)
  309954:	2113      	movs	r1, #19
  309956:	1c20      	adds	r0, r4, #0
  309958:	58ea      	ldr	r2, [r5, r3]
  30995a:	f7fd f98f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30995e:	4b8c      	ldr	r3, [pc, #560]	(309b90 <_ZN13ScriptManagerC2Ev+0x3d4>)
  309960:	2114      	movs	r1, #20
  309962:	1c20      	adds	r0, r4, #0
  309964:	58ea      	ldr	r2, [r5, r3]
  309966:	f7fd f989 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30996a:	4b8a      	ldr	r3, [pc, #552]	(309b94 <_ZN13ScriptManagerC2Ev+0x3d8>)
  30996c:	2115      	movs	r1, #21
  30996e:	1c20      	adds	r0, r4, #0
  309970:	58ea      	ldr	r2, [r5, r3]
  309972:	f7fd f983 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309976:	4b88      	ldr	r3, [pc, #544]	(309b98 <_ZN13ScriptManagerC2Ev+0x3dc>)
  309978:	2116      	movs	r1, #22
  30997a:	1c20      	adds	r0, r4, #0
  30997c:	58ea      	ldr	r2, [r5, r3]
  30997e:	f7fd f97d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309982:	4b86      	ldr	r3, [pc, #536]	(309b9c <_ZN13ScriptManagerC2Ev+0x3e0>)
  309984:	2117      	movs	r1, #23
  309986:	1c20      	adds	r0, r4, #0
  309988:	58ea      	ldr	r2, [r5, r3]
  30998a:	f7fd f977 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30998e:	4b84      	ldr	r3, [pc, #528]	(309ba0 <_ZN13ScriptManagerC2Ev+0x3e4>)
  309990:	2118      	movs	r1, #24
  309992:	1c20      	adds	r0, r4, #0
  309994:	58ea      	ldr	r2, [r5, r3]
  309996:	f7fd f971 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30999a:	4b82      	ldr	r3, [pc, #520]	(309ba4 <_ZN13ScriptManagerC2Ev+0x3e8>)
  30999c:	2119      	movs	r1, #25
  30999e:	1c20      	adds	r0, r4, #0
  3099a0:	58ea      	ldr	r2, [r5, r3]
  3099a2:	f7fd f96b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099a6:	4b80      	ldr	r3, [pc, #512]	(309ba8 <_ZN13ScriptManagerC2Ev+0x3ec>)
  3099a8:	211a      	movs	r1, #26
  3099aa:	1c20      	adds	r0, r4, #0
  3099ac:	58ea      	ldr	r2, [r5, r3]
  3099ae:	f7fd f965 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099b2:	4b7e      	ldr	r3, [pc, #504]	(309bac <_ZN13ScriptManagerC2Ev+0x3f0>)
  3099b4:	211b      	movs	r1, #27
  3099b6:	1c20      	adds	r0, r4, #0
  3099b8:	58ea      	ldr	r2, [r5, r3]
  3099ba:	f7fd f95f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099be:	4b7c      	ldr	r3, [pc, #496]	(309bb0 <_ZN13ScriptManagerC2Ev+0x3f4>)
  3099c0:	211c      	movs	r1, #28
  3099c2:	1c20      	adds	r0, r4, #0
  3099c4:	58ea      	ldr	r2, [r5, r3]
  3099c6:	f7fd f959 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099ca:	4b7a      	ldr	r3, [pc, #488]	(309bb4 <_ZN13ScriptManagerC2Ev+0x3f8>)
  3099cc:	211d      	movs	r1, #29
  3099ce:	1c20      	adds	r0, r4, #0
  3099d0:	58ea      	ldr	r2, [r5, r3]
  3099d2:	f7fd f953 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099d6:	4b78      	ldr	r3, [pc, #480]	(309bb8 <_ZN13ScriptManagerC2Ev+0x3fc>)
  3099d8:	211e      	movs	r1, #30
  3099da:	1c20      	adds	r0, r4, #0
  3099dc:	58ea      	ldr	r2, [r5, r3]
  3099de:	f7fd f94d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099e2:	4b76      	ldr	r3, [pc, #472]	(309bbc <_ZN13ScriptManagerC2Ev+0x400>)
  3099e4:	211f      	movs	r1, #31
  3099e6:	1c20      	adds	r0, r4, #0
  3099e8:	58ea      	ldr	r2, [r5, r3]
  3099ea:	f7fd f947 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099ee:	4b74      	ldr	r3, [pc, #464]	(309bc0 <_ZN13ScriptManagerC2Ev+0x404>)
  3099f0:	2120      	movs	r1, #32
  3099f2:	1c20      	adds	r0, r4, #0
  3099f4:	58ea      	ldr	r2, [r5, r3]
  3099f6:	f7fd f941 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  3099fa:	4b72      	ldr	r3, [pc, #456]	(309bc4 <_ZN13ScriptManagerC2Ev+0x408>)
  3099fc:	2121      	movs	r1, #33
  3099fe:	1c20      	adds	r0, r4, #0
  309a00:	58ea      	ldr	r2, [r5, r3]
  309a02:	f7fd f93b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a06:	4b70      	ldr	r3, [pc, #448]	(309bc8 <_ZN13ScriptManagerC2Ev+0x40c>)
  309a08:	2122      	movs	r1, #34
  309a0a:	1c20      	adds	r0, r4, #0
  309a0c:	58ea      	ldr	r2, [r5, r3]
  309a0e:	f7fd f935 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a12:	4b6e      	ldr	r3, [pc, #440]	(309bcc <_ZN13ScriptManagerC2Ev+0x410>)
  309a14:	2123      	movs	r1, #35
  309a16:	1c20      	adds	r0, r4, #0
  309a18:	58ea      	ldr	r2, [r5, r3]
  309a1a:	f7fd f92f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a1e:	4b6c      	ldr	r3, [pc, #432]	(309bd0 <_ZN13ScriptManagerC2Ev+0x414>)
  309a20:	2109      	movs	r1, #9
  309a22:	1c20      	adds	r0, r4, #0
  309a24:	58ea      	ldr	r2, [r5, r3]
  309a26:	f7fd f929 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a2a:	4b6a      	ldr	r3, [pc, #424]	(309bd4 <_ZN13ScriptManagerC2Ev+0x418>)
  309a2c:	2129      	movs	r1, #41
  309a2e:	1c20      	adds	r0, r4, #0
  309a30:	58ea      	ldr	r2, [r5, r3]
  309a32:	f7fd f923 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a36:	4b68      	ldr	r3, [pc, #416]	(309bd8 <_ZN13ScriptManagerC2Ev+0x41c>)
  309a38:	2124      	movs	r1, #36
  309a3a:	1c20      	adds	r0, r4, #0
  309a3c:	58ea      	ldr	r2, [r5, r3]
  309a3e:	f7fd f91d 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a42:	4b66      	ldr	r3, [pc, #408]	(309bdc <_ZN13ScriptManagerC2Ev+0x420>)
  309a44:	2125      	movs	r1, #37
  309a46:	1c20      	adds	r0, r4, #0
  309a48:	58ea      	ldr	r2, [r5, r3]
  309a4a:	f7fd f917 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a4e:	4b64      	ldr	r3, [pc, #400]	(309be0 <_ZN13ScriptManagerC2Ev+0x424>)
  309a50:	2126      	movs	r1, #38
  309a52:	1c20      	adds	r0, r4, #0
  309a54:	58ea      	ldr	r2, [r5, r3]
  309a56:	f7fd f911 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a5a:	4b62      	ldr	r3, [pc, #392]	(309be4 <_ZN13ScriptManagerC2Ev+0x428>)
  309a5c:	2127      	movs	r1, #39
  309a5e:	1c20      	adds	r0, r4, #0
  309a60:	58ea      	ldr	r2, [r5, r3]
  309a62:	f7fd f90b 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a66:	4b60      	ldr	r3, [pc, #384]	(309be8 <_ZN13ScriptManagerC2Ev+0x42c>)
  309a68:	2128      	movs	r1, #40
  309a6a:	1c20      	adds	r0, r4, #0
  309a6c:	58ea      	ldr	r2, [r5, r3]
  309a6e:	f7fd f905 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a72:	4b5e      	ldr	r3, [pc, #376]	(309bec <_ZN13ScriptManagerC2Ev+0x430>)
  309a74:	212a      	movs	r1, #42
  309a76:	1c20      	adds	r0, r4, #0
  309a78:	58ea      	ldr	r2, [r5, r3]
  309a7a:	f7fd f8ff 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a7e:	4b5c      	ldr	r3, [pc, #368]	(309bf0 <_ZN13ScriptManagerC2Ev+0x434>)
  309a80:	212b      	movs	r1, #43
  309a82:	1c20      	adds	r0, r4, #0
  309a84:	58ea      	ldr	r2, [r5, r3]
  309a86:	f7fd f8f9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a8a:	4b5a      	ldr	r3, [pc, #360]	(309bf4 <_ZN13ScriptManagerC2Ev+0x438>)
  309a8c:	212c      	movs	r1, #44
  309a8e:	1c20      	adds	r0, r4, #0
  309a90:	58ea      	ldr	r2, [r5, r3]
  309a92:	f7fd f8f3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309a96:	4b58      	ldr	r3, [pc, #352]	(309bf8 <_ZN13ScriptManagerC2Ev+0x43c>)
  309a98:	212d      	movs	r1, #45
  309a9a:	1c20      	adds	r0, r4, #0
  309a9c:	58ea      	ldr	r2, [r5, r3]
  309a9e:	f7fd f8ed 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309aa2:	4b56      	ldr	r3, [pc, #344]	(309bfc <_ZN13ScriptManagerC2Ev+0x440>)
  309aa4:	212e      	movs	r1, #46
  309aa6:	1c20      	adds	r0, r4, #0
  309aa8:	58ea      	ldr	r2, [r5, r3]
  309aaa:	f7fd f8e7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309aae:	4b54      	ldr	r3, [pc, #336]	(309c00 <_ZN13ScriptManagerC2Ev+0x444>)
  309ab0:	213f      	movs	r1, #63
  309ab2:	1c20      	adds	r0, r4, #0
  309ab4:	58ea      	ldr	r2, [r5, r3]
  309ab6:	f7fd f8e1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309aba:	4b52      	ldr	r3, [pc, #328]	(309c04 <_ZN13ScriptManagerC2Ev+0x448>)
  309abc:	2140      	movs	r1, #64
  309abe:	1c20      	adds	r0, r4, #0
  309ac0:	58ea      	ldr	r2, [r5, r3]
  309ac2:	f7fd f8db 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ac6:	4b50      	ldr	r3, [pc, #320]	(309c08 <_ZN13ScriptManagerC2Ev+0x44c>)
  309ac8:	2141      	movs	r1, #65
  309aca:	1c20      	adds	r0, r4, #0
  309acc:	58ea      	ldr	r2, [r5, r3]
  309ace:	f7fd f8d5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ad2:	4b4e      	ldr	r3, [pc, #312]	(309c0c <_ZN13ScriptManagerC2Ev+0x450>)
  309ad4:	2142      	movs	r1, #66
  309ad6:	1c20      	adds	r0, r4, #0
  309ad8:	58ea      	ldr	r2, [r5, r3]
  309ada:	f7fd f8cf 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ade:	4b4c      	ldr	r3, [pc, #304]	(309c10 <_ZN13ScriptManagerC2Ev+0x454>)
  309ae0:	212f      	movs	r1, #47
  309ae2:	1c20      	adds	r0, r4, #0
  309ae4:	58ea      	ldr	r2, [r5, r3]
  309ae6:	f7fd f8c9 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309aea:	4b4a      	ldr	r3, [pc, #296]	(309c14 <_ZN13ScriptManagerC2Ev+0x458>)
  309aec:	2130      	movs	r1, #48
  309aee:	1c20      	adds	r0, r4, #0
  309af0:	58ea      	ldr	r2, [r5, r3]
  309af2:	f7fd f8c3 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309af6:	4b48      	ldr	r3, [pc, #288]	(309c18 <_ZN13ScriptManagerC2Ev+0x45c>)
  309af8:	2131      	movs	r1, #49
  309afa:	1c20      	adds	r0, r4, #0
  309afc:	58ea      	ldr	r2, [r5, r3]
  309afe:	f7fd f8bd 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b02:	4b46      	ldr	r3, [pc, #280]	(309c1c <_ZN13ScriptManagerC2Ev+0x460>)
  309b04:	2132      	movs	r1, #50
  309b06:	1c20      	adds	r0, r4, #0
  309b08:	58ea      	ldr	r2, [r5, r3]
  309b0a:	f7fd f8b7 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b0e:	4b44      	ldr	r3, [pc, #272]	(309c20 <_ZN13ScriptManagerC2Ev+0x464>)
  309b10:	2133      	movs	r1, #51
  309b12:	1c20      	adds	r0, r4, #0
  309b14:	58ea      	ldr	r2, [r5, r3]
  309b16:	f7fd f8b1 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b1a:	4b42      	ldr	r3, [pc, #264]	(309c24 <_ZN13ScriptManagerC2Ev+0x468>)
  309b1c:	2134      	movs	r1, #52
  309b1e:	1c20      	adds	r0, r4, #0
  309b20:	58ea      	ldr	r2, [r5, r3]
  309b22:	f7fd f8ab 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b26:	4b40      	ldr	r3, [pc, #256]	(309c28 <_ZN13ScriptManagerC2Ev+0x46c>)
  309b28:	2135      	movs	r1, #53
  309b2a:	1c20      	adds	r0, r4, #0
  309b2c:	58ea      	ldr	r2, [r5, r3]
  309b2e:	f7fd f8a5 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b32:	4b3e      	ldr	r3, [pc, #248]	(309c2c <_ZN13ScriptManagerC2Ev+0x470>)
  309b34:	2136      	movs	r1, #54
  309b36:	1c20      	adds	r0, r4, #0
  309b38:	58ea      	ldr	r2, [r5, r3]
  309b3a:	f7fd f89f 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309b3e:	e077      	b.n	309c30 <_ZN13ScriptManagerC2Ev+0x474>
  309b40:	0036a3c0 	.word	0x0036a3c0
  309b44:	00001510 	.word	0x00001510
  309b48:	00001f68 	.word	0x00001f68
  309b4c:	00002234 	.word	0x00002234
  309b50:	00002a74 	.word	0x00002a74
  309b54:	0000354c 	.word	0x0000354c
  309b58:	0000087c 	.word	0x0000087c
  309b5c:	000016b8 	.word	0x000016b8
  309b60:	00002f58 	.word	0x00002f58
  309b64:	000008f4 	.word	0x000008f4
  309b68:	00000e14 	.word	0x00000e14
  309b6c:	0000132c 	.word	0x0000132c
  309b70:	00002658 	.word	0x00002658
  309b74:	00002838 	.word	0x00002838
  309b78:	00002c3c 	.word	0x00002c3c
  309b7c:	000022ac 	.word	0x000022ac
  309b80:	00000500 	.word	0x00000500
  309b84:	00000c78 	.word	0x00000c78
  309b88:	00002ebc 	.word	0x00002ebc
  309b8c:	00002db0 	.word	0x00002db0
  309b90:	0000335c 	.word	0x0000335c
  309b94:	00001b78 	.word	0x00001b78
  309b98:	00001ca0 	.word	0x00001ca0
  309b9c:	00003680 	.word	0x00003680
  309ba0:	000015c8 	.word	0x000015c8
  309ba4:	00000964 	.word	0x00000964
  309ba8:	000026c0 	.word	0x000026c0
  309bac:	0000290c 	.word	0x0000290c
  309bb0:	000014d8 	.word	0x000014d8
  309bb4:	00003578 	.word	0x00003578
  309bb8:	00001614 	.word	0x00001614
  309bbc:	00002810 	.word	0x00002810
  309bc0:	00002490 	.word	0x00002490
  309bc4:	000024f0 	.word	0x000024f0
  309bc8:	00001084 	.word	0x00001084
  309bcc:	00003190 	.word	0x00003190
  309bd0:	00002de0 	.word	0x00002de0
  309bd4:	00002c64 	.word	0x00002c64
  309bd8:	00002db8 	.word	0x00002db8
  309bdc:	00001a00 	.word	0x00001a00
  309be0:	00000988 	.word	0x00000988
  309be4:	00001b20 	.word	0x00001b20
  309be8:	000011c0 	.word	0x000011c0
  309bec:	0000118c 	.word	0x0000118c
  309bf0:	00002b10 	.word	0x00002b10
  309bf4:	00002a0c 	.word	0x00002a0c
  309bf8:	00003250 	.word	0x00003250
  309bfc:	00002278 	.word	0x00002278
  309c00:	00002504 	.word	0x00002504
  309c04:	00001bd4 	.word	0x00001bd4
  309c08:	00001640 	.word	0x00001640
  309c0c:	00000f9c 	.word	0x00000f9c
  309c10:	000020e0 	.word	0x000020e0
  309c14:	00000c34 	.word	0x00000c34
  309c18:	00001a4c 	.word	0x00001a4c
  309c1c:	000024e8 	.word	0x000024e8
  309c20:	000005ac 	.word	0x000005ac
  309c24:	00002acc 	.word	0x00002acc
  309c28:	00000954 	.word	0x00000954
  309c2c:	00001e44 	.word	0x00001e44
  309c30:	4bdb      	ldr	r3, [pc, #876]	(309fa0 <_ZN13ScriptManagerC2Ev+0x7e4>)
  309c32:	2137      	movs	r1, #55
  309c34:	1c20      	adds	r0, r4, #0
  309c36:	58ea      	ldr	r2, [r5, r3]
  309c38:	f7fd f820 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c3c:	4bd9      	ldr	r3, [pc, #868]	(309fa4 <_ZN13ScriptManagerC2Ev+0x7e8>)
  309c3e:	2138      	movs	r1, #56
  309c40:	1c20      	adds	r0, r4, #0
  309c42:	58ea      	ldr	r2, [r5, r3]
  309c44:	f7fd f81a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c48:	4bd7      	ldr	r3, [pc, #860]	(309fa8 <_ZN13ScriptManagerC2Ev+0x7ec>)
  309c4a:	2139      	movs	r1, #57
  309c4c:	1c20      	adds	r0, r4, #0
  309c4e:	58ea      	ldr	r2, [r5, r3]
  309c50:	f7fd f814 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c54:	4bd5      	ldr	r3, [pc, #852]	(309fac <_ZN13ScriptManagerC2Ev+0x7f0>)
  309c56:	213a      	movs	r1, #58
  309c58:	1c20      	adds	r0, r4, #0
  309c5a:	58ea      	ldr	r2, [r5, r3]
  309c5c:	f7fd f80e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c60:	4bd3      	ldr	r3, [pc, #844]	(309fb0 <_ZN13ScriptManagerC2Ev+0x7f4>)
  309c62:	213b      	movs	r1, #59
  309c64:	1c20      	adds	r0, r4, #0
  309c66:	58ea      	ldr	r2, [r5, r3]
  309c68:	f7fd f808 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c6c:	4bd1      	ldr	r3, [pc, #836]	(309fb4 <_ZN13ScriptManagerC2Ev+0x7f8>)
  309c6e:	213c      	movs	r1, #60
  309c70:	1c20      	adds	r0, r4, #0
  309c72:	58ea      	ldr	r2, [r5, r3]
  309c74:	f7fd f802 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c78:	4bcf      	ldr	r3, [pc, #828]	(309fb8 <_ZN13ScriptManagerC2Ev+0x7fc>)
  309c7a:	213d      	movs	r1, #61
  309c7c:	1c20      	adds	r0, r4, #0
  309c7e:	58ea      	ldr	r2, [r5, r3]
  309c80:	f7fc fffc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c84:	4bcd      	ldr	r3, [pc, #820]	(309fbc <_ZN13ScriptManagerC2Ev+0x800>)
  309c86:	213e      	movs	r1, #62
  309c88:	1c20      	adds	r0, r4, #0
  309c8a:	58ea      	ldr	r2, [r5, r3]
  309c8c:	f7fc fff6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c90:	4bcb      	ldr	r3, [pc, #812]	(309fc0 <_ZN13ScriptManagerC2Ev+0x804>)
  309c92:	2143      	movs	r1, #67
  309c94:	1c20      	adds	r0, r4, #0
  309c96:	58ea      	ldr	r2, [r5, r3]
  309c98:	f7fc fff0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309c9c:	4bc9      	ldr	r3, [pc, #804]	(309fc4 <_ZN13ScriptManagerC2Ev+0x808>)
  309c9e:	2144      	movs	r1, #68
  309ca0:	1c20      	adds	r0, r4, #0
  309ca2:	58ea      	ldr	r2, [r5, r3]
  309ca4:	f7fc ffea 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ca8:	4bc7      	ldr	r3, [pc, #796]	(309fc8 <_ZN13ScriptManagerC2Ev+0x80c>)
  309caa:	2145      	movs	r1, #69
  309cac:	1c20      	adds	r0, r4, #0
  309cae:	58ea      	ldr	r2, [r5, r3]
  309cb0:	f7fc ffe4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309cb4:	4bc5      	ldr	r3, [pc, #788]	(309fcc <_ZN13ScriptManagerC2Ev+0x810>)
  309cb6:	2146      	movs	r1, #70
  309cb8:	1c20      	adds	r0, r4, #0
  309cba:	58ea      	ldr	r2, [r5, r3]
  309cbc:	f7fc ffde 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309cc0:	4bc3      	ldr	r3, [pc, #780]	(309fd0 <_ZN13ScriptManagerC2Ev+0x814>)
  309cc2:	2147      	movs	r1, #71
  309cc4:	1c20      	adds	r0, r4, #0
  309cc6:	58ea      	ldr	r2, [r5, r3]
  309cc8:	f7fc ffd8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ccc:	4bc1      	ldr	r3, [pc, #772]	(309fd4 <_ZN13ScriptManagerC2Ev+0x818>)
  309cce:	2148      	movs	r1, #72
  309cd0:	1c20      	adds	r0, r4, #0
  309cd2:	58ea      	ldr	r2, [r5, r3]
  309cd4:	f7fc ffd2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309cd8:	4bbf      	ldr	r3, [pc, #764]	(309fd8 <_ZN13ScriptManagerC2Ev+0x81c>)
  309cda:	2149      	movs	r1, #73
  309cdc:	1c20      	adds	r0, r4, #0
  309cde:	58ea      	ldr	r2, [r5, r3]
  309ce0:	f7fc ffcc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ce4:	4bbd      	ldr	r3, [pc, #756]	(309fdc <_ZN13ScriptManagerC2Ev+0x820>)
  309ce6:	214a      	movs	r1, #74
  309ce8:	1c20      	adds	r0, r4, #0
  309cea:	58ea      	ldr	r2, [r5, r3]
  309cec:	f7fc ffc6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309cf0:	4bbb      	ldr	r3, [pc, #748]	(309fe0 <_ZN13ScriptManagerC2Ev+0x824>)
  309cf2:	214b      	movs	r1, #75
  309cf4:	1c20      	adds	r0, r4, #0
  309cf6:	58ea      	ldr	r2, [r5, r3]
  309cf8:	f7fc ffc0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309cfc:	4bb9      	ldr	r3, [pc, #740]	(309fe4 <_ZN13ScriptManagerC2Ev+0x828>)
  309cfe:	214c      	movs	r1, #76
  309d00:	1c20      	adds	r0, r4, #0
  309d02:	58ea      	ldr	r2, [r5, r3]
  309d04:	f7fc ffba 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d08:	4bb7      	ldr	r3, [pc, #732]	(309fe8 <_ZN13ScriptManagerC2Ev+0x82c>)
  309d0a:	214d      	movs	r1, #77
  309d0c:	1c20      	adds	r0, r4, #0
  309d0e:	58ea      	ldr	r2, [r5, r3]
  309d10:	f7fc ffb4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d14:	4bb5      	ldr	r3, [pc, #724]	(309fec <_ZN13ScriptManagerC2Ev+0x830>)
  309d16:	214e      	movs	r1, #78
  309d18:	1c20      	adds	r0, r4, #0
  309d1a:	58ea      	ldr	r2, [r5, r3]
  309d1c:	f7fc ffae 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d20:	4bb3      	ldr	r3, [pc, #716]	(309ff0 <_ZN13ScriptManagerC2Ev+0x834>)
  309d22:	214f      	movs	r1, #79
  309d24:	1c20      	adds	r0, r4, #0
  309d26:	58ea      	ldr	r2, [r5, r3]
  309d28:	f7fc ffa8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d2c:	4bb1      	ldr	r3, [pc, #708]	(309ff4 <_ZN13ScriptManagerC2Ev+0x838>)
  309d2e:	2150      	movs	r1, #80
  309d30:	1c20      	adds	r0, r4, #0
  309d32:	58ea      	ldr	r2, [r5, r3]
  309d34:	f7fc ffa2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d38:	4baf      	ldr	r3, [pc, #700]	(309ff8 <_ZN13ScriptManagerC2Ev+0x83c>)
  309d3a:	2151      	movs	r1, #81
  309d3c:	1c20      	adds	r0, r4, #0
  309d3e:	58ea      	ldr	r2, [r5, r3]
  309d40:	f7fc ff9c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d44:	4bad      	ldr	r3, [pc, #692]	(309ffc <_ZN13ScriptManagerC2Ev+0x840>)
  309d46:	2152      	movs	r1, #82
  309d48:	1c20      	adds	r0, r4, #0
  309d4a:	58ea      	ldr	r2, [r5, r3]
  309d4c:	f7fc ff96 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d50:	4bab      	ldr	r3, [pc, #684]	(30a000 <_ZN13ScriptManagerC2Ev+0x844>)
  309d52:	2153      	movs	r1, #83
  309d54:	1c20      	adds	r0, r4, #0
  309d56:	58ea      	ldr	r2, [r5, r3]
  309d58:	f7fc ff90 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d5c:	4ba9      	ldr	r3, [pc, #676]	(30a004 <_ZN13ScriptManagerC2Ev+0x848>)
  309d5e:	2154      	movs	r1, #84
  309d60:	1c20      	adds	r0, r4, #0
  309d62:	58ea      	ldr	r2, [r5, r3]
  309d64:	f7fc ff8a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d68:	4ba7      	ldr	r3, [pc, #668]	(30a008 <_ZN13ScriptManagerC2Ev+0x84c>)
  309d6a:	2155      	movs	r1, #85
  309d6c:	1c20      	adds	r0, r4, #0
  309d6e:	58ea      	ldr	r2, [r5, r3]
  309d70:	f7fc ff84 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d74:	4ba5      	ldr	r3, [pc, #660]	(30a00c <_ZN13ScriptManagerC2Ev+0x850>)
  309d76:	2156      	movs	r1, #86
  309d78:	1c20      	adds	r0, r4, #0
  309d7a:	58ea      	ldr	r2, [r5, r3]
  309d7c:	f7fc ff7e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d80:	4ba3      	ldr	r3, [pc, #652]	(30a010 <_ZN13ScriptManagerC2Ev+0x854>)
  309d82:	2157      	movs	r1, #87
  309d84:	1c20      	adds	r0, r4, #0
  309d86:	58ea      	ldr	r2, [r5, r3]
  309d88:	f7fc ff78 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d8c:	4ba1      	ldr	r3, [pc, #644]	(30a014 <_ZN13ScriptManagerC2Ev+0x858>)
  309d8e:	2158      	movs	r1, #88
  309d90:	1c20      	adds	r0, r4, #0
  309d92:	58ea      	ldr	r2, [r5, r3]
  309d94:	f7fc ff72 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309d98:	4b9f      	ldr	r3, [pc, #636]	(30a018 <_ZN13ScriptManagerC2Ev+0x85c>)
  309d9a:	2159      	movs	r1, #89
  309d9c:	1c20      	adds	r0, r4, #0
  309d9e:	58ea      	ldr	r2, [r5, r3]
  309da0:	f7fc ff6c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309da4:	4b9d      	ldr	r3, [pc, #628]	(30a01c <_ZN13ScriptManagerC2Ev+0x860>)
  309da6:	215a      	movs	r1, #90
  309da8:	1c20      	adds	r0, r4, #0
  309daa:	58ea      	ldr	r2, [r5, r3]
  309dac:	f7fc ff66 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309db0:	4b9b      	ldr	r3, [pc, #620]	(30a020 <_ZN13ScriptManagerC2Ev+0x864>)
  309db2:	215b      	movs	r1, #91
  309db4:	1c20      	adds	r0, r4, #0
  309db6:	58ea      	ldr	r2, [r5, r3]
  309db8:	f7fc ff60 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309dbc:	4b99      	ldr	r3, [pc, #612]	(30a024 <_ZN13ScriptManagerC2Ev+0x868>)
  309dbe:	215c      	movs	r1, #92
  309dc0:	1c20      	adds	r0, r4, #0
  309dc2:	58ea      	ldr	r2, [r5, r3]
  309dc4:	f7fc ff5a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309dc8:	4b97      	ldr	r3, [pc, #604]	(30a028 <_ZN13ScriptManagerC2Ev+0x86c>)
  309dca:	215d      	movs	r1, #93
  309dcc:	1c20      	adds	r0, r4, #0
  309dce:	58ea      	ldr	r2, [r5, r3]
  309dd0:	f7fc ff54 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309dd4:	4b95      	ldr	r3, [pc, #596]	(30a02c <_ZN13ScriptManagerC2Ev+0x870>)
  309dd6:	215e      	movs	r1, #94
  309dd8:	1c20      	adds	r0, r4, #0
  309dda:	58ea      	ldr	r2, [r5, r3]
  309ddc:	f7fc ff4e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309de0:	4b93      	ldr	r3, [pc, #588]	(30a030 <_ZN13ScriptManagerC2Ev+0x874>)
  309de2:	215f      	movs	r1, #95
  309de4:	1c20      	adds	r0, r4, #0
  309de6:	58ea      	ldr	r2, [r5, r3]
  309de8:	f7fc ff48 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309dec:	4b91      	ldr	r3, [pc, #580]	(30a034 <_ZN13ScriptManagerC2Ev+0x878>)
  309dee:	2160      	movs	r1, #96
  309df0:	1c20      	adds	r0, r4, #0
  309df2:	58ea      	ldr	r2, [r5, r3]
  309df4:	f7fc ff42 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309df8:	4b8f      	ldr	r3, [pc, #572]	(30a038 <_ZN13ScriptManagerC2Ev+0x87c>)
  309dfa:	2161      	movs	r1, #97
  309dfc:	1c20      	adds	r0, r4, #0
  309dfe:	58ea      	ldr	r2, [r5, r3]
  309e00:	f7fc ff3c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e04:	4b8d      	ldr	r3, [pc, #564]	(30a03c <_ZN13ScriptManagerC2Ev+0x880>)
  309e06:	2162      	movs	r1, #98
  309e08:	1c20      	adds	r0, r4, #0
  309e0a:	58ea      	ldr	r2, [r5, r3]
  309e0c:	f7fc ff36 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e10:	4b8b      	ldr	r3, [pc, #556]	(30a040 <_ZN13ScriptManagerC2Ev+0x884>)
  309e12:	2163      	movs	r1, #99
  309e14:	1c20      	adds	r0, r4, #0
  309e16:	58ea      	ldr	r2, [r5, r3]
  309e18:	f7fc ff30 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e1c:	4b89      	ldr	r3, [pc, #548]	(30a044 <_ZN13ScriptManagerC2Ev+0x888>)
  309e1e:	2164      	movs	r1, #100
  309e20:	1c20      	adds	r0, r4, #0
  309e22:	58ea      	ldr	r2, [r5, r3]
  309e24:	f7fc ff2a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e28:	4b87      	ldr	r3, [pc, #540]	(30a048 <_ZN13ScriptManagerC2Ev+0x88c>)
  309e2a:	2165      	movs	r1, #101
  309e2c:	1c20      	adds	r0, r4, #0
  309e2e:	58ea      	ldr	r2, [r5, r3]
  309e30:	f7fc ff24 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e34:	4b85      	ldr	r3, [pc, #532]	(30a04c <_ZN13ScriptManagerC2Ev+0x890>)
  309e36:	2166      	movs	r1, #102
  309e38:	1c20      	adds	r0, r4, #0
  309e3a:	58ea      	ldr	r2, [r5, r3]
  309e3c:	f7fc ff1e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e40:	4b83      	ldr	r3, [pc, #524]	(30a050 <_ZN13ScriptManagerC2Ev+0x894>)
  309e42:	2167      	movs	r1, #103
  309e44:	1c20      	adds	r0, r4, #0
  309e46:	58ea      	ldr	r2, [r5, r3]
  309e48:	f7fc ff18 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e4c:	4b81      	ldr	r3, [pc, #516]	(30a054 <_ZN13ScriptManagerC2Ev+0x898>)
  309e4e:	2168      	movs	r1, #104
  309e50:	1c20      	adds	r0, r4, #0
  309e52:	58ea      	ldr	r2, [r5, r3]
  309e54:	f7fc ff12 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e58:	4b7f      	ldr	r3, [pc, #508]	(30a058 <_ZN13ScriptManagerC2Ev+0x89c>)
  309e5a:	2169      	movs	r1, #105
  309e5c:	1c20      	adds	r0, r4, #0
  309e5e:	58ea      	ldr	r2, [r5, r3]
  309e60:	f7fc ff0c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e64:	4b7d      	ldr	r3, [pc, #500]	(30a05c <_ZN13ScriptManagerC2Ev+0x8a0>)
  309e66:	216a      	movs	r1, #106
  309e68:	1c20      	adds	r0, r4, #0
  309e6a:	58ea      	ldr	r2, [r5, r3]
  309e6c:	f7fc ff06 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e70:	4b7b      	ldr	r3, [pc, #492]	(30a060 <_ZN13ScriptManagerC2Ev+0x8a4>)
  309e72:	216b      	movs	r1, #107
  309e74:	1c20      	adds	r0, r4, #0
  309e76:	58ea      	ldr	r2, [r5, r3]
  309e78:	f7fc ff00 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e7c:	4b79      	ldr	r3, [pc, #484]	(30a064 <_ZN13ScriptManagerC2Ev+0x8a8>)
  309e7e:	216c      	movs	r1, #108
  309e80:	1c20      	adds	r0, r4, #0
  309e82:	58ea      	ldr	r2, [r5, r3]
  309e84:	f7fc fefa 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e88:	4b77      	ldr	r3, [pc, #476]	(30a068 <_ZN13ScriptManagerC2Ev+0x8ac>)
  309e8a:	216d      	movs	r1, #109
  309e8c:	1c20      	adds	r0, r4, #0
  309e8e:	58ea      	ldr	r2, [r5, r3]
  309e90:	f7fc fef4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309e94:	4b75      	ldr	r3, [pc, #468]	(30a06c <_ZN13ScriptManagerC2Ev+0x8b0>)
  309e96:	216f      	movs	r1, #111
  309e98:	1c20      	adds	r0, r4, #0
  309e9a:	58ea      	ldr	r2, [r5, r3]
  309e9c:	f7fc feee 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ea0:	4b73      	ldr	r3, [pc, #460]	(30a070 <_ZN13ScriptManagerC2Ev+0x8b4>)
  309ea2:	2170      	movs	r1, #112
  309ea4:	1c20      	adds	r0, r4, #0
  309ea6:	58ea      	ldr	r2, [r5, r3]
  309ea8:	f7fc fee8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309eac:	4b71      	ldr	r3, [pc, #452]	(30a074 <_ZN13ScriptManagerC2Ev+0x8b8>)
  309eae:	216e      	movs	r1, #110
  309eb0:	1c20      	adds	r0, r4, #0
  309eb2:	58ea      	ldr	r2, [r5, r3]
  309eb4:	f7fc fee2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309eb8:	4b6f      	ldr	r3, [pc, #444]	(30a078 <_ZN13ScriptManagerC2Ev+0x8bc>)
  309eba:	2171      	movs	r1, #113
  309ebc:	1c20      	adds	r0, r4, #0
  309ebe:	58ea      	ldr	r2, [r5, r3]
  309ec0:	f7fc fedc 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ec4:	4b6d      	ldr	r3, [pc, #436]	(30a07c <_ZN13ScriptManagerC2Ev+0x8c0>)
  309ec6:	2173      	movs	r1, #115
  309ec8:	1c20      	adds	r0, r4, #0
  309eca:	58ea      	ldr	r2, [r5, r3]
  309ecc:	f7fc fed6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ed0:	4b6b      	ldr	r3, [pc, #428]	(30a080 <_ZN13ScriptManagerC2Ev+0x8c4>)
  309ed2:	2174      	movs	r1, #116
  309ed4:	1c20      	adds	r0, r4, #0
  309ed6:	58ea      	ldr	r2, [r5, r3]
  309ed8:	f7fc fed0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309edc:	4b69      	ldr	r3, [pc, #420]	(30a084 <_ZN13ScriptManagerC2Ev+0x8c8>)
  309ede:	2175      	movs	r1, #117
  309ee0:	1c20      	adds	r0, r4, #0
  309ee2:	58ea      	ldr	r2, [r5, r3]
  309ee4:	f7fc feca 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ee8:	4b67      	ldr	r3, [pc, #412]	(30a088 <_ZN13ScriptManagerC2Ev+0x8cc>)
  309eea:	2176      	movs	r1, #118
  309eec:	1c20      	adds	r0, r4, #0
  309eee:	58ea      	ldr	r2, [r5, r3]
  309ef0:	f7fc fec4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309ef4:	4b65      	ldr	r3, [pc, #404]	(30a08c <_ZN13ScriptManagerC2Ev+0x8d0>)
  309ef6:	2177      	movs	r1, #119
  309ef8:	1c20      	adds	r0, r4, #0
  309efa:	58ea      	ldr	r2, [r5, r3]
  309efc:	f7fc febe 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f00:	4b63      	ldr	r3, [pc, #396]	(30a090 <_ZN13ScriptManagerC2Ev+0x8d4>)
  309f02:	2178      	movs	r1, #120
  309f04:	1c20      	adds	r0, r4, #0
  309f06:	58ea      	ldr	r2, [r5, r3]
  309f08:	f7fc feb8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f0c:	4b61      	ldr	r3, [pc, #388]	(30a094 <_ZN13ScriptManagerC2Ev+0x8d8>)
  309f0e:	2179      	movs	r1, #121
  309f10:	1c20      	adds	r0, r4, #0
  309f12:	58ea      	ldr	r2, [r5, r3]
  309f14:	f7fc feb2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f18:	4b5f      	ldr	r3, [pc, #380]	(30a098 <_ZN13ScriptManagerC2Ev+0x8dc>)
  309f1a:	217a      	movs	r1, #122
  309f1c:	1c20      	adds	r0, r4, #0
  309f1e:	58ea      	ldr	r2, [r5, r3]
  309f20:	f7fc feac 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f24:	4b5d      	ldr	r3, [pc, #372]	(30a09c <_ZN13ScriptManagerC2Ev+0x8e0>)
  309f26:	217b      	movs	r1, #123
  309f28:	1c20      	adds	r0, r4, #0
  309f2a:	58ea      	ldr	r2, [r5, r3]
  309f2c:	f7fc fea6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f30:	4b5b      	ldr	r3, [pc, #364]	(30a0a0 <_ZN13ScriptManagerC2Ev+0x8e4>)
  309f32:	217c      	movs	r1, #124
  309f34:	1c20      	adds	r0, r4, #0
  309f36:	58ea      	ldr	r2, [r5, r3]
  309f38:	f7fc fea0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f3c:	4b59      	ldr	r3, [pc, #356]	(30a0a4 <_ZN13ScriptManagerC2Ev+0x8e8>)
  309f3e:	217d      	movs	r1, #125
  309f40:	1c20      	adds	r0, r4, #0
  309f42:	58ea      	ldr	r2, [r5, r3]
  309f44:	f7fc fe9a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f48:	4b57      	ldr	r3, [pc, #348]	(30a0a8 <_ZN13ScriptManagerC2Ev+0x8ec>)
  309f4a:	217e      	movs	r1, #126
  309f4c:	1c20      	adds	r0, r4, #0
  309f4e:	58ea      	ldr	r2, [r5, r3]
  309f50:	f7fc fe94 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f54:	4b55      	ldr	r3, [pc, #340]	(30a0ac <_ZN13ScriptManagerC2Ev+0x8f0>)
  309f56:	21a0      	movs	r1, #160
  309f58:	1c20      	adds	r0, r4, #0
  309f5a:	58ea      	ldr	r2, [r5, r3]
  309f5c:	f7fc fe8e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f60:	4b53      	ldr	r3, [pc, #332]	(30a0b0 <_ZN13ScriptManagerC2Ev+0x8f4>)
  309f62:	219f      	movs	r1, #159
  309f64:	1c20      	adds	r0, r4, #0
  309f66:	58ea      	ldr	r2, [r5, r3]
  309f68:	f7fc fe88 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f6c:	4b51      	ldr	r3, [pc, #324]	(30a0b4 <_ZN13ScriptManagerC2Ev+0x8f8>)
  309f6e:	21a1      	movs	r1, #161
  309f70:	1c20      	adds	r0, r4, #0
  309f72:	58ea      	ldr	r2, [r5, r3]
  309f74:	f7fc fe82 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f78:	4b4f      	ldr	r3, [pc, #316]	(30a0b8 <_ZN13ScriptManagerC2Ev+0x8fc>)
  309f7a:	217f      	movs	r1, #127
  309f7c:	1c20      	adds	r0, r4, #0
  309f7e:	58ea      	ldr	r2, [r5, r3]
  309f80:	f7fc fe7c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f84:	4b4d      	ldr	r3, [pc, #308]	(30a0bc <_ZN13ScriptManagerC2Ev+0x900>)
  309f86:	2180      	movs	r1, #128
  309f88:	1c20      	adds	r0, r4, #0
  309f8a:	58ea      	ldr	r2, [r5, r3]
  309f8c:	f7fc fe76 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f90:	4b4b      	ldr	r3, [pc, #300]	(30a0c0 <_ZN13ScriptManagerC2Ev+0x904>)
  309f92:	2181      	movs	r1, #129
  309f94:	1c20      	adds	r0, r4, #0
  309f96:	58ea      	ldr	r2, [r5, r3]
  309f98:	f7fc fe70 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  309f9c:	e092      	b.n	30a0c4 <_ZN13ScriptManagerC2Ev+0x908>
  309f9e:	46c0      	nop			(mov r8, r8)
  309fa0:	00002cb4 	.word	0x00002cb4
  309fa4:	0000190c 	.word	0x0000190c
  309fa8:	000024b8 	.word	0x000024b8
  309fac:	00001aa8 	.word	0x00001aa8
  309fb0:	00002428 	.word	0x00002428
  309fb4:	00001808 	.word	0x00001808
  309fb8:	000015e8 	.word	0x000015e8
  309fbc:	00002200 	.word	0x00002200
  309fc0:	00003124 	.word	0x00003124
  309fc4:	00000900 	.word	0x00000900
  309fc8:	00001568 	.word	0x00001568
  309fcc:	00001190 	.word	0x00001190
  309fd0:	00000adc 	.word	0x00000adc
  309fd4:	000025e8 	.word	0x000025e8
  309fd8:	00003510 	.word	0x00003510
  309fdc:	0000061c 	.word	0x0000061c
  309fe0:	00000eb4 	.word	0x00000eb4
  309fe4:	000028fc 	.word	0x000028fc
  309fe8:	00003434 	.word	0x00003434
  309fec:	00002f98 	.word	0x00002f98
  309ff0:	000006fc 	.word	0x000006fc
  309ff4:	00002c08 	.word	0x00002c08
  309ff8:	000008b8 	.word	0x000008b8
  309ffc:	00000914 	.word	0x00000914
  30a000:	00001254 	.word	0x00001254
  30a004:	000011ac 	.word	0x000011ac
  30a008:	0000171c 	.word	0x0000171c
  30a00c:	00001f7c 	.word	0x00001f7c
  30a010:	0000148c 	.word	0x0000148c
  30a014:	0000368c 	.word	0x0000368c
  30a018:	00001f60 	.word	0x00001f60
  30a01c:	0000089c 	.word	0x0000089c
  30a020:	00000e5c 	.word	0x00000e5c
  30a024:	00001fd8 	.word	0x00001fd8
  30a028:	000013a8 	.word	0x000013a8
  30a02c:	00003488 	.word	0x00003488
  30a030:	00000f68 	.word	0x00000f68
  30a034:	00001edc 	.word	0x00001edc
  30a038:	0000213c 	.word	0x0000213c
  30a03c:	00001740 	.word	0x00001740
  30a040:	00002b34 	.word	0x00002b34
  30a044:	00000a84 	.word	0x00000a84
  30a048:	00000664 	.word	0x00000664
  30a04c:	000016fc 	.word	0x000016fc
  30a050:	00003128 	.word	0x00003128
  30a054:	00001444 	.word	0x00001444
  30a058:	00000d1c 	.word	0x00000d1c
  30a05c:	000011f0 	.word	0x000011f0
  30a060:	00000b78 	.word	0x00000b78
  30a064:	000036a0 	.word	0x000036a0
  30a068:	00001b40 	.word	0x00001b40
  30a06c:	00000db8 	.word	0x00000db8
  30a070:	00003428 	.word	0x00003428
  30a074:	0000072c 	.word	0x0000072c
  30a078:	00001788 	.word	0x00001788
  30a07c:	000030ec 	.word	0x000030ec
  30a080:	00001870 	.word	0x00001870
  30a084:	000021a4 	.word	0x000021a4
  30a088:	000031fc 	.word	0x000031fc
  30a08c:	0000256c 	.word	0x0000256c
  30a090:	000029fc 	.word	0x000029fc
  30a094:	000021c8 	.word	0x000021c8
  30a098:	0000275c 	.word	0x0000275c
  30a09c:	00002b54 	.word	0x00002b54
  30a0a0:	000010d4 	.word	0x000010d4
  30a0a4:	00000a08 	.word	0x00000a08
  30a0a8:	00000a5c 	.word	0x00000a5c
  30a0ac:	00000b90 	.word	0x00000b90
  30a0b0:	0000230c 	.word	0x0000230c
  30a0b4:	00001700 	.word	0x00001700
  30a0b8:	000033b8 	.word	0x000033b8
  30a0bc:	00000e78 	.word	0x00000e78
  30a0c0:	000033ac 	.word	0x000033ac
  30a0c4:	4b63      	ldr	r3, [pc, #396]	(30a254 <_ZN13ScriptManagerC2Ev+0xa98>)
  30a0c6:	2182      	movs	r1, #130
  30a0c8:	1c20      	adds	r0, r4, #0
  30a0ca:	58ea      	ldr	r2, [r5, r3]
  30a0cc:	f7fc fdd6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a0d0:	4b61      	ldr	r3, [pc, #388]	(30a258 <_ZN13ScriptManagerC2Ev+0xa9c>)
  30a0d2:	2183      	movs	r1, #131
  30a0d4:	1c20      	adds	r0, r4, #0
  30a0d6:	58ea      	ldr	r2, [r5, r3]
  30a0d8:	f7fc fdd0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a0dc:	4b5f      	ldr	r3, [pc, #380]	(30a25c <_ZN13ScriptManagerC2Ev+0xaa0>)
  30a0de:	2186      	movs	r1, #134
  30a0e0:	1c20      	adds	r0, r4, #0
  30a0e2:	58ea      	ldr	r2, [r5, r3]
  30a0e4:	f7fc fdca 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a0e8:	4b5d      	ldr	r3, [pc, #372]	(30a260 <_ZN13ScriptManagerC2Ev+0xaa4>)
  30a0ea:	2187      	movs	r1, #135
  30a0ec:	1c20      	adds	r0, r4, #0
  30a0ee:	58ea      	ldr	r2, [r5, r3]
  30a0f0:	f7fc fdc4 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a0f4:	4b5b      	ldr	r3, [pc, #364]	(30a264 <_ZN13ScriptManagerC2Ev+0xaa8>)
  30a0f6:	2188      	movs	r1, #136
  30a0f8:	1c20      	adds	r0, r4, #0
  30a0fa:	58ea      	ldr	r2, [r5, r3]
  30a0fc:	f7fc fdbe 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a100:	4b59      	ldr	r3, [pc, #356]	(30a268 <_ZN13ScriptManagerC2Ev+0xaac>)
  30a102:	2193      	movs	r1, #147
  30a104:	1c20      	adds	r0, r4, #0
  30a106:	58ea      	ldr	r2, [r5, r3]
  30a108:	f7fc fdb8 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a10c:	4b57      	ldr	r3, [pc, #348]	(30a26c <_ZN13ScriptManagerC2Ev+0xab0>)
  30a10e:	2194      	movs	r1, #148
  30a110:	1c20      	adds	r0, r4, #0
  30a112:	58ea      	ldr	r2, [r5, r3]
  30a114:	f7fc fdb2 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a118:	4b55      	ldr	r3, [pc, #340]	(30a270 <_ZN13ScriptManagerC2Ev+0xab4>)
  30a11a:	2189      	movs	r1, #137
  30a11c:	1c20      	adds	r0, r4, #0
  30a11e:	58ea      	ldr	r2, [r5, r3]
  30a120:	f7fc fdac 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a124:	4b53      	ldr	r3, [pc, #332]	(30a274 <_ZN13ScriptManagerC2Ev+0xab8>)
  30a126:	218a      	movs	r1, #138
  30a128:	1c20      	adds	r0, r4, #0
  30a12a:	58ea      	ldr	r2, [r5, r3]
  30a12c:	f7fc fda6 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a130:	4b51      	ldr	r3, [pc, #324]	(30a278 <_ZN13ScriptManagerC2Ev+0xabc>)
  30a132:	218b      	movs	r1, #139
  30a134:	1c20      	adds	r0, r4, #0
  30a136:	58ea      	ldr	r2, [r5, r3]
  30a138:	f7fc fda0 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a13c:	4b4f      	ldr	r3, [pc, #316]	(30a27c <_ZN13ScriptManagerC2Ev+0xac0>)
  30a13e:	218c      	movs	r1, #140
  30a140:	1c20      	adds	r0, r4, #0
  30a142:	58ea      	ldr	r2, [r5, r3]
  30a144:	f7fc fd9a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a148:	4b4d      	ldr	r3, [pc, #308]	(30a280 <_ZN13ScriptManagerC2Ev+0xac4>)
  30a14a:	218d      	movs	r1, #141
  30a14c:	1c20      	adds	r0, r4, #0
  30a14e:	58ea      	ldr	r2, [r5, r3]
  30a150:	f7fc fd94 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a154:	4b4b      	ldr	r3, [pc, #300]	(30a284 <_ZN13ScriptManagerC2Ev+0xac8>)
  30a156:	218e      	movs	r1, #142
  30a158:	1c20      	adds	r0, r4, #0
  30a15a:	58ea      	ldr	r2, [r5, r3]
  30a15c:	f7fc fd8e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a160:	4b49      	ldr	r3, [pc, #292]	(30a288 <_ZN13ScriptManagerC2Ev+0xacc>)
  30a162:	218f      	movs	r1, #143
  30a164:	1c20      	adds	r0, r4, #0
  30a166:	58ea      	ldr	r2, [r5, r3]
  30a168:	f7fc fd88 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a16c:	4b47      	ldr	r3, [pc, #284]	(30a28c <_ZN13ScriptManagerC2Ev+0xad0>)
  30a16e:	2190      	movs	r1, #144
  30a170:	1c20      	adds	r0, r4, #0
  30a172:	58ea      	ldr	r2, [r5, r3]
  30a174:	f7fc fd82 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a178:	4b45      	ldr	r3, [pc, #276]	(30a290 <_ZN13ScriptManagerC2Ev+0xad4>)
  30a17a:	2191      	movs	r1, #145
  30a17c:	1c20      	adds	r0, r4, #0
  30a17e:	58ea      	ldr	r2, [r5, r3]
  30a180:	f7fc fd7c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a184:	4b43      	ldr	r3, [pc, #268]	(30a294 <_ZN13ScriptManagerC2Ev+0xad8>)
  30a186:	2192      	movs	r1, #146
  30a188:	1c20      	adds	r0, r4, #0
  30a18a:	58ea      	ldr	r2, [r5, r3]
  30a18c:	f7fc fd76 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a190:	4b41      	ldr	r3, [pc, #260]	(30a298 <_ZN13ScriptManagerC2Ev+0xadc>)
  30a192:	2195      	movs	r1, #149
  30a194:	1c20      	adds	r0, r4, #0
  30a196:	58ea      	ldr	r2, [r5, r3]
  30a198:	f7fc fd70 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a19c:	4b3f      	ldr	r3, [pc, #252]	(30a29c <_ZN13ScriptManagerC2Ev+0xae0>)
  30a19e:	219b      	movs	r1, #155
  30a1a0:	1c20      	adds	r0, r4, #0
  30a1a2:	58ea      	ldr	r2, [r5, r3]
  30a1a4:	f7fc fd6a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1a8:	4b3d      	ldr	r3, [pc, #244]	(30a2a0 <_ZN13ScriptManagerC2Ev+0xae4>)
  30a1aa:	2196      	movs	r1, #150
  30a1ac:	1c20      	adds	r0, r4, #0
  30a1ae:	58ea      	ldr	r2, [r5, r3]
  30a1b0:	f7fc fd64 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1b4:	4b3b      	ldr	r3, [pc, #236]	(30a2a4 <_ZN13ScriptManagerC2Ev+0xae8>)
  30a1b6:	219c      	movs	r1, #156
  30a1b8:	1c20      	adds	r0, r4, #0
  30a1ba:	58ea      	ldr	r2, [r5, r3]
  30a1bc:	f7fc fd5e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1c0:	4b39      	ldr	r3, [pc, #228]	(30a2a8 <_ZN13ScriptManagerC2Ev+0xaec>)
  30a1c2:	2197      	movs	r1, #151
  30a1c4:	1c20      	adds	r0, r4, #0
  30a1c6:	58ea      	ldr	r2, [r5, r3]
  30a1c8:	f7fc fd58 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1cc:	4b37      	ldr	r3, [pc, #220]	(30a2ac <_ZN13ScriptManagerC2Ev+0xaf0>)
  30a1ce:	2198      	movs	r1, #152
  30a1d0:	1c20      	adds	r0, r4, #0
  30a1d2:	58ea      	ldr	r2, [r5, r3]
  30a1d4:	f7fc fd52 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1d8:	4b35      	ldr	r3, [pc, #212]	(30a2b0 <_ZN13ScriptManagerC2Ev+0xaf4>)
  30a1da:	2199      	movs	r1, #153
  30a1dc:	1c20      	adds	r0, r4, #0
  30a1de:	58ea      	ldr	r2, [r5, r3]
  30a1e0:	f7fc fd4c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1e4:	4b33      	ldr	r3, [pc, #204]	(30a2b4 <_ZN13ScriptManagerC2Ev+0xaf8>)
  30a1e6:	219a      	movs	r1, #154
  30a1e8:	1c20      	adds	r0, r4, #0
  30a1ea:	58ea      	ldr	r2, [r5, r3]
  30a1ec:	f7fc fd46 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1f0:	4b31      	ldr	r3, [pc, #196]	(30a2b8 <_ZN13ScriptManagerC2Ev+0xafc>)
  30a1f2:	219d      	movs	r1, #157
  30a1f4:	1c20      	adds	r0, r4, #0
  30a1f6:	58ea      	ldr	r2, [r5, r3]
  30a1f8:	f7fc fd40 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a1fc:	4b2f      	ldr	r3, [pc, #188]	(30a2bc <_ZN13ScriptManagerC2Ev+0xb00>)
  30a1fe:	219e      	movs	r1, #158
  30a200:	1c20      	adds	r0, r4, #0
  30a202:	58ea      	ldr	r2, [r5, r3]
  30a204:	f7fc fd3a 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a208:	4b2d      	ldr	r3, [pc, #180]	(30a2c0 <_ZN13ScriptManagerC2Ev+0xb04>)
  30a20a:	21a2      	movs	r1, #162
  30a20c:	1c20      	adds	r0, r4, #0
  30a20e:	58ea      	ldr	r2, [r5, r3]
  30a210:	f7fc fd34 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a214:	4b2b      	ldr	r3, [pc, #172]	(30a2c4 <_ZN13ScriptManagerC2Ev+0xb08>)
  30a216:	21a3      	movs	r1, #163
  30a218:	1c20      	adds	r0, r4, #0
  30a21a:	58ea      	ldr	r2, [r5, r3]
  30a21c:	f7fc fd2e 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a220:	4b29      	ldr	r3, [pc, #164]	(30a2c8 <_ZN13ScriptManagerC2Ev+0xb0c>)
  30a222:	21a4      	movs	r1, #164
  30a224:	1c20      	adds	r0, r4, #0
  30a226:	58ea      	ldr	r2, [r5, r3]
  30a228:	f7fc fd28 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a22c:	4b27      	ldr	r3, [pc, #156]	(30a2cc <_ZN13ScriptManagerC2Ev+0xb10>)
  30a22e:	21a5      	movs	r1, #165
  30a230:	1c20      	adds	r0, r4, #0
  30a232:	58ea      	ldr	r2, [r5, r3]
  30a234:	f7fc fd22 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a238:	4b25      	ldr	r3, [pc, #148]	(30a2d0 <_ZN13ScriptManagerC2Ev+0xb14>)
  30a23a:	21a6      	movs	r1, #166
  30a23c:	1c20      	adds	r0, r4, #0
  30a23e:	58ea      	ldr	r2, [r5, r3]
  30a240:	f7fc fd1c 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a244:	4b23      	ldr	r3, [pc, #140]	(30a2d4 <_ZN13ScriptManagerC2Ev+0xb18>)
  30a246:	21a7      	movs	r1, #167
  30a248:	1c20      	adds	r0, r4, #0
  30a24a:	58ea      	ldr	r2, [r5, r3]
  30a24c:	f7fc fd16 	bl	306c7c <_ZN13ScriptManager22registerCommandCreatorEiPFP14IScriptCommandP6ScriptE>
  30a250:	1c20      	adds	r0, r4, #0
  30a252:	bd70      	pop	{r4, r5, r6, pc}
  30a254:	000007a4 	.word	0x000007a4
  30a258:	00003388 	.word	0x00003388
  30a25c:	000025a0 	.word	0x000025a0
  30a260:	00001978 	.word	0x00001978
  30a264:	00001544 	.word	0x00001544
  30a268:	000017c8 	.word	0x000017c8
  30a26c:	000007a0 	.word	0x000007a0
  30a270:	00002a28 	.word	0x00002a28
  30a274:	00001028 	.word	0x00001028
  30a278:	00000c60 	.word	0x00000c60
  30a27c:	000027a4 	.word	0x000027a4
  30a280:	00000cfc 	.word	0x00000cfc
  30a284:	00000d48 	.word	0x00000d48
  30a288:	000006ac 	.word	0x000006ac
  30a28c:	000028b8 	.word	0x000028b8
  30a290:	00001e7c 	.word	0x00001e7c
  30a294:	000018f8 	.word	0x000018f8
  30a298:	000023f8 	.word	0x000023f8
  30a29c:	00002d9c 	.word	0x00002d9c
  30a2a0:	0000324c 	.word	0x0000324c
  30a2a4:	00003314 	.word	0x00003314
  30a2a8:	00003524 	.word	0x00003524
  30a2ac:	00002f90 	.word	0x00002f90
  30a2b0:	00000cc8 	.word	0x00000cc8
  30a2b4:	00001de0 	.word	0x00001de0
  30a2b8:	00001408 	.word	0x00001408
  30a2bc:	00001fa4 	.word	0x00001fa4
  30a2c0:	00000ad0 	.word	0x00000ad0
  30a2c4:	00001128 	.word	0x00001128
  30a2c8:	000012d0 	.word	0x000012d0
  30a2cc:	000028b4 	.word	0x000028b4
  30a2d0:	00001460 	.word	0x00001460
  30a2d4:	0000330c 	.word	0x0000330c
