/* _ZN15WorldDescriptorC2EPKc
 * WorldDescriptor::WorldDescriptor(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63494
 * Address: 0x002b46b9  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63494
 * Status: analysis listing
 */

002b46b8 <_ZN15WorldDescriptorC2EPKc>:
  2b46b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b46ba:	4647      	mov	r7, r8
  2b46bc:	b480      	push	{r7}
  2b46be:	4c18      	ldr	r4, [pc, #96]	(2b4720 <_ZN15WorldDescriptorC2EPKc+0x68>)
  2b46c0:	4b18      	ldr	r3, [pc, #96]	(2b4724 <_ZN15WorldDescriptorC2EPKc+0x6c>)
  2b46c2:	4a19      	ldr	r2, [pc, #100]	(2b4728 <_ZN15WorldDescriptorC2EPKc+0x70>)
  2b46c4:	44a5      	add	sp, r4
  2b46c6:	4c19      	ldr	r4, [pc, #100]	(2b472c <_ZN15WorldDescriptorC2EPKc+0x74>)
  2b46c8:	af05      	add	r7, sp, #20
  2b46ca:	446a      	add	r2, sp
  2b46cc:	447c      	add	r4, pc
  2b46ce:	58e5      	ldr	r5, [r4, r3]
  2b46d0:	4680      	mov	r8, r0
  2b46d2:	ae01      	add	r6, sp, #4
  2b46d4:	682b      	ldr	r3, [r5, #0]
  2b46d6:	1c38      	adds	r0, r7, #0
  2b46d8:	6013      	str	r3, [r2, #0]
  2b46da:	2201      	movs	r2, #1
  2b46dc:	f0b5 fc0a 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2b46e0:	2201      	movs	r2, #1
  2b46e2:	1c39      	adds	r1, r7, #0
  2b46e4:	1c30      	adds	r0, r6, #0
  2b46e6:	f0b5 f931 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2b46ea:	4640      	mov	r0, r8
  2b46ec:	1c31      	adds	r1, r6, #0
  2b46ee:	f7ff ff89 	bl	2b4604 <_ZN7Structs15WorldDescriptor4ReadER10DataStream>
  2b46f2:	4b0f      	ldr	r3, [pc, #60]	(2b4730 <_ZN15WorldDescriptorC2EPKc+0x78>)
  2b46f4:	1c38      	adds	r0, r7, #0
  2b46f6:	58e3      	ldr	r3, [r4, r3]
  2b46f8:	3308      	adds	r3, #8
  2b46fa:	9301      	str	r3, [sp, #4]
  2b46fc:	f0b5 fc60 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2b4700:	4b09      	ldr	r3, [pc, #36]	(2b4728 <_ZN15WorldDescriptorC2EPKc+0x70>)
  2b4702:	4640      	mov	r0, r8
  2b4704:	446b      	add	r3, sp
  2b4706:	681a      	ldr	r2, [r3, #0]
  2b4708:	682b      	ldr	r3, [r5, #0]
  2b470a:	429a      	cmp	r2, r3
  2b470c:	d105      	bne.n	2b471a <_ZN15WorldDescriptorC2EPKc+0x62>
  2b470e:	2387      	movs	r3, #135
  2b4710:	00db      	lsls	r3, r3, #3
  2b4712:	449d      	add	sp, r3
  2b4714:	bc04      	pop	{r2}
  2b4716:	4690      	mov	r8, r2
  2b4718:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b471a:	f7ca e89a 	blx	27e850 <_stack+0x1fe850>
  2b471e:	46c0      	nop			(mov r8, r8)
  2b4720:	fffffbc8 	.word	0xfffffbc8
  2b4724:	00002ec8 	.word	0x00002ec8
  2b4728:	00000434 	.word	0x00000434
  2b472c:	003bf4b8 	.word	0x003bf4b8
  2b4730:	00002348 	.word	0x00002348
