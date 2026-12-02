/* _ZN10AnimObject4DrawEv
 * AnimObject::Draw()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56986
 * Address: 0x00363201  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56986
 * Status: analysis listing
 */

00363200 <_ZN10AnimObject4DrawEv>:
  363200:	b5f0      	push	{r4, r5, r6, r7, lr}
  363202:	4647      	mov	r7, r8
  363204:	b480      	push	{r7}
  363206:	6a85      	ldr	r5, [r0, #40]
  363208:	b082      	sub	sp, #8
  36320a:	1c04      	adds	r4, r0, #0
  36320c:	2d00      	cmp	r5, #0
  36320e:	d01d      	beq.n	36324c <_ZN10AnimObject4DrawEv+0x4c>
  363210:	6906      	ldr	r6, [r0, #16]
  363212:	2e00      	cmp	r6, #0
  363214:	db1a      	blt.n	36324c <_ZN10AnimObject4DrawEv+0x4c>
  363216:	6940      	ldr	r0, [r0, #20]
  363218:	f71b ebbc 	blx	27e994 <_stack+0x1fe994>
  36321c:	1c31      	adds	r1, r6, #0
  36321e:	1c02      	adds	r2, r0, #0
  363220:	1c28      	adds	r0, r5, #0
  363222:	f000 fb83 	bl	36392c <_ZN7ASprite9GetAFrameEii>
  363226:	1c07      	adds	r7, r0, #0
  363228:	6860      	ldr	r0, [r4, #4]
  36322a:	f71b ebb4 	blx	27e994 <_stack+0x1fe994>
  36322e:	4680      	mov	r8, r0
  363230:	68a0      	ldr	r0, [r4, #8]
  363232:	f71b ebb0 	blx	27e994 <_stack+0x1fe994>
  363236:	6aa6      	ldr	r6, [r4, #40]
  363238:	6925      	ldr	r5, [r4, #16]
  36323a:	2300      	movs	r3, #0
  36323c:	9000      	str	r0, [sp, #0]
  36323e:	9301      	str	r3, [sp, #4]
  363240:	1c30      	adds	r0, r6, #0
  363242:	1c29      	adds	r1, r5, #0
  363244:	1c3a      	adds	r2, r7, #0
  363246:	4643      	mov	r3, r8
  363248:	f001 faec 	bl	364824 <_ZNK7ASprite11PaintAFrameEiiiii>
  36324c:	b002      	add	sp, #8
  36324e:	bc04      	pop	{r2}
  363250:	4690      	mov	r8, r2
  363252:	bdf0      	pop	{r4, r5, r6, r7, pc}
