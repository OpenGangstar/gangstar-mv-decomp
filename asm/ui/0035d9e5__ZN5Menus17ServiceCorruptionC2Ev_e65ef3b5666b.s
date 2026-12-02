/* _ZN5Menus17ServiceCorruptionC2Ev
 * Menus::ServiceCorruption::ServiceCorruption()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47262
 * Address: 0x0035d9e5  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47262
 * Status: analysis listing
 */

0035d9e4 <_ZN5Menus17ServiceCorruptionC2Ev>:
  35d9e4:	b530      	push	{r4, r5, lr}
  35d9e6:	4c0c      	ldr	r4, [pc, #48]	(35da18 <_ZN5Menus17ServiceCorruptionC2Ev+0x34>)
  35d9e8:	490c      	ldr	r1, [pc, #48]	(35da1c <_ZN5Menus17ServiceCorruptionC2Ev+0x38>)
  35d9ea:	b083      	sub	sp, #12
  35d9ec:	447c      	add	r4, pc
  35d9ee:	1861      	adds	r1, r4, r1
  35d9f0:	1c05      	adds	r5, r0, #0
  35d9f2:	f7ff ffbb 	bl	35d96c <_ZN5Menus8ServicesC2EPKc>
  35d9f6:	4b0a      	ldr	r3, [pc, #40]	(35da20 <_ZN5Menus17ServiceCorruptionC2Ev+0x3c>)
  35d9f8:	1c28      	adds	r0, r5, #0
  35d9fa:	4669      	mov	r1, sp
  35d9fc:	58e3      	ldr	r3, [r4, r3]
  35d9fe:	305c      	adds	r0, #92
  35da00:	2202      	movs	r2, #2
  35da02:	3308      	adds	r3, #8
  35da04:	602b      	str	r3, [r5, #0]
  35da06:	2310      	movs	r3, #16
  35da08:	9300      	str	r3, [sp, #0]
  35da0a:	2305      	movs	r3, #5
  35da0c:	9301      	str	r3, [sp, #4]
  35da0e:	f7ff f97d 	bl	35cd0c <_ZN7gameswf5arrayIiE6appendEPKii>
  35da12:	b003      	add	sp, #12
  35da14:	1c28      	adds	r0, r5, #0
  35da16:	bd30      	pop	{r4, r5, pc}
  35da18:	00316198 	.word	0x00316198
  35da1c:	fff4fde4 	.word	0xfff4fde4
  35da20:	00000688 	.word	0x00000688
