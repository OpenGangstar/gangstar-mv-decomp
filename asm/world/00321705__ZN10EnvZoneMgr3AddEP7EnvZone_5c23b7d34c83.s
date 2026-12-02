/* _ZN10EnvZoneMgr3AddEP7EnvZone
 * EnvZoneMgr::Add(EnvZone*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51668
 * Address: 0x00321705  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneMgr
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51668
 * Status: analysis listing
 */

00321704 <_ZN10EnvZoneMgr3AddEP7EnvZone>:
  321704:	b500      	push	{lr}
  321706:	b087      	sub	sp, #28
  321708:	9103      	str	r1, [sp, #12]
  32170a:	6981      	ldr	r1, [r0, #24]
  32170c:	69c3      	ldr	r3, [r0, #28]
  32170e:	4299      	cmp	r1, r3
  321710:	d006      	beq.n	321720 <_ZN10EnvZoneMgr3AddEP7EnvZone+0x1c>
  321712:	9b03      	ldr	r3, [sp, #12]
  321714:	600b      	str	r3, [r1, #0]
  321716:	6983      	ldr	r3, [r0, #24]
  321718:	3304      	adds	r3, #4
  32171a:	6183      	str	r3, [r0, #24]
  32171c:	b007      	add	sp, #28
  32171e:	bd00      	pop	{pc}
  321720:	2301      	movs	r3, #1
  321722:	9300      	str	r3, [sp, #0]
  321724:	9301      	str	r3, [sp, #4]
  321726:	3014      	adds	r0, #20
  321728:	aa03      	add	r2, sp, #12
  32172a:	ab05      	add	r3, sp, #20
  32172c:	f7ff ff00 	bl	321530 <_ZNSt6vectorIP7EnvZone13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  321730:	e7f4      	b.n	32171c <_ZN10EnvZoneMgr3AddEP7EnvZone+0x18>
