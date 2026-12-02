/* _ZN9NPCDebugsC1Ev
 * NPCDebugs::NPCDebugs()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62246
 * Address: 0x0028b4c5  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPCDebugs; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62246
 * Status: analysis listing
 */

0028b4c4 <_ZN9NPCDebugsC1Ev>:
  28b4c4:	b570      	push	{r4, r5, r6, lr}
  28b4c6:	1c05      	adds	r5, r0, #0
  28b4c8:	f7f6 ff9e 	bl	282408 <_ZN11Application11GetInstanceEv>
  28b4cc:	4b45      	ldr	r3, [pc, #276]	(28b5e4 <_ZN9NPCDebugsC1Ev+0x120>)
  28b4ce:	4c46      	ldr	r4, [pc, #280]	(28b5e8 <_ZN9NPCDebugsC1Ev+0x124>)
  28b4d0:	4e46      	ldr	r6, [pc, #280]	(28b5ec <_ZN9NPCDebugsC1Ev+0x128>)
  28b4d2:	58c1      	ldr	r1, [r0, r3]
  28b4d4:	1c28      	adds	r0, r5, #0
  28b4d6:	f7fe fed5 	bl	28a284 <_ZN6glitch8debugger10CTweakableC2EPNS_7IDeviceE>
  28b4da:	4b45      	ldr	r3, [pc, #276]	(28b5f0 <_ZN9NPCDebugsC1Ev+0x12c>)
  28b4dc:	447c      	add	r4, pc
  28b4de:	4945      	ldr	r1, [pc, #276]	(28b5f4 <_ZN9NPCDebugsC1Ev+0x130>)
  28b4e0:	58e3      	ldr	r3, [r4, r3]
  28b4e2:	1c28      	adds	r0, r5, #0
  28b4e4:	1861      	adds	r1, r4, r1
  28b4e6:	3308      	adds	r3, #8
  28b4e8:	602b      	str	r3, [r5, #0]
  28b4ea:	1d0a      	adds	r2, r1, #4
  28b4ec:	3054      	adds	r0, #84
  28b4ee:	f7ff facd 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  28b4f2:	4b41      	ldr	r3, [pc, #260]	(28b5f8 <_ZN9NPCDebugsC1Ev+0x134>)
  28b4f4:	4941      	ldr	r1, [pc, #260]	(28b5fc <_ZN9NPCDebugsC1Ev+0x138>)
  28b4f6:	1c28      	adds	r0, r5, #0
  28b4f8:	58e2      	ldr	r2, [r4, r3]
  28b4fa:	1861      	adds	r1, r4, r1
  28b4fc:	f7ff fb9c 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b500:	4b3f      	ldr	r3, [pc, #252]	(28b600 <_ZN9NPCDebugsC1Ev+0x13c>)
  28b502:	4940      	ldr	r1, [pc, #256]	(28b604 <_ZN9NPCDebugsC1Ev+0x140>)
  28b504:	1c28      	adds	r0, r5, #0
  28b506:	58e2      	ldr	r2, [r4, r3]
  28b508:	1861      	adds	r1, r4, r1
  28b50a:	f7ff fb95 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b50e:	4b3e      	ldr	r3, [pc, #248]	(28b608 <_ZN9NPCDebugsC1Ev+0x144>)
  28b510:	493e      	ldr	r1, [pc, #248]	(28b60c <_ZN9NPCDebugsC1Ev+0x148>)
  28b512:	1c28      	adds	r0, r5, #0
  28b514:	58e2      	ldr	r2, [r4, r3]
  28b516:	1861      	adds	r1, r4, r1
  28b518:	f7ff fb8e 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b51c:	4b3c      	ldr	r3, [pc, #240]	(28b610 <_ZN9NPCDebugsC1Ev+0x14c>)
  28b51e:	493d      	ldr	r1, [pc, #244]	(28b614 <_ZN9NPCDebugsC1Ev+0x150>)
  28b520:	1c28      	adds	r0, r5, #0
  28b522:	58e2      	ldr	r2, [r4, r3]
  28b524:	1861      	adds	r1, r4, r1
  28b526:	f7ff fb87 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b52a:	4b3b      	ldr	r3, [pc, #236]	(28b618 <_ZN9NPCDebugsC1Ev+0x154>)
  28b52c:	493b      	ldr	r1, [pc, #236]	(28b61c <_ZN9NPCDebugsC1Ev+0x158>)
  28b52e:	1c28      	adds	r0, r5, #0
  28b530:	58e2      	ldr	r2, [r4, r3]
  28b532:	1861      	adds	r1, r4, r1
  28b534:	f7ff fb80 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b538:	4b39      	ldr	r3, [pc, #228]	(28b620 <_ZN9NPCDebugsC1Ev+0x15c>)
  28b53a:	493a      	ldr	r1, [pc, #232]	(28b624 <_ZN9NPCDebugsC1Ev+0x160>)
  28b53c:	1c28      	adds	r0, r5, #0
  28b53e:	58e2      	ldr	r2, [r4, r3]
  28b540:	1861      	adds	r1, r4, r1
  28b542:	f7ff fb79 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b546:	4b38      	ldr	r3, [pc, #224]	(28b628 <_ZN9NPCDebugsC1Ev+0x164>)
  28b548:	4938      	ldr	r1, [pc, #224]	(28b62c <_ZN9NPCDebugsC1Ev+0x168>)
  28b54a:	1c28      	adds	r0, r5, #0
  28b54c:	58e2      	ldr	r2, [r4, r3]
  28b54e:	1861      	adds	r1, r4, r1
  28b550:	f7ff fb72 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b554:	4b36      	ldr	r3, [pc, #216]	(28b630 <_ZN9NPCDebugsC1Ev+0x16c>)
  28b556:	4937      	ldr	r1, [pc, #220]	(28b634 <_ZN9NPCDebugsC1Ev+0x170>)
  28b558:	1c28      	adds	r0, r5, #0
  28b55a:	58e2      	ldr	r2, [r4, r3]
  28b55c:	1861      	adds	r1, r4, r1
  28b55e:	f7ff fb99 	bl	28ac94 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  28b562:	4b35      	ldr	r3, [pc, #212]	(28b638 <_ZN9NPCDebugsC1Ev+0x174>)
  28b564:	4935      	ldr	r1, [pc, #212]	(28b63c <_ZN9NPCDebugsC1Ev+0x178>)
  28b566:	1c28      	adds	r0, r5, #0
  28b568:	58e2      	ldr	r2, [r4, r3]
  28b56a:	1861      	adds	r1, r4, r1
  28b56c:	f7ff fb92 	bl	28ac94 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  28b570:	4b33      	ldr	r3, [pc, #204]	(28b640 <_ZN9NPCDebugsC1Ev+0x17c>)
  28b572:	4934      	ldr	r1, [pc, #208]	(28b644 <_ZN9NPCDebugsC1Ev+0x180>)
  28b574:	1c28      	adds	r0, r5, #0
  28b576:	58e2      	ldr	r2, [r4, r3]
  28b578:	1861      	adds	r1, r4, r1
  28b57a:	f7ff fb5d 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b57e:	4b32      	ldr	r3, [pc, #200]	(28b648 <_ZN9NPCDebugsC1Ev+0x184>)
  28b580:	4932      	ldr	r1, [pc, #200]	(28b64c <_ZN9NPCDebugsC1Ev+0x188>)
  28b582:	1c28      	adds	r0, r5, #0
  28b584:	58e2      	ldr	r2, [r4, r3]
  28b586:	1861      	adds	r1, r4, r1
  28b588:	f7ff fb84 	bl	28ac94 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  28b58c:	4b30      	ldr	r3, [pc, #192]	(28b650 <_ZN9NPCDebugsC1Ev+0x18c>)
  28b58e:	4931      	ldr	r1, [pc, #196]	(28b654 <_ZN9NPCDebugsC1Ev+0x190>)
  28b590:	1c28      	adds	r0, r5, #0
  28b592:	58e2      	ldr	r2, [r4, r3]
  28b594:	1861      	adds	r1, r4, r1
  28b596:	f7ff fb7d 	bl	28ac94 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRSbIcSt11char_traitsIcENS_4core10SAllocatorIcLNS_6memory13E_MEMORY_HINTE0EEEE>
  28b59a:	4b2f      	ldr	r3, [pc, #188]	(28b658 <_ZN9NPCDebugsC1Ev+0x194>)
  28b59c:	492f      	ldr	r1, [pc, #188]	(28b65c <_ZN9NPCDebugsC1Ev+0x198>)
  28b59e:	1c28      	adds	r0, r5, #0
  28b5a0:	58e2      	ldr	r2, [r4, r3]
  28b5a2:	1861      	adds	r1, r4, r1
  28b5a4:	f7ff fb48 	bl	28ac38 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRb>
  28b5a8:	4b2d      	ldr	r3, [pc, #180]	(28b660 <_ZN9NPCDebugsC1Ev+0x19c>)
  28b5aa:	19a6      	adds	r6, r4, r6
  28b5ac:	1c28      	adds	r0, r5, #0
  28b5ae:	58e2      	ldr	r2, [r4, r3]
  28b5b0:	1c31      	adds	r1, r6, #0
  28b5b2:	f7ff fb13 	bl	28abdc <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRi>
  28b5b6:	4a2b      	ldr	r2, [pc, #172]	(28b664 <_ZN9NPCDebugsC1Ev+0x1a0>)
  28b5b8:	1c28      	adds	r0, r5, #0
  28b5ba:	1c31      	adds	r1, r6, #0
  28b5bc:	18a2      	adds	r2, r4, r2
  28b5be:	4e2a      	ldr	r6, [pc, #168]	(28b668 <_ZN9NPCDebugsC1Ev+0x1a4>)
  28b5c0:	f7ff fd66 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b5c4:	4b29      	ldr	r3, [pc, #164]	(28b66c <_ZN9NPCDebugsC1Ev+0x1a8>)
  28b5c6:	19a6      	adds	r6, r4, r6
  28b5c8:	1c28      	adds	r0, r5, #0
  28b5ca:	58e2      	ldr	r2, [r4, r3]
  28b5cc:	1c31      	adds	r1, r6, #0
  28b5ce:	f7ff fad7 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  28b5d2:	4a27      	ldr	r2, [pc, #156]	(28b670 <_ZN9NPCDebugsC1Ev+0x1ac>)
  28b5d4:	1c28      	adds	r0, r5, #0
  28b5d6:	1c31      	adds	r1, r6, #0
  28b5d8:	18a2      	adds	r2, r4, r2
  28b5da:	f7ff fd59 	bl	28b090 <_ZN6glitch8debugger10CTweakable12setRangeDescEPKcS3_S3_.clone.8>
  28b5de:	1c28      	adds	r0, r5, #0
  28b5e0:	bd70      	pop	{r4, r5, r6, pc}
  28b5e2:	46c0      	nop			(mov r8, r8)
  28b5e4:	000179bc 	.word	0x000179bc
  28b5e8:	003e86a8 	.word	0x003e86a8
  28b5ec:	fff44150 	.word	0xfff44150
  28b5f0:	00002050 	.word	0x00002050
  28b5f4:	fff4408c 	.word	0xfff4408c
  28b5f8:	000017f4 	.word	0x000017f4
  28b5fc:	fff44094 	.word	0xfff44094
  28b600:	00002224 	.word	0x00002224
  28b604:	fff440a8 	.word	0xfff440a8
  28b608:	00003160 	.word	0x00003160
  28b60c:	fff440b4 	.word	0xfff440b4
  28b610:	00001b44 	.word	0x00001b44
  28b614:	fff440c8 	.word	0xfff440c8
  28b618:	00003014 	.word	0x00003014
  28b61c:	fff440d4 	.word	0xfff440d4
  28b620:	000029d0 	.word	0x000029d0
  28b624:	fff440e4 	.word	0xfff440e4
  28b628:	00000b0c 	.word	0x00000b0c
  28b62c:	fff440f0 	.word	0xfff440f0
  28b630:	000010dc 	.word	0x000010dc
  28b634:	fff44104 	.word	0xfff44104
  28b638:	00002450 	.word	0x00002450
  28b63c:	fff44114 	.word	0xfff44114
  28b640:	00000e50 	.word	0x00000e50
  28b644:	fff44128 	.word	0xfff44128
  28b648:	000035d8 	.word	0x000035d8
  28b64c:	fff4413c 	.word	0xfff4413c
  28b650:	00002040 	.word	0x00002040
  28b654:	fff44130 	.word	0xfff44130
  28b658:	000005a8 	.word	0x000005a8
  28b65c:	fff44148 	.word	0xfff44148
  28b660:	00000dc8 	.word	0x00000dc8
  28b664:	fff44164 	.word	0xfff44164
  28b668:	fff4416c 	.word	0xfff4416c
  28b66c:	00001884 	.word	0x00001884
  28b670:	fff44184 	.word	0xfff44184
