/* _ZN7DayTime4initEv
 * DayTime::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60875
 * Address: 0x0031fa59  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60875
 * Status: analysis listing
 */

0031fa58 <_ZN7DayTime4initEv>:
  31fa58:	4b03      	ldr	r3, [pc, #12]	(31fa68 <_ZN7DayTime4initEv+0x10>)
  31fa5a:	4a04      	ldr	r2, [pc, #16]	(31fa6c <_ZN7DayTime4initEv+0x14>)
  31fa5c:	447b      	add	r3, pc
  31fa5e:	589a      	ldr	r2, [r3, r2]
  31fa60:	2301      	movs	r3, #1
  31fa62:	425b      	negs	r3, r3
  31fa64:	6253      	str	r3, [r2, #36]
  31fa66:	4770      	bx	lr
  31fa68:	00354128 	.word	0x00354128
  31fa6c:	000005c4 	.word	0x000005c4
