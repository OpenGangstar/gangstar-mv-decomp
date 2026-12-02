/* _ZN16DestructibleInfoC1Ev
 * DestructibleInfo::DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47457
 * Address: 0x002a34ed  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47457
 * Status: analysis listing
 */

002a34ec <_ZN16DestructibleInfoC1Ev>:
  2a34ec:	b510      	push	{r4, lr}
  2a34ee:	2300      	movs	r3, #0
  2a34f0:	6003      	str	r3, [r0, #0]
  2a34f2:	6043      	str	r3, [r0, #4]
  2a34f4:	2301      	movs	r3, #1
  2a34f6:	2200      	movs	r2, #0
  2a34f8:	425b      	negs	r3, r3
  2a34fa:	6283      	str	r3, [r0, #40]
  2a34fc:	1c04      	adds	r4, r0, #0
  2a34fe:	1c03      	adds	r3, r0, #0
  2a3500:	6102      	str	r2, [r0, #16]
  2a3502:	6142      	str	r2, [r0, #20]
  2a3504:	6182      	str	r2, [r0, #24]
  2a3506:	61c2      	str	r2, [r0, #28]
  2a3508:	6202      	str	r2, [r0, #32]
  2a350a:	6242      	str	r2, [r0, #36]
  2a350c:	2096      	movs	r0, #150
  2a350e:	332c      	adds	r3, #44
  2a3510:	2100      	movs	r1, #0
  2a3512:	0100      	lsls	r0, r0, #4
  2a3514:	310c      	adds	r1, #12
  2a3516:	601a      	str	r2, [r3, #0]
  2a3518:	605a      	str	r2, [r3, #4]
  2a351a:	609a      	str	r2, [r3, #8]
  2a351c:	330c      	adds	r3, #12
  2a351e:	4281      	cmp	r1, r0
  2a3520:	d1f8      	bne.n	2a3514 <_ZN16DestructibleInfoC1Ev+0x28>
  2a3522:	4b04      	ldr	r3, [pc, #16]	(2a3534 <_ZN16DestructibleInfoC1Ev+0x48>)
  2a3524:	2200      	movs	r2, #0
  2a3526:	1c20      	adds	r0, r4, #0
  2a3528:	50e2      	str	r2, [r4, r3]
  2a352a:	f7ff ffd3 	bl	2a34d4 <_ZN16DestructibleInfo4InitEv>
  2a352e:	1c20      	adds	r0, r4, #0
  2a3530:	bd10      	pop	{r4, pc}
  2a3532:	46c0      	nop			(mov r8, r8)
  2a3534:	0000098c 	.word	0x0000098c
