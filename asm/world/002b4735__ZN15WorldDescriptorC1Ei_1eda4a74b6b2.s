/* _ZN15WorldDescriptorC1Ei
 * WorldDescriptor::WorldDescriptor(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54685
 * Address: 0x002b4735  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:WorldDescriptor
 * Source file candidate: WorldDescriptor.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54685
 * Status: analysis listing
 */

002b4734 <_ZN15WorldDescriptorC1Ei>:
  2b4734:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b4736:	4647      	mov	r7, r8
  2b4738:	b480      	push	{r7}
  2b473a:	4c17      	ldr	r4, [pc, #92]	(2b4798 <_ZN15WorldDescriptorC1Ei+0x64>)
  2b473c:	4b17      	ldr	r3, [pc, #92]	(2b479c <_ZN15WorldDescriptorC1Ei+0x68>)
  2b473e:	4a18      	ldr	r2, [pc, #96]	(2b47a0 <_ZN15WorldDescriptorC1Ei+0x6c>)
  2b4740:	44a5      	add	sp, r4
  2b4742:	4c18      	ldr	r4, [pc, #96]	(2b47a4 <_ZN15WorldDescriptorC1Ei+0x70>)
  2b4744:	446a      	add	r2, sp
  2b4746:	af05      	add	r7, sp, #20
  2b4748:	447c      	add	r4, pc
  2b474a:	58e5      	ldr	r5, [r4, r3]
  2b474c:	4680      	mov	r8, r0
  2b474e:	ae01      	add	r6, sp, #4
  2b4750:	682b      	ldr	r3, [r5, #0]
  2b4752:	1c38      	adds	r0, r7, #0
  2b4754:	6013      	str	r3, [r2, #0]
  2b4756:	f0b5 fb8d 	bl	369e74 <_ZN9ResStreamC1Ei>
  2b475a:	2201      	movs	r2, #1
  2b475c:	1c39      	adds	r1, r7, #0
  2b475e:	1c30      	adds	r0, r6, #0
  2b4760:	f0b5 f8f4 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2b4764:	4640      	mov	r0, r8
  2b4766:	1c31      	adds	r1, r6, #0
  2b4768:	f7ff ff4c 	bl	2b4604 <_ZN7Structs15WorldDescriptor4ReadER10DataStream>
  2b476c:	4b0e      	ldr	r3, [pc, #56]	(2b47a8 <_ZN15WorldDescriptorC1Ei+0x74>)
  2b476e:	1c38      	adds	r0, r7, #0
  2b4770:	58e3      	ldr	r3, [r4, r3]
  2b4772:	3308      	adds	r3, #8
  2b4774:	9301      	str	r3, [sp, #4]
  2b4776:	f0b5 fc23 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2b477a:	4b09      	ldr	r3, [pc, #36]	(2b47a0 <_ZN15WorldDescriptorC1Ei+0x6c>)
  2b477c:	4640      	mov	r0, r8
  2b477e:	446b      	add	r3, sp
  2b4780:	681a      	ldr	r2, [r3, #0]
  2b4782:	682b      	ldr	r3, [r5, #0]
  2b4784:	429a      	cmp	r2, r3
  2b4786:	d105      	bne.n	2b4794 <_ZN15WorldDescriptorC1Ei+0x60>
  2b4788:	2387      	movs	r3, #135
  2b478a:	00db      	lsls	r3, r3, #3
  2b478c:	449d      	add	sp, r3
  2b478e:	bc04      	pop	{r2}
  2b4790:	4690      	mov	r8, r2
  2b4792:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b4794:	f7ca e85c 	blx	27e850 <_stack+0x1fe850>
  2b4798:	fffffbc8 	.word	0xfffffbc8
  2b479c:	00002ec8 	.word	0x00002ec8
  2b47a0:	00000434 	.word	0x00000434
  2b47a4:	003bf43c 	.word	0x003bf43c
  2b47a8:	00002348 	.word	0x00002348
