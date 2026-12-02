/* _ZN16DestructibleInfoC2Ev
 * DestructibleInfo::DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68790
 * Address: 0x002a3539  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68790
 * Status: analysis listing
 */

002a3538 <_ZN16DestructibleInfoC2Ev>:
  2a3538:	b510      	push	{r4, lr}
  2a353a:	2300      	movs	r3, #0
  2a353c:	6003      	str	r3, [r0, #0]
  2a353e:	6043      	str	r3, [r0, #4]
  2a3540:	2301      	movs	r3, #1
  2a3542:	2200      	movs	r2, #0
  2a3544:	425b      	negs	r3, r3
  2a3546:	6283      	str	r3, [r0, #40]
  2a3548:	1c04      	adds	r4, r0, #0
  2a354a:	1c03      	adds	r3, r0, #0
  2a354c:	6102      	str	r2, [r0, #16]
  2a354e:	6142      	str	r2, [r0, #20]
  2a3550:	6182      	str	r2, [r0, #24]
  2a3552:	61c2      	str	r2, [r0, #28]
  2a3554:	6202      	str	r2, [r0, #32]
  2a3556:	6242      	str	r2, [r0, #36]
  2a3558:	2096      	movs	r0, #150
  2a355a:	332c      	adds	r3, #44
  2a355c:	2100      	movs	r1, #0
  2a355e:	0100      	lsls	r0, r0, #4
  2a3560:	310c      	adds	r1, #12
  2a3562:	601a      	str	r2, [r3, #0]
  2a3564:	605a      	str	r2, [r3, #4]
  2a3566:	609a      	str	r2, [r3, #8]
  2a3568:	330c      	adds	r3, #12
  2a356a:	4281      	cmp	r1, r0
  2a356c:	d1f8      	bne.n	2a3560 <_ZN16DestructibleInfoC2Ev+0x28>
  2a356e:	4b04      	ldr	r3, [pc, #16]	(2a3580 <_ZN16DestructibleInfoC2Ev+0x48>)
  2a3570:	2200      	movs	r2, #0
  2a3572:	1c20      	adds	r0, r4, #0
  2a3574:	50e2      	str	r2, [r4, r3]
  2a3576:	f7ff ffad 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a357a:	1c20      	adds	r0, r4, #0
  2a357c:	bd10      	pop	{r4, pc}
  2a357e:	46c0      	nop			(mov r8, r8)
  2a3580:	0000098c 	.word	0x0000098c
