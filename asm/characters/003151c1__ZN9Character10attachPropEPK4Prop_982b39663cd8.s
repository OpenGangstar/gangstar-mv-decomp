/* _ZN9Character10attachPropEPK4Prop
 * Character::attachProp(Prop const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71845
 * Address: 0x003151c1  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71845
 * Status: analysis listing
 */

003151c0 <_ZN9Character10attachPropEPK4Prop>:
  3151c0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3151c2:	4647      	mov	r7, r8
  3151c4:	b480      	push	{r7}
  3151c6:	b092      	sub	sp, #72
  3151c8:	1c0d      	adds	r5, r1, #0
  3151ca:	4680      	mov	r8, r0
  3151cc:	6849      	ldr	r1, [r1, #4]
  3151ce:	6900      	ldr	r0, [r0, #16]
  3151d0:	f0d5 fa90 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3151d4:	68a9      	ldr	r1, [r5, #8]
  3151d6:	1c07      	adds	r7, r0, #0
  3151d8:	6828      	ldr	r0, [r5, #0]
  3151da:	f0d5 fa8b 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3151de:	ac01      	add	r4, sp, #4
  3151e0:	1c06      	adds	r6, r0, #0
  3151e2:	2100      	movs	r1, #0
  3151e4:	1c20      	adds	r0, r4, #0
  3151e6:	2240      	movs	r2, #64
  3151e8:	f769 ebb6 	blx	27e958 <_stack+0x1fe958>
  3151ec:	23fe      	movs	r3, #254
  3151ee:	059b      	lsls	r3, r3, #22
  3151f0:	9301      	str	r3, [sp, #4]
  3151f2:	6163      	str	r3, [r4, #20]
  3151f4:	62a3      	str	r3, [r4, #40]
  3151f6:	63e3      	str	r3, [r4, #60]
  3151f8:	2201      	movs	r2, #1
  3151fa:	2340      	movs	r3, #64
  3151fc:	54e2      	strb	r2, [r4, r3]
  3151fe:	6833      	ldr	r3, [r6, #0]
  315200:	1c30      	adds	r0, r6, #0
  315202:	1c21      	adds	r1, r4, #0
  315204:	6c5b      	ldr	r3, [r3, #68]
  315206:	4798      	blx	r3
  315208:	683b      	ldr	r3, [r7, #0]
  31520a:	1c38      	adds	r0, r7, #0
  31520c:	1c31      	adds	r1, r6, #0
  31520e:	6ddb      	ldr	r3, [r3, #92]
  315210:	4798      	blx	r3
  315212:	23ba      	movs	r3, #186
  315214:	4642      	mov	r2, r8
  315216:	00db      	lsls	r3, r3, #3
  315218:	b012      	add	sp, #72
  31521a:	50d5      	str	r5, [r2, r3]
  31521c:	bc04      	pop	{r2}
  31521e:	4690      	mov	r8, r2
  315220:	bdf0      	pop	{r4, r5, r6, r7, pc}
