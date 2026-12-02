/* _ZN12BufferStream10ReadStringEPPc
 * BufferStream::ReadString(char**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64284
 * Address: 0x00369061  Size: 0x68
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64284
 * Status: analysis listing
 */

00369060 <_ZN12BufferStream10ReadStringEPPc>:
  369060:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  369062:	4657      	mov	r7, sl
  369064:	4646      	mov	r6, r8
  369066:	b4c0      	push	{r6, r7}
  369068:	4f14      	ldr	r7, [pc, #80]	(3690bc <_ZN12BufferStream10ReadStringEPPc+0x5c>)
  36906a:	2483      	movs	r4, #131
  36906c:	00e4      	lsls	r4, r4, #3
  36906e:	1c0e      	adds	r6, r1, #0
  369070:	5902      	ldr	r2, [r0, r4]
  369072:	59c1      	ldr	r1, [r0, r7]
  369074:	4b12      	ldr	r3, [pc, #72]	(3690c0 <_ZN12BufferStream10ReadStringEPPc+0x60>)
  369076:	1c05      	adds	r5, r0, #0
  369078:	568a      	ldrsb	r2, [r1, r2]
  36907a:	2101      	movs	r1, #1
  36907c:	468a      	mov	sl, r1
  36907e:	4911      	ldr	r1, [pc, #68]	(3690c4 <_ZN12BufferStream10ReadStringEPPc+0x64>)
  369080:	4690      	mov	r8, r2
  369082:	44c2      	add	sl, r8
  369084:	447b      	add	r3, pc
  369086:	1859      	adds	r1, r3, r1
  369088:	4650      	mov	r0, sl
  36908a:	229e      	movs	r2, #158
  36908c:	2302      	movs	r3, #2
  36908e:	f718 fa47 	bl	281520 <_Z11CustomAllocjPKcii>
  369092:	6030      	str	r0, [r6, #0]
  369094:	5929      	ldr	r1, [r5, r4]
  369096:	59eb      	ldr	r3, [r5, r7]
  369098:	4642      	mov	r2, r8
  36909a:	3101      	adds	r1, #1
  36909c:	1859      	adds	r1, r3, r1
  36909e:	f715 ee06 	blx	27ecac <_stack+0x1fecac>
  3690a2:	6833      	ldr	r3, [r6, #0]
  3690a4:	4641      	mov	r1, r8
  3690a6:	2200      	movs	r2, #0
  3690a8:	545a      	strb	r2, [r3, r1]
  3690aa:	592b      	ldr	r3, [r5, r4]
  3690ac:	4650      	mov	r0, sl
  3690ae:	4453      	add	r3, sl
  3690b0:	512b      	str	r3, [r5, r4]
  3690b2:	bc0c      	pop	{r2, r3}
  3690b4:	4690      	mov	r8, r2
  3690b6:	469a      	mov	sl, r3
  3690b8:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3690ba:	46c0      	nop			(mov r8, r8)
  3690bc:	0000040c 	.word	0x0000040c
  3690c0:	0030ab00 	.word	0x0030ab00
  3690c4:	fff513fc 	.word	0xfff513fc
