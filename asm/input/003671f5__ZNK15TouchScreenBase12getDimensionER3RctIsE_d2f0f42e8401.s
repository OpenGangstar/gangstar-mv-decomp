/* _ZNK15TouchScreenBase12getDimensionER3RctIsE
 * TouchScreenBase::getDimension(Rct<short>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62953
 * Address: 0x003671f5  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62953
 * Status: analysis listing
 */

003671f4 <_ZNK15TouchScreenBase12getDimensionER3RctIsE>:
  3671f4:	b5f0      	push	{r4, r5, r6, r7, lr}
  3671f6:	4647      	mov	r7, r8
  3671f8:	b480      	push	{r7}
  3671fa:	6803      	ldr	r3, [r0, #0]
  3671fc:	1c0d      	adds	r5, r1, #0
  3671fe:	1c04      	adds	r4, r0, #0
  367200:	68db      	ldr	r3, [r3, #12]
  367202:	4798      	blx	r3
  367204:	6823      	ldr	r3, [r4, #0]
  367206:	0406      	lsls	r6, r0, #16
  367208:	1c20      	adds	r0, r4, #0
  36720a:	695b      	ldr	r3, [r3, #20]
  36720c:	4798      	blx	r3
  36720e:	6823      	ldr	r3, [r4, #0]
  367210:	0407      	lsls	r7, r0, #16
  367212:	1c20      	adds	r0, r4, #0
  367214:	691b      	ldr	r3, [r3, #16]
  367216:	4798      	blx	r3
  367218:	6823      	ldr	r3, [r4, #0]
  36721a:	0400      	lsls	r0, r0, #16
  36721c:	0c00      	lsrs	r0, r0, #16
  36721e:	4680      	mov	r8, r0
  367220:	699b      	ldr	r3, [r3, #24]
  367222:	1c20      	adds	r0, r4, #0
  367224:	4798      	blx	r3
  367226:	0c36      	lsrs	r6, r6, #16
  367228:	0c3f      	lsrs	r7, r7, #16
  36722a:	4643      	mov	r3, r8
  36722c:	80ae      	strh	r6, [r5, #4]
  36722e:	80ef      	strh	r7, [r5, #6]
  367230:	812b      	strh	r3, [r5, #8]
  367232:	8168      	strh	r0, [r5, #10]
  367234:	bc04      	pop	{r2}
  367236:	4690      	mov	r8, r2
  367238:	bdf0      	pop	{r4, r5, r6, r7, pc}
