/* _ZN4Lock11getInstanceEv
 * Lock::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69325
 * Address: 0x00323605  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69325
 * Status: analysis listing
 */

00323604 <_ZN4Lock11getInstanceEv>:
  323604:	b570      	push	{r4, r5, r6, lr}
  323606:	4c0c      	ldr	r4, [pc, #48]	(323638 <_ZN4Lock11getInstanceEv+0x34>)
  323608:	4b0c      	ldr	r3, [pc, #48]	(32363c <_ZN4Lock11getInstanceEv+0x38>)
  32360a:	447c      	add	r4, pc
  32360c:	58e6      	ldr	r6, [r4, r3]
  32360e:	6835      	ldr	r5, [r6, #0]
  323610:	2d00      	cmp	r5, #0
  323612:	d001      	beq.n	323618 <_ZN4Lock11getInstanceEv+0x14>
  323614:	1c28      	adds	r0, r5, #0
  323616:	bd70      	pop	{r4, r5, r6, pc}
  323618:	4909      	ldr	r1, [pc, #36]	(323640 <_ZN4Lock11getInstanceEv+0x3c>)
  32361a:	2210      	movs	r2, #16
  32361c:	2301      	movs	r3, #1
  32361e:	1861      	adds	r1, r4, r1
  323620:	2010      	movs	r0, #16
  323622:	f75d ff7d 	bl	281520 <_Z11CustomAllocjPKcii>
  323626:	4907      	ldr	r1, [pc, #28]	(323644 <_ZN4Lock11getInstanceEv+0x40>)
  323628:	1c05      	adds	r5, r0, #0
  32362a:	2200      	movs	r2, #0
  32362c:	1861      	adds	r1, r4, r1
  32362e:	2301      	movs	r3, #1
  323630:	f7ff fe78 	bl	323324 <_ZN4LockC1EPKcPN6glitch5scene10ISceneNodeEb>
  323634:	6035      	str	r5, [r6, #0]
  323636:	e7ed      	b.n	323614 <_ZN4Lock11getInstanceEv+0x10>
  323638:	0035057a 	.word	0x0035057a
  32363c:	00000844 	.word	0x00000844
  323640:	fff49ff0 	.word	0xfff49ff0
  323644:	fff4a02c 	.word	0xfff4a02c
