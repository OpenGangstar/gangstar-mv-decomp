/* _ZN11MyBillboard15setPositionHackEv
 * MyBillboard::setPositionHack()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68407
 * Address: 0x002dd03d  Size: 0x7e
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:MyBillboard
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68407
 * Status: analysis listing
 */

002dd03c <_ZN11MyBillboard15setPositionHackEv>:
  2dd03c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dd03e:	4647      	mov	r7, r8
  2dd040:	b480      	push	{r7}
  2dd042:	258a      	movs	r5, #138
  2dd044:	006d      	lsls	r5, r5, #1
  2dd046:	5943      	ldr	r3, [r0, r5]
  2dd048:	27e4      	movs	r7, #228
  2dd04a:	1c04      	adds	r4, r0, #0
  2dd04c:	59d8      	ldr	r0, [r3, r7]
  2dd04e:	22b8      	movs	r2, #184
  2dd050:	b086      	sub	sp, #24
  2dd052:	6803      	ldr	r3, [r0, #0]
  2dd054:	2101      	movs	r1, #1
  2dd056:	4690      	mov	r8, r2
  2dd058:	589b      	ldr	r3, [r3, r2]
  2dd05a:	4798      	blx	r3
  2dd05c:	5963      	ldr	r3, [r4, r5]
  2dd05e:	ae03      	add	r6, sp, #12
  2dd060:	1c30      	adds	r0, r6, #0
  2dd062:	59d9      	ldr	r1, [r3, r7]
  2dd064:	f10c fa9c 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  2dd068:	23fa      	movs	r3, #250
  2dd06a:	005b      	lsls	r3, r3, #1
  2dd06c:	58e1      	ldr	r1, [r4, r3]
  2dd06e:	6870      	ldr	r0, [r6, #4]
  2dd070:	f7a1 efb4 	blx	27efdc <_stack+0x1fefdc>
  2dd074:	23fc      	movs	r3, #252
  2dd076:	005b      	lsls	r3, r3, #1
  2dd078:	58e1      	ldr	r1, [r4, r3]
  2dd07a:	1c07      	adds	r7, r0, #0
  2dd07c:	68b0      	ldr	r0, [r6, #8]
  2dd07e:	f7a1 efae 	blx	27efdc <_stack+0x1fefdc>
  2dd082:	23f8      	movs	r3, #248
  2dd084:	005b      	lsls	r3, r3, #1
  2dd086:	58e1      	ldr	r1, [r4, r3]
  2dd088:	1c06      	adds	r6, r0, #0
  2dd08a:	9803      	ldr	r0, [sp, #12]
  2dd08c:	f7a1 efa6 	blx	27efdc <_stack+0x1fefdc>
  2dd090:	466d      	mov	r5, sp
  2dd092:	606f      	str	r7, [r5, #4]
  2dd094:	60ae      	str	r6, [r5, #8]
  2dd096:	6862      	ldr	r2, [r4, #4]
  2dd098:	9000      	str	r0, [sp, #0]
  2dd09a:	1d26      	adds	r6, r4, #4
  2dd09c:	23a4      	movs	r3, #164
  2dd09e:	1c30      	adds	r0, r6, #0
  2dd0a0:	58d3      	ldr	r3, [r2, r3]
  2dd0a2:	4669      	mov	r1, sp
  2dd0a4:	4798      	blx	r3
  2dd0a6:	6863      	ldr	r3, [r4, #4]
  2dd0a8:	4642      	mov	r2, r8
  2dd0aa:	1c30      	adds	r0, r6, #0
  2dd0ac:	589b      	ldr	r3, [r3, r2]
  2dd0ae:	2101      	movs	r1, #1
  2dd0b0:	4798      	blx	r3
  2dd0b2:	b006      	add	sp, #24
  2dd0b4:	bc04      	pop	{r2}
  2dd0b6:	4690      	mov	r8, r2
  2dd0b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
