/* _ZN7ASprite15GetAnimDurationEi
 * ASprite::GetAnimDuration(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51203
 * Address: 0x003638d5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:ASprite
 * Source file candidate: ASprite.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51203
 * Status: analysis listing
 */

003638d4 <_ZN7ASprite15GetAnimDurationEi>:
  3638d4:	b570      	push	{r4, r5, r6, lr}
  3638d6:	6843      	ldr	r3, [r0, #4]
  3638d8:	1c05      	adds	r5, r0, #0
  3638da:	6b1c      	ldr	r4, [r3, #48]
  3638dc:	191b      	adds	r3, r3, r4
  3638de:	004c      	lsls	r4, r1, #1
  3638e0:	1861      	adds	r1, r4, r1
  3638e2:	0089      	lsls	r1, r1, #2
  3638e4:	185c      	adds	r4, r3, r1
  3638e6:	f71e fd8f 	bl	282408 <_ZN11Application11GetInstanceEv>
  3638ea:	7861      	ldrb	r1, [r4, #1]
  3638ec:	7823      	ldrb	r3, [r4, #0]
  3638ee:	2000      	movs	r0, #0
  3638f0:	0209      	lsls	r1, r1, #8
  3638f2:	4319      	orrs	r1, r3
  3638f4:	0409      	lsls	r1, r1, #16
  3638f6:	1409      	asrs	r1, r1, #16
  3638f8:	2900      	cmp	r1, #0
  3638fa:	dd16      	ble.n	36392a <_ZN7ASprite15GetAnimDurationEi+0x56>
  3638fc:	686b      	ldr	r3, [r5, #4]
  3638fe:	78e2      	ldrb	r2, [r4, #3]
  363900:	6b5d      	ldr	r5, [r3, #52]
  363902:	0212      	lsls	r2, r2, #8
  363904:	195d      	adds	r5, r3, r5
  363906:	78a3      	ldrb	r3, [r4, #2]
  363908:	431a      	orrs	r2, r3
  36390a:	0412      	lsls	r2, r2, #16
  36390c:	1412      	asrs	r2, r2, #16
  36390e:	00d3      	lsls	r3, r2, #3
  363910:	189b      	adds	r3, r3, r2
  363912:	1852      	adds	r2, r2, r1
  363914:	00d4      	lsls	r4, r2, #3
  363916:	18a4      	adds	r4, r4, r2
  363918:	18ea      	adds	r2, r5, r3
  36391a:	7891      	ldrb	r1, [r2, #2]
  36391c:	78d2      	ldrb	r2, [r2, #3]
  36391e:	3309      	adds	r3, #9
  363920:	0212      	lsls	r2, r2, #8
  363922:	430a      	orrs	r2, r1
  363924:	1880      	adds	r0, r0, r2
  363926:	42a3      	cmp	r3, r4
  363928:	d1f6      	bne.n	363918 <_ZN7ASprite15GetAnimDurationEi+0x44>
  36392a:	bd70      	pop	{r4, r5, r6, pc}
