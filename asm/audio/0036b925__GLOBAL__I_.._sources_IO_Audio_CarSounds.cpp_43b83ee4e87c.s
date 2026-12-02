/* _GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp
 * global constructors keyed to .._sources_IO_Audio_CarSounds.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 16641
 * Address: 0x0036b925  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:CarSounds.cpp
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: (16564, 'CarSounds.cpp')
 * Alias local source evidence: [(16564, 'CarSounds.cpp')]
 * Alias symbol indices: 16641
 * Status: analysis listing
 */

0036b924 <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp>:
  36b924:	b570      	push	{r4, r5, r6, lr}
  36b926:	4c0b      	ldr	r4, [pc, #44]	(36b954 <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp+0x30>)
  36b928:	4b0b      	ldr	r3, [pc, #44]	(36b958 <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp+0x34>)
  36b92a:	22fc      	movs	r2, #252
  36b92c:	447c      	add	r4, pc
  36b92e:	18e3      	adds	r3, r4, r3
  36b930:	0592      	lsls	r2, r2, #22
  36b932:	601a      	str	r2, [r3, #0]
  36b934:	605a      	str	r2, [r3, #4]
  36b936:	609a      	str	r2, [r3, #8]
  36b938:	4b08      	ldr	r3, [pc, #32]	(36b95c <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp+0x38>)
  36b93a:	58e5      	ldr	r5, [r4, r3]
  36b93c:	1c28      	adds	r0, r5, #0
  36b93e:	f7fe fc81 	bl	36a244 <_ZN17CarSoundCallbacksC1Ev>
  36b942:	4b07      	ldr	r3, [pc, #28]	(36b960 <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp+0x3c>)
  36b944:	1c28      	adds	r0, r5, #0
  36b946:	58e1      	ldr	r1, [r4, r3]
  36b948:	4b06      	ldr	r3, [pc, #24]	(36b964 <_GLOBAL__I_.._sources_IO_Audio_CarSounds.cpp+0x40>)
  36b94a:	58e2      	ldr	r2, [r4, r3]
  36b94c:	f712 ef7a 	blx	27e844 <_stack+0x1fe844>
  36b950:	bd70      	pop	{r4, r5, r6, pc}
  36b952:	46c0      	nop			(mov r8, r8)
  36b954:	00308258 	.word	0x00308258
  36b958:	004358b8 	.word	0x004358b8
  36b95c:	00002e68 	.word	0x00002e68
  36b960:	00001ba0 	.word	0x00001ba0
  36b964:	00001220 	.word	0x00001220
