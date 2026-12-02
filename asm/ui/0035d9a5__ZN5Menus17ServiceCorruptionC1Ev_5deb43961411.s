/* _ZN5Menus17ServiceCorruptionC1Ev
 * Menus::ServiceCorruption::ServiceCorruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68763
 * Address: 0x0035d9a5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68763
 * Status: analysis listing
 */

0035d9a4 <_ZN5Menus17ServiceCorruptionC1Ev>:
  35d9a4:	b530      	push	{r4, r5, lr}
  35d9a6:	4c0c      	ldr	r4, [pc, #48]	(35d9d8 <_ZN5Menus17ServiceCorruptionC1Ev+0x34>)
  35d9a8:	490c      	ldr	r1, [pc, #48]	(35d9dc <_ZN5Menus17ServiceCorruptionC1Ev+0x38>)
  35d9aa:	b083      	sub	sp, #12
  35d9ac:	447c      	add	r4, pc
  35d9ae:	1861      	adds	r1, r4, r1
  35d9b0:	1c05      	adds	r5, r0, #0
  35d9b2:	f7ff ffdb 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35d9b6:	4b0a      	ldr	r3, [pc, #40]	(35d9e0 <_ZN5Menus17ServiceCorruptionC1Ev+0x3c>)
  35d9b8:	1c28      	adds	r0, r5, #0
  35d9ba:	4669      	mov	r1, sp
  35d9bc:	58e3      	ldr	r3, [r4, r3]
  35d9be:	305c      	adds	r0, #92
  35d9c0:	2202      	movs	r2, #2
  35d9c2:	3308      	adds	r3, #8
  35d9c4:	602b      	str	r3, [r5, #0]
  35d9c6:	2310      	movs	r3, #16
  35d9c8:	9300      	str	r3, [sp, #0]
  35d9ca:	2305      	movs	r3, #5
  35d9cc:	9301      	str	r3, [sp, #4]
  35d9ce:	f7ff f99d 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35d9d2:	b003      	add	sp, #12
  35d9d4:	1c28      	adds	r0, r5, #0
  35d9d6:	bd30      	pop	{r4, r5, pc}
  35d9d8:	003161d8 	.word	0x003161d8
  35d9dc:	fff4fde4 	.word	0xfff4fde4
  35d9e0:	00000688 	.word	0x00000688
