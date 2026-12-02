/* _ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii
 * GS3DStuff::debug(glitch::video::IVideoDriver*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64743
 * Address: 0x0029005d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64743
 * Status: analysis listing
 */

0029005c <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii>:
  29005c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29005e:	4657      	mov	r7, sl
  290060:	4646      	mov	r6, r8
  290062:	b4c0      	push	{r6, r7}
  290064:	4e12      	ldr	r6, [pc, #72]	(2900b0 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x54>)
  290066:	1c1d      	adds	r5, r3, #0
  290068:	4b12      	ldr	r3, [pc, #72]	(2900b4 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x58>)
  29006a:	447e      	add	r6, pc
  29006c:	468a      	mov	sl, r1
  29006e:	58f3      	ldr	r3, [r6, r3]
  290070:	1c11      	adds	r1, r2, #0
  290072:	6818      	ldr	r0, [r3, #0]
  290074:	f00d fcf4 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  290078:	1e04      	subs	r4, r0, #0
  29007a:	d015      	beq.n	2900a8 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x4c>
  29007c:	4b0e      	ldr	r3, [pc, #56]	(2900b8 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x5c>)
  29007e:	22c8      	movs	r2, #200
  290080:	2724      	movs	r7, #36
  290082:	58f6      	ldr	r6, [r6, r3]
  290084:	4690      	mov	r8, r2
  290086:	e002      	b.n	29008e <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x32>
  290088:	68e4      	ldr	r4, [r4, #12]
  29008a:	2c00      	cmp	r4, #0
  29008c:	d00c      	beq.n	2900a8 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x4c>
  29008e:	5de3      	ldrb	r3, [r4, r7]
  290090:	56f3      	ldrsb	r3, [r6, r3]
  290092:	429d      	cmp	r5, r3
  290094:	d1f8      	bne.n	290088 <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x2c>
  290096:	6823      	ldr	r3, [r4, #0]
  290098:	4642      	mov	r2, r8
  29009a:	1c20      	adds	r0, r4, #0
  29009c:	589b      	ldr	r3, [r3, r2]
  29009e:	4651      	mov	r1, sl
  2900a0:	4798      	blx	r3
  2900a2:	68e4      	ldr	r4, [r4, #12]
  2900a4:	2c00      	cmp	r4, #0
  2900a6:	d1f2      	bne.n	29008e <_ZN9GS3DStuff5debugEPN6glitch5video12IVideoDriverEii+0x32>
  2900a8:	bc0c      	pop	{r2, r3}
  2900aa:	4690      	mov	r8, r2
  2900ac:	469a      	mov	sl, r3
  2900ae:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2900b0:	003e3b1a 	.word	0x003e3b1a
  2900b4:	000021ac 	.word	0x000021ac
  2900b8:	000005a4 	.word	0x000005a4
