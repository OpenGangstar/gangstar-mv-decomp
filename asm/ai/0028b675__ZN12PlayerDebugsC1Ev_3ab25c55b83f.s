/* _ZN12PlayerDebugsC1Ev
 * PlayerDebugs::PlayerDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70845
 * Address: 0x0028b675  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:PlayerDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70845
 * Status: analysis listing
 */

0028b674 <_ZN12PlayerDebugsC1Ev>:
  28b674:	b570      	push	{r4, r5, r6, lr}
  28b676:	1c05      	adds	r5, r0, #0
  28b678:	f7f6 fec6 	bl	282408 <_ZN11Application11GetInstanceEv>
  28b67c:	4b33      	ldr	r3, [pc, #204]	(28b74c <_ZN12PlayerDebugsC1Ev+0xd8>)
  28b67e:	4c34      	ldr	r4, [pc, #208]	(28b750 <_ZN12PlayerDebugsC1Ev+0xdc>)
  28b680:	4e34      	ldr	r6, [pc, #208]	(28b754 <_ZN12PlayerDebugsC1Ev+0xe0>)
  28b682:	58c1      	ldr	r1, [r0, r3]
  28b684:	1c28      	adds	r0, r5, #0
  28b686:	f7fe fdfd 	bl	28a284 <_ZN6glitch8debugger10CTweakableC2EPNS_7IDeviceE>
  28b68a:	4b33      	ldr	r3, [pc, #204]	(28b758 <_ZN12PlayerDebugsC1Ev+0xe4>)
  28b68c:	447c      	add	r4, pc
  28b68e:	4933      	ldr	r1, [pc, #204]	(28b75c <_ZN12PlayerDebugsC1Ev+0xe8>)
  28b690:	58e3      	ldr	r3, [r4, r3]
  28b692:	1c28      	adds	r0, r5, #0
  28b694:	1861      	adds	r1, r4, r1
  28b696:	3308      	adds	r3, #8
  28b698:	602b      	str	r3, [r5, #0]
  28b69a:	1d8a      	adds	r2, r1, #6
  28b69c:	3054      	adds	r0, #84
  28b69e:	f7ff f9f5 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  28b6a2:	4b2f      	ldr	r3, [pc, #188]	(28b760 <_ZN12PlayerDebugsC1Ev+0xec>)
  28b6a4:	492f      	ldr	r1, [pc, #188]	(28b764 <_ZN12PlayerDebugsC1Ev+0xf0>)
  28b6a6:	1c28      	adds	r0, r5, #0
  28b6a8:	58e2      	ldr	r2, [r4, r3]
  28b6aa:	1861      	adds	r1, r4, r1
  28b6ac:	f7ff fac4 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b6b0:	4b2d      	ldr	r3, [pc, #180]	(28b768 <_ZN12PlayerDebugsC1Ev+0xf4>)
  28b6b2:	492e      	ldr	r1, [pc, #184]	(28b76c <_ZN12PlayerDebugsC1Ev+0xf8>)
  28b6b4:	1c28      	adds	r0, r5, #0
  28b6b6:	58e2      	ldr	r2, [r4, r3]
  28b6b8:	1861      	adds	r1, r4, r1
  28b6ba:	f7ff fabd 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b6be:	4b2c      	ldr	r3, [pc, #176]	(28b770 <_ZN12PlayerDebugsC1Ev+0xfc>)
  28b6c0:	492c      	ldr	r1, [pc, #176]	(28b774 <_ZN12PlayerDebugsC1Ev+0x100>)
  28b6c2:	1c28      	adds	r0, r5, #0
  28b6c4:	58e2      	ldr	r2, [r4, r3]
  28b6c6:	1861      	adds	r1, r4, r1
  28b6c8:	f7ff fab6 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b6cc:	4b2a      	ldr	r3, [pc, #168]	(28b778 <_ZN12PlayerDebugsC1Ev+0x104>)
  28b6ce:	492b      	ldr	r1, [pc, #172]	(28b77c <_ZN12PlayerDebugsC1Ev+0x108>)
  28b6d0:	1c28      	adds	r0, r5, #0
  28b6d2:	58e2      	ldr	r2, [r4, r3]
  28b6d4:	1861      	adds	r1, r4, r1
  28b6d6:	f7ff faaf 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b6da:	4b29      	ldr	r3, [pc, #164]	(28b780 <_ZN12PlayerDebugsC1Ev+0x10c>)
  28b6dc:	4929      	ldr	r1, [pc, #164]	(28b784 <_ZN12PlayerDebugsC1Ev+0x110>)
  28b6de:	1c28      	adds	r0, r5, #0
  28b6e0:	58e2      	ldr	r2, [r4, r3]
  28b6e2:	1861      	adds	r1, r4, r1
  28b6e4:	f7ff faa8 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b6e8:	4b27      	ldr	r3, [pc, #156]	(28b788 <_ZN12PlayerDebugsC1Ev+0x114>)
  28b6ea:	4928      	ldr	r1, [pc, #160]	(28b78c <_ZN12PlayerDebugsC1Ev+0x118>)
  28b6ec:	1c28      	adds	r0, r5, #0
  28b6ee:	58e2      	ldr	r2, [r4, r3]
  28b6f0:	1861      	adds	r1, r4, r1
  28b6f2:	f7ff facf 	bl	28ac94 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  28b6f6:	4b26      	ldr	r3, [pc, #152]	(28b790 <_ZN12PlayerDebugsC1Ev+0x11c>)
  28b6f8:	4926      	ldr	r1, [pc, #152]	(28b794 <_ZN12PlayerDebugsC1Ev+0x120>)
  28b6fa:	1c28      	adds	r0, r5, #0
  28b6fc:	58e2      	ldr	r2, [r4, r3]
  28b6fe:	1861      	adds	r1, r4, r1
  28b700:	f7ff fa9a 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b704:	4b24      	ldr	r3, [pc, #144]	(28b798 <_ZN12PlayerDebugsC1Ev+0x124>)
  28b706:	4925      	ldr	r1, [pc, #148]	(28b79c <_ZN12PlayerDebugsC1Ev+0x128>)
  28b708:	1c28      	adds	r0, r5, #0
  28b70a:	58e2      	ldr	r2, [r4, r3]
  28b70c:	1861      	adds	r1, r4, r1
  28b70e:	f7ff fa93 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b712:	4b23      	ldr	r3, [pc, #140]	(28b7a0 <_ZN12PlayerDebugsC1Ev+0x12c>)
  28b714:	19a6      	adds	r6, r4, r6
  28b716:	1c28      	adds	r0, r5, #0
  28b718:	58e2      	ldr	r2, [r4, r3]
  28b71a:	1c31      	adds	r1, r6, #0
  28b71c:	f7ff fa30 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  28b720:	4a20      	ldr	r2, [pc, #128]	(28b7a4 <_ZN12PlayerDebugsC1Ev+0x130>)
  28b722:	1c28      	adds	r0, r5, #0
  28b724:	1c31      	adds	r1, r6, #0
  28b726:	18a2      	adds	r2, r4, r2
  28b728:	4e1f      	ldr	r6, [pc, #124]	(28b7a8 <_ZN12PlayerDebugsC1Ev+0x134>)
  28b72a:	f7ff fcb1 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b72e:	4b1f      	ldr	r3, [pc, #124]	(28b7ac <_ZN12PlayerDebugsC1Ev+0x138>)
  28b730:	19a6      	adds	r6, r4, r6
  28b732:	1c28      	adds	r0, r5, #0
  28b734:	58e2      	ldr	r2, [r4, r3]
  28b736:	1c31      	adds	r1, r6, #0
  28b738:	f7ff fa50 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b73c:	4a1c      	ldr	r2, [pc, #112]	(28b7b0 <_ZN12PlayerDebugsC1Ev+0x13c>)
  28b73e:	1c28      	adds	r0, r5, #0
  28b740:	1c31      	adds	r1, r6, #0
  28b742:	18a2      	adds	r2, r4, r2
  28b744:	f7ff fca4 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b748:	1c28      	adds	r0, r5, #0
  28b74a:	bd70      	pop	{r4, r5, r6, pc}
  28b74c:	000179bc 	.word	0x000179bc
  28b750:	003e84f8 	.word	0x003e84f8
  28b754:	fff44220 	.word	0xfff44220
  28b758:	00002f74 	.word	0x00002f74
  28b75c:	fff44194 	.word	0xfff44194
  28b760:	000010b4 	.word	0x000010b4
  28b764:	fff4419c 	.word	0xfff4419c
  28b768:	00002300 	.word	0x00002300
  28b76c:	fff441a8 	.word	0xfff441a8
  28b770:	00003160 	.word	0x00003160
  28b774:	fff440b4 	.word	0xfff440b4
  28b778:	000020fc 	.word	0x000020fc
  28b77c:	fff441b8 	.word	0xfff441b8
  28b780:	00001574 	.word	0x00001574
  28b784:	fff441cc 	.word	0xfff441cc
  28b788:	000029a8 	.word	0x000029a8
  28b78c:	fff441dc 	.word	0xfff441dc
  28b790:	000021f0 	.word	0x000021f0
  28b794:	fff441f0 	.word	0xfff441f0
  28b798:	0000338c 	.word	0x0000338c
  28b79c:	fff44208 	.word	0xfff44208
  28b7a0:	00002c5c 	.word	0x00002c5c
  28b7a4:	fff4423c 	.word	0xfff4423c
  28b7a8:	fff4424c 	.word	0xfff4424c
  28b7ac:	0000164c 	.word	0x0000164c
  28b7b0:	fff44268 	.word	0xfff44268
