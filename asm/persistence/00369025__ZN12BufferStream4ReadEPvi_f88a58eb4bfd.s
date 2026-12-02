/* _ZN12BufferStream4ReadEPvi
 * BufferStream::Read(void*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52948
 * Address: 0x00369025  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:BufferStream
 * Source file candidate: BufferStream.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52948
 * Status: analysis listing
 */

00369024 <_ZN12BufferStream4ReadEPvi>:
  369024:	b570      	push	{r4, r5, r6, lr}
  369026:	2383      	movs	r3, #131
  369028:	1c04      	adds	r4, r0, #0
  36902a:	00db      	lsls	r3, r3, #3
  36902c:	1c15      	adds	r5, r2, #0
  36902e:	58e2      	ldr	r2, [r4, r3]
  369030:	2382      	movs	r3, #130
  369032:	00db      	lsls	r3, r3, #3
  369034:	58e3      	ldr	r3, [r4, r3]
  369036:	1c08      	adds	r0, r1, #0
  369038:	18a9      	adds	r1, r5, r2
  36903a:	4299      	cmp	r1, r3
  36903c:	dd00      	ble.n	369040 <_ZN12BufferStream4ReadEPvi+0x1c>
  36903e:	1a9d      	subs	r5, r3, r2
  369040:	4b06      	ldr	r3, [pc, #24]	(36905c <_ZN12BufferStream4ReadEPvi+0x38>)
  369042:	58e1      	ldr	r1, [r4, r3]
  369044:	1889      	adds	r1, r1, r2
  369046:	1c2a      	adds	r2, r5, #0
  369048:	f715 ee30 	blx	27ecac <_stack+0x1fecac>
  36904c:	2383      	movs	r3, #131
  36904e:	00db      	lsls	r3, r3, #3
  369050:	58e2      	ldr	r2, [r4, r3]
  369052:	1c28      	adds	r0, r5, #0
  369054:	18aa      	adds	r2, r5, r2
  369056:	50e2      	str	r2, [r4, r3]
  369058:	bd70      	pop	{r4, r5, r6, pc}
  36905a:	46c0      	nop			(mov r8, r8)
  36905c:	0000040c 	.word	0x0000040c
