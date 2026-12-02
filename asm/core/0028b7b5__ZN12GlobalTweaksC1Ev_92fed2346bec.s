/* _ZN12GlobalTweaksC1Ev
 * GlobalTweaks::GlobalTweaks()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51620
 * Address: 0x0028b7b5  Size: 0x234
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:GlobalTweaks; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51620
 * Status: analysis listing
 */

0028b7b4 <_ZN12GlobalTweaksC1Ev>:
  28b7b4:	b570      	push	{r4, r5, r6, lr}
  28b7b6:	1c05      	adds	r5, r0, #0
  28b7b8:	f7f6 fe26 	bl	282408 <_ZN11Application11GetInstanceEv>
  28b7bc:	4b5a      	ldr	r3, [pc, #360]	(28b928 <_ZN12GlobalTweaksC1Ev+0x174>)
  28b7be:	4c5b      	ldr	r4, [pc, #364]	(28b92c <_ZN12GlobalTweaksC1Ev+0x178>)
  28b7c0:	4e5b      	ldr	r6, [pc, #364]	(28b930 <_ZN12GlobalTweaksC1Ev+0x17c>)
  28b7c2:	58c1      	ldr	r1, [r0, r3]
  28b7c4:	1c28      	adds	r0, r5, #0
  28b7c6:	f7fe fd5d 	bl	28a284 <_ZN6glitch8debugger10CTweakableC2EPNS_7IDeviceE>
  28b7ca:	4b5a      	ldr	r3, [pc, #360]	(28b934 <_ZN12GlobalTweaksC1Ev+0x180>)
  28b7cc:	447c      	add	r4, pc
  28b7ce:	495a      	ldr	r1, [pc, #360]	(28b938 <_ZN12GlobalTweaksC1Ev+0x184>)
  28b7d0:	58e3      	ldr	r3, [r4, r3]
  28b7d2:	1c28      	adds	r0, r5, #0
  28b7d4:	1861      	adds	r1, r4, r1
  28b7d6:	3308      	adds	r3, #8
  28b7d8:	602b      	str	r3, [r5, #0]
  28b7da:	1dca      	adds	r2, r1, #7
  28b7dc:	3054      	adds	r0, #84
  28b7de:	f7ff f955 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  28b7e2:	4b56      	ldr	r3, [pc, #344]	(28b93c <_ZN12GlobalTweaksC1Ev+0x188>)
  28b7e4:	4956      	ldr	r1, [pc, #344]	(28b940 <_ZN12GlobalTweaksC1Ev+0x18c>)
  28b7e6:	1c28      	adds	r0, r5, #0
  28b7e8:	58e2      	ldr	r2, [r4, r3]
  28b7ea:	1861      	adds	r1, r4, r1
  28b7ec:	f7ff f9c8 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  28b7f0:	4b54      	ldr	r3, [pc, #336]	(28b944 <_ZN12GlobalTweaksC1Ev+0x190>)
  28b7f2:	4955      	ldr	r1, [pc, #340]	(28b948 <_ZN12GlobalTweaksC1Ev+0x194>)
  28b7f4:	1c28      	adds	r0, r5, #0
  28b7f6:	58e2      	ldr	r2, [r4, r3]
  28b7f8:	1861      	adds	r1, r4, r1
  28b7fa:	f7ff f9c1 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  28b7fe:	4b53      	ldr	r3, [pc, #332]	(28b94c <_ZN12GlobalTweaksC1Ev+0x198>)
  28b800:	4953      	ldr	r1, [pc, #332]	(28b950 <_ZN12GlobalTweaksC1Ev+0x19c>)
  28b802:	1c28      	adds	r0, r5, #0
  28b804:	58e2      	ldr	r2, [r4, r3]
  28b806:	1861      	adds	r1, r4, r1
  28b808:	f7ff fa16 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b80c:	4b51      	ldr	r3, [pc, #324]	(28b954 <_ZN12GlobalTweaksC1Ev+0x1a0>)
  28b80e:	4952      	ldr	r1, [pc, #328]	(28b958 <_ZN12GlobalTweaksC1Ev+0x1a4>)
  28b810:	1c28      	adds	r0, r5, #0
  28b812:	58e2      	ldr	r2, [r4, r3]
  28b814:	1861      	adds	r1, r4, r1
  28b816:	f7ff fa0f 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b81a:	4b50      	ldr	r3, [pc, #320]	(28b95c <_ZN12GlobalTweaksC1Ev+0x1a8>)
  28b81c:	4950      	ldr	r1, [pc, #320]	(28b960 <_ZN12GlobalTweaksC1Ev+0x1ac>)
  28b81e:	1c28      	adds	r0, r5, #0
  28b820:	58e2      	ldr	r2, [r4, r3]
  28b822:	1861      	adds	r1, r4, r1
  28b824:	f7ff fa08 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b828:	4b4e      	ldr	r3, [pc, #312]	(28b964 <_ZN12GlobalTweaksC1Ev+0x1b0>)
  28b82a:	494f      	ldr	r1, [pc, #316]	(28b968 <_ZN12GlobalTweaksC1Ev+0x1b4>)
  28b82c:	1c28      	adds	r0, r5, #0
  28b82e:	58e2      	ldr	r2, [r4, r3]
  28b830:	1861      	adds	r1, r4, r1
  28b832:	f7ff fa01 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b836:	4b4d      	ldr	r3, [pc, #308]	(28b96c <_ZN12GlobalTweaksC1Ev+0x1b8>)
  28b838:	494d      	ldr	r1, [pc, #308]	(28b970 <_ZN12GlobalTweaksC1Ev+0x1bc>)
  28b83a:	1c28      	adds	r0, r5, #0
  28b83c:	58e2      	ldr	r2, [r4, r3]
  28b83e:	1861      	adds	r1, r4, r1
  28b840:	f7ff f9fa 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b844:	4b4b      	ldr	r3, [pc, #300]	(28b974 <_ZN12GlobalTweaksC1Ev+0x1c0>)
  28b846:	494c      	ldr	r1, [pc, #304]	(28b978 <_ZN12GlobalTweaksC1Ev+0x1c4>)
  28b848:	1c28      	adds	r0, r5, #0
  28b84a:	58e2      	ldr	r2, [r4, r3]
  28b84c:	1861      	adds	r1, r4, r1
  28b84e:	f7ff f9f3 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b852:	4b4a      	ldr	r3, [pc, #296]	(28b97c <_ZN12GlobalTweaksC1Ev+0x1c8>)
  28b854:	494a      	ldr	r1, [pc, #296]	(28b980 <_ZN12GlobalTweaksC1Ev+0x1cc>)
  28b856:	1c28      	adds	r0, r5, #0
  28b858:	58e2      	ldr	r2, [r4, r3]
  28b85a:	1861      	adds	r1, r4, r1
  28b85c:	f7ff f9ec 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b860:	4b48      	ldr	r3, [pc, #288]	(28b984 <_ZN12GlobalTweaksC1Ev+0x1d0>)
  28b862:	4949      	ldr	r1, [pc, #292]	(28b988 <_ZN12GlobalTweaksC1Ev+0x1d4>)
  28b864:	1c28      	adds	r0, r5, #0
  28b866:	58e2      	ldr	r2, [r4, r3]
  28b868:	1861      	adds	r1, r4, r1
  28b86a:	f7ff f9e5 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b86e:	4b47      	ldr	r3, [pc, #284]	(28b98c <_ZN12GlobalTweaksC1Ev+0x1d8>)
  28b870:	4947      	ldr	r1, [pc, #284]	(28b990 <_ZN12GlobalTweaksC1Ev+0x1dc>)
  28b872:	1c28      	adds	r0, r5, #0
  28b874:	58e2      	ldr	r2, [r4, r3]
  28b876:	1861      	adds	r1, r4, r1
  28b878:	f7ff f9de 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b87c:	4b45      	ldr	r3, [pc, #276]	(28b994 <_ZN12GlobalTweaksC1Ev+0x1e0>)
  28b87e:	4946      	ldr	r1, [pc, #280]	(28b998 <_ZN12GlobalTweaksC1Ev+0x1e4>)
  28b880:	1c28      	adds	r0, r5, #0
  28b882:	58e2      	ldr	r2, [r4, r3]
  28b884:	1861      	adds	r1, r4, r1
  28b886:	f7ff f97b 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  28b88a:	4b44      	ldr	r3, [pc, #272]	(28b99c <_ZN12GlobalTweaksC1Ev+0x1e8>)
  28b88c:	19a6      	adds	r6, r4, r6
  28b88e:	1c28      	adds	r0, r5, #0
  28b890:	58e2      	ldr	r2, [r4, r3]
  28b892:	1c31      	adds	r1, r6, #0
  28b894:	f7ff f9a2 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b898:	4a41      	ldr	r2, [pc, #260]	(28b9a0 <_ZN12GlobalTweaksC1Ev+0x1ec>)
  28b89a:	1c28      	adds	r0, r5, #0
  28b89c:	1c31      	adds	r1, r6, #0
  28b89e:	18a2      	adds	r2, r4, r2
  28b8a0:	f7ff fbf6 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b8a4:	4b3f      	ldr	r3, [pc, #252]	(28b9a4 <_ZN12GlobalTweaksC1Ev+0x1f0>)
  28b8a6:	4940      	ldr	r1, [pc, #256]	(28b9a8 <_ZN12GlobalTweaksC1Ev+0x1f4>)
  28b8a8:	1c28      	adds	r0, r5, #0
  28b8aa:	58e2      	ldr	r2, [r4, r3]
  28b8ac:	1861      	adds	r1, r4, r1
  28b8ae:	f7ff f9c3 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b8b2:	4b3e      	ldr	r3, [pc, #248]	(28b9ac <_ZN12GlobalTweaksC1Ev+0x1f8>)
  28b8b4:	493e      	ldr	r1, [pc, #248]	(28b9b0 <_ZN12GlobalTweaksC1Ev+0x1fc>)
  28b8b6:	1c28      	adds	r0, r5, #0
  28b8b8:	58e2      	ldr	r2, [r4, r3]
  28b8ba:	1861      	adds	r1, r4, r1
  28b8bc:	f7ff f98e 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b8c0:	4b3c      	ldr	r3, [pc, #240]	(28b9b4 <_ZN12GlobalTweaksC1Ev+0x200>)
  28b8c2:	493d      	ldr	r1, [pc, #244]	(28b9b8 <_ZN12GlobalTweaksC1Ev+0x204>)
  28b8c4:	1c28      	adds	r0, r5, #0
  28b8c6:	58e2      	ldr	r2, [r4, r3]
  28b8c8:	1861      	adds	r1, r4, r1
  28b8ca:	4e3c      	ldr	r6, [pc, #240]	(28b9bc <_ZN12GlobalTweaksC1Ev+0x208>)
  28b8cc:	f7ff f9b4 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b8d0:	4b3b      	ldr	r3, [pc, #236]	(28b9c0 <_ZN12GlobalTweaksC1Ev+0x20c>)
  28b8d2:	19a6      	adds	r6, r4, r6
  28b8d4:	1c28      	adds	r0, r5, #0
  28b8d6:	58e2      	ldr	r2, [r4, r3]
  28b8d8:	1c31      	adds	r1, r6, #0
  28b8da:	f7ff f97f 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b8de:	4a39      	ldr	r2, [pc, #228]	(28b9c4 <_ZN12GlobalTweaksC1Ev+0x210>)
  28b8e0:	1c28      	adds	r0, r5, #0
  28b8e2:	1c31      	adds	r1, r6, #0
  28b8e4:	18a2      	adds	r2, r4, r2
  28b8e6:	f7ff fbd3 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b8ea:	4b37      	ldr	r3, [pc, #220]	(28b9c8 <_ZN12GlobalTweaksC1Ev+0x214>)
  28b8ec:	4937      	ldr	r1, [pc, #220]	(28b9cc <_ZN12GlobalTweaksC1Ev+0x218>)
  28b8ee:	1c28      	adds	r0, r5, #0
  28b8f0:	58e2      	ldr	r2, [r4, r3]
  28b8f2:	1861      	adds	r1, r4, r1
  28b8f4:	f7ff f972 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b8f8:	4b35      	ldr	r3, [pc, #212]	(28b9d0 <_ZN12GlobalTweaksC1Ev+0x21c>)
  28b8fa:	4936      	ldr	r1, [pc, #216]	(28b9d4 <_ZN12GlobalTweaksC1Ev+0x220>)
  28b8fc:	1c28      	adds	r0, r5, #0
  28b8fe:	58e2      	ldr	r2, [r4, r3]
  28b900:	1861      	adds	r1, r4, r1
  28b902:	f7ff f999 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b906:	4b34      	ldr	r3, [pc, #208]	(28b9d8 <_ZN12GlobalTweaksC1Ev+0x224>)
  28b908:	4934      	ldr	r1, [pc, #208]	(28b9dc <_ZN12GlobalTweaksC1Ev+0x228>)
  28b90a:	1c28      	adds	r0, r5, #0
  28b90c:	58e2      	ldr	r2, [r4, r3]
  28b90e:	1861      	adds	r1, r4, r1
  28b910:	f7ff f992 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b914:	4b32      	ldr	r3, [pc, #200]	(28b9e0 <_ZN12GlobalTweaksC1Ev+0x22c>)
  28b916:	4933      	ldr	r1, [pc, #204]	(28b9e4 <_ZN12GlobalTweaksC1Ev+0x230>)
  28b918:	1c28      	adds	r0, r5, #0
  28b91a:	58e2      	ldr	r2, [r4, r3]
  28b91c:	1861      	adds	r1, r4, r1
  28b91e:	f7ff f98b 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b922:	1c28      	adds	r0, r5, #0
  28b924:	bd70      	pop	{r4, r5, r6, pc}
  28b926:	46c0      	nop			(mov r8, r8)
  28b928:	000179bc 	.word	0x000179bc
  28b92c:	003e83b8 	.word	0x003e83b8
  28b930:	fff43eac 	.word	0xfff43eac
  28b934:	000011fc 	.word	0x000011fc
  28b938:	fff44274 	.word	0xfff44274
  28b93c:	00002ca4 	.word	0x00002ca4
  28b940:	fff4427c 	.word	0xfff4427c
  28b944:	00000e54 	.word	0x00000e54
  28b948:	fff44298 	.word	0xfff44298
  28b94c:	000028f8 	.word	0x000028f8
  28b950:	fff442b4 	.word	0xfff442b4
  28b954:	00002d3c 	.word	0x00002d3c
  28b958:	fff43c14 	.word	0xfff43c14
  28b95c:	00003678 	.word	0x00003678
  28b960:	fff442c4 	.word	0xfff442c4
  28b964:	00002038 	.word	0x00002038
  28b968:	fff442d8 	.word	0xfff442d8
  28b96c:	00000d10 	.word	0x00000d10
  28b970:	fff442e8 	.word	0xfff442e8
  28b974:	00001e0c 	.word	0x00001e0c
  28b978:	fff442f4 	.word	0xfff442f4
  28b97c:	00000f94 	.word	0x00000f94
  28b980:	fff44300 	.word	0xfff44300
  28b984:	00001e58 	.word	0x00001e58
  28b988:	fff4430c 	.word	0xfff4430c
  28b98c:	000020a4 	.word	0x000020a4
  28b990:	fff4431c 	.word	0xfff4431c
  28b994:	00000c38 	.word	0x00000c38
  28b998:	fff4432c 	.word	0xfff4432c
  28b99c:	00001960 	.word	0x00001960
  28b9a0:	fff43ec8 	.word	0xfff43ec8
  28b9a4:	00002858 	.word	0x00002858
  28b9a8:	fff44338 	.word	0xfff44338
  28b9ac:	00001a84 	.word	0x00001a84
  28b9b0:	fff4434c 	.word	0xfff4434c
  28b9b4:	00002958 	.word	0x00002958
  28b9b8:	fff44358 	.word	0xfff44358
  28b9bc:	fff4436c 	.word	0xfff4436c
  28b9c0:	00002398 	.word	0x00002398
  28b9c4:	fff44380 	.word	0xfff44380
  28b9c8:	000026ec 	.word	0x000026ec
  28b9cc:	fff44388 	.word	0xfff44388
  28b9d0:	00002d58 	.word	0x00002d58
  28b9d4:	fff43a04 	.word	0xfff43a04
  28b9d8:	00002a54 	.word	0x00002a54
  28b9dc:	fff443a4 	.word	0xfff443a4
  28b9e0:	00000514 	.word	0x00000514
  28b9e4:	fff443bc 	.word	0xfff443bc
