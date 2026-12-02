/* _ZN15WorldDescriptorC1EPKc
 * WorldDescriptor::WorldDescriptor(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68005
 * Address: 0x002b463d  Size: 0x7c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68005
 * Status: analysis listing
 */

002b463c <_ZN15WorldDescriptorC1EPKc>:
  2b463c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b463e:	4647      	mov	r7, r8
  2b4640:	b480      	push	{r7}
  2b4642:	4c18      	ldr	r4, [pc, #96]	(2b46a4 <_ZN15WorldDescriptorC1EPKc+0x68>)
  2b4644:	4b18      	ldr	r3, [pc, #96]	(2b46a8 <_ZN15WorldDescriptorC1EPKc+0x6c>)
  2b4646:	4a19      	ldr	r2, [pc, #100]	(2b46ac <_ZN15WorldDescriptorC1EPKc+0x70>)
  2b4648:	44a5      	add	sp, r4
  2b464a:	4c19      	ldr	r4, [pc, #100]	(2b46b0 <_ZN15WorldDescriptorC1EPKc+0x74>)
  2b464c:	af05      	add	r7, sp, #20
  2b464e:	446a      	add	r2, sp
  2b4650:	447c      	add	r4, pc
  2b4652:	58e5      	ldr	r5, [r4, r3]
  2b4654:	4680      	mov	r8, r0
  2b4656:	ae01      	add	r6, sp, #4
  2b4658:	682b      	ldr	r3, [r5, #0]
  2b465a:	1c38      	adds	r0, r7, #0
  2b465c:	6013      	str	r3, [r2, #0]
  2b465e:	2201      	movs	r2, #1
  2b4660:	f0b5 fc48 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2b4664:	2201      	movs	r2, #1
  2b4666:	1c39      	adds	r1, r7, #0
  2b4668:	1c30      	adds	r0, r6, #0
  2b466a:	f0b5 f96f 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2b466e:	4640      	mov	r0, r8
  2b4670:	1c31      	adds	r1, r6, #0
  2b4672:	f7ff ffc7 	bl	2b4604 <_ZN7Structs15WorldDescriptor4ReadER10DataStream>
  2b4676:	4b0f      	ldr	r3, [pc, #60]	(2b46b4 <_ZN15WorldDescriptorC1EPKc+0x78>)
  2b4678:	1c38      	adds	r0, r7, #0
  2b467a:	58e3      	ldr	r3, [r4, r3]
  2b467c:	3308      	adds	r3, #8
  2b467e:	9301      	str	r3, [sp, #4]
  2b4680:	f0b5 fc9e 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2b4684:	4b09      	ldr	r3, [pc, #36]	(2b46ac <_ZN15WorldDescriptorC1EPKc+0x70>)
  2b4686:	4640      	mov	r0, r8
  2b4688:	446b      	add	r3, sp
  2b468a:	681a      	ldr	r2, [r3, #0]
  2b468c:	682b      	ldr	r3, [r5, #0]
  2b468e:	429a      	cmp	r2, r3
  2b4690:	d105      	bne.n	2b469e <_ZN15WorldDescriptorC1EPKc+0x62>
  2b4692:	2387      	movs	r3, #135
  2b4694:	00db      	lsls	r3, r3, #3
  2b4696:	449d      	add	sp, r3
  2b4698:	bc04      	pop	{r2}
  2b469a:	4690      	mov	r8, r2
  2b469c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b469e:	f7ca e8d8 	blx	27e850 <_stack+0x1fe850>
  2b46a2:	46c0      	nop			(mov r8, r8)
  2b46a4:	fffffbc8 	.word	0xfffffbc8
  2b46a8:	00002ec8 	.word	0x00002ec8
  2b46ac:	00000434 	.word	0x00000434
  2b46b0:	003bf534 	.word	0x003bf534
  2b46b4:	00002348 	.word	0x00002348
