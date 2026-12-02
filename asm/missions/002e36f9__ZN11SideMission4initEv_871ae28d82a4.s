/* _ZN11SideMission4initEv
 * SideMission::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63741
 * Address: 0x002e36f9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63741
 * Status: analysis listing
 */

002e36f8 <_ZN11SideMission4initEv>:
  2e36f8:	2201      	movs	r2, #1
  2e36fa:	6082      	str	r2, [r0, #8]
  2e36fc:	4a04      	ldr	r2, [pc, #16]	(2e3710 <_ZN11SideMission4initEv+0x18>)
  2e36fe:	2300      	movs	r3, #0
  2e3700:	6043      	str	r3, [r0, #4]
  2e3702:	60c2      	str	r2, [r0, #12]
  2e3704:	2200      	movs	r2, #0
  2e3706:	6102      	str	r2, [r0, #16]
  2e3708:	6143      	str	r3, [r0, #20]
  2e370a:	6183      	str	r3, [r0, #24]
  2e370c:	7703      	strb	r3, [r0, #28]
  2e370e:	4770      	bx	lr
  2e3710:	ffffd8f1 	.word	0xffffd8f1
