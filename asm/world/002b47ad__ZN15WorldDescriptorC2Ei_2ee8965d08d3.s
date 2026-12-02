/* _ZN15WorldDescriptorC2Ei
 * WorldDescriptor::WorldDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62590
 * Address: 0x002b47ad  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62590
 * Status: analysis listing
 */

002b47ac <_ZN15WorldDescriptorC2Ei>:
  2b47ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b47ae:	4647      	mov	r7, r8
  2b47b0:	b480      	push	{r7}
  2b47b2:	4c17      	ldr	r4, [pc, #92]	(2b4810 <_ZN15WorldDescriptorC2Ei+0x64>)
  2b47b4:	4b17      	ldr	r3, [pc, #92]	(2b4814 <_ZN15WorldDescriptorC2Ei+0x68>)
  2b47b6:	4a18      	ldr	r2, [pc, #96]	(2b4818 <_ZN15WorldDescriptorC2Ei+0x6c>)
  2b47b8:	44a5      	add	sp, r4
  2b47ba:	4c18      	ldr	r4, [pc, #96]	(2b481c <_ZN15WorldDescriptorC2Ei+0x70>)
  2b47bc:	446a      	add	r2, sp
  2b47be:	af05      	add	r7, sp, #20
  2b47c0:	447c      	add	r4, pc
  2b47c2:	58e5      	ldr	r5, [r4, r3]
  2b47c4:	4680      	mov	r8, r0
  2b47c6:	ae01      	add	r6, sp, #4
  2b47c8:	682b      	ldr	r3, [r5, #0]
  2b47ca:	1c38      	adds	r0, r7, #0
  2b47cc:	6013      	str	r3, [r2, #0]
  2b47ce:	f0b5 fb51 	bl	369e74 <_ZN9ResStreamC1Ei>
  2b47d2:	2201      	movs	r2, #1
  2b47d4:	1c39      	adds	r1, r7, #0
  2b47d6:	1c30      	adds	r0, r6, #0
  2b47d8:	f0b5 f8b8 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2b47dc:	4640      	mov	r0, r8
  2b47de:	1c31      	adds	r1, r6, #0
  2b47e0:	f7ff ff10 	bl	2b4604 <_ZN7Structs15WorldDescriptor4ReadER10DataStream>
  2b47e4:	4b0e      	ldr	r3, [pc, #56]	(2b4820 <_ZN15WorldDescriptorC2Ei+0x74>)
  2b47e6:	1c38      	adds	r0, r7, #0
  2b47e8:	58e3      	ldr	r3, [r4, r3]
  2b47ea:	3308      	adds	r3, #8
  2b47ec:	9301      	str	r3, [sp, #4]
  2b47ee:	f0b5 fbe7 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2b47f2:	4b09      	ldr	r3, [pc, #36]	(2b4818 <_ZN15WorldDescriptorC2Ei+0x6c>)
  2b47f4:	4640      	mov	r0, r8
  2b47f6:	446b      	add	r3, sp
  2b47f8:	681a      	ldr	r2, [r3, #0]
  2b47fa:	682b      	ldr	r3, [r5, #0]
  2b47fc:	429a      	cmp	r2, r3
  2b47fe:	d105      	bne.n	2b480c <_ZN15WorldDescriptorC2Ei+0x60>
  2b4800:	2387      	movs	r3, #135
  2b4802:	00db      	lsls	r3, r3, #3
  2b4804:	449d      	add	sp, r3
  2b4806:	bc04      	pop	{r2}
  2b4808:	4690      	mov	r8, r2
  2b480a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b480c:	f7ca e820 	blx	27e850 <_stack+0x1fe850>
  2b4810:	fffffbc8 	.word	0xfffffbc8
  2b4814:	00002ec8 	.word	0x00002ec8
  2b4818:	00000434 	.word	0x00000434
  2b481c:	003bf3c4 	.word	0x003bf3c4
  2b4820:	00002348 	.word	0x00002348
