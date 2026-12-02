/* _ZNK6Camera9isOnWaterEv
 * Camera::isOnWater() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58791
 * Address: 0x00350005  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Camera
 * Source file candidate: Camera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58791
 * Status: analysis listing
 */

00350004 <_ZNK6Camera9isOnWaterEv>:
  350004:	b530      	push	{r4, r5, lr}
  350006:	4c0d      	ldr	r4, [pc, #52]	(35003c <_ZNK6Camera9isOnWaterEv+0x38>)
  350008:	4b0d      	ldr	r3, [pc, #52]	(350040 <_ZNK6Camera9isOnWaterEv+0x3c>)
  35000a:	b083      	sub	sp, #12
  35000c:	447c      	add	r4, pc
  35000e:	58e5      	ldr	r5, [r4, r3]
  350010:	1c01      	adds	r1, r0, #0
  350012:	2200      	movs	r2, #0
  350014:	682b      	ldr	r3, [r5, #0]
  350016:	3108      	adds	r1, #8
  350018:	9200      	str	r2, [sp, #0]
  35001a:	1c18      	adds	r0, r3, #0
  35001c:	4a09      	ldr	r2, [pc, #36]	(350044 <_ZNK6Camera9isOnWaterEv+0x40>)
  35001e:	2300      	movs	r3, #0
  350020:	f75e fd08 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  350024:	682b      	ldr	r3, [r5, #0]
  350026:	b003      	add	sp, #12
  350028:	6b1b      	ldr	r3, [r3, #48]
  35002a:	8818      	ldrh	r0, [r3, #0]
  35002c:	4b06      	ldr	r3, [pc, #24]	(350048 <_ZNK6Camera9isOnWaterEv+0x44>)
  35002e:	58e3      	ldr	r3, [r4, r3]
  350030:	681b      	ldr	r3, [r3, #0]
  350032:	1ac0      	subs	r0, r0, r3
  350034:	4243      	negs	r3, r0
  350036:	4158      	adcs	r0, r3
  350038:	bd30      	pop	{r4, r5, pc}
  35003a:	46c0      	nop			(mov r8, r8)
  35003c:	00323b78 	.word	0x00323b78
  350040:	00000a24 	.word	0x00000a24
  350044:	41200000 	.word	0x41200000
  350048:	000033a4 	.word	0x000033a4
