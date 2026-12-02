/* _ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE
 * CCustomIrrFactor::createFileSystem(glf::Fs&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68141
 * Address: 0x002d6825  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomIrrFactor
 * Source file candidate: CCustomIrrFactory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68141
 * Status: analysis listing
 */

002d6824 <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE>:
  2d6824:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2d6826:	4d0c      	ldr	r5, [pc, #48]	(2d6858 <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE+0x34>)
  2d6828:	490c      	ldr	r1, [pc, #48]	(2d685c <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE+0x38>)
  2d682a:	1c06      	adds	r6, r0, #0
  2d682c:	447d      	add	r5, pc
  2d682e:	1c17      	adds	r7, r2, #0
  2d6830:	1869      	adds	r1, r5, r1
  2d6832:	2217      	movs	r2, #23
  2d6834:	2301      	movs	r3, #1
  2d6836:	2030      	movs	r0, #48
  2d6838:	f7aa fe72 	bl	281520 <_Z11CustomAllocjPKcii>
  2d683c:	1c39      	adds	r1, r7, #0
  2d683e:	1c04      	adds	r4, r0, #0
  2d6840:	f128 fe46 	bl	3ff4d0 <_ZN6glitch2io14CGlfFileSystemC2ERN3glf2FsE>
  2d6844:	4b06      	ldr	r3, [pc, #24]	(2d6860 <_ZN16CCustomIrrFactor16createFileSystemERN3glf2FsE+0x3c>)
  2d6846:	1c30      	adds	r0, r6, #0
  2d6848:	58eb      	ldr	r3, [r5, r3]
  2d684a:	3308      	adds	r3, #8
  2d684c:	6023      	str	r3, [r4, #0]
  2d684e:	6034      	str	r4, [r6, #0]
  2d6850:	6863      	ldr	r3, [r4, #4]
  2d6852:	3301      	adds	r3, #1
  2d6854:	6063      	str	r3, [r4, #4]
  2d6856:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2d6858:	0039d358 	.word	0x0039d358
  2d685c:	fff47524 	.word	0xfff47524
  2d6860:	0000269c 	.word	0x0000269c
