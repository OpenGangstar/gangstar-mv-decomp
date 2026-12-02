/* _GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp
 * global constructors keyed to .._sources_Game_World_PhysicAttributes.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 2482
 * Address: 0x002a5a55  Size: 0x9c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:PhysicAttributes.cpp
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: (2366, 'PhysicAttributes.cpp')
 * Alias local source evidence: [(2366, 'PhysicAttributes.cpp')]
 * Alias symbol indices: 2482
 * Status: analysis listing
 */

002a5a54 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp>:
  2a5a54:	b570      	push	{r4, r5, r6, lr}
  2a5a56:	4d1c      	ldr	r5, [pc, #112]	(2a5ac8 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x74>)
  2a5a58:	4b1c      	ldr	r3, [pc, #112]	(2a5acc <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x78>)
  2a5a5a:	22fc      	movs	r2, #252
  2a5a5c:	447d      	add	r5, pc
  2a5a5e:	18eb      	adds	r3, r5, r3
  2a5a60:	0592      	lsls	r2, r2, #22
  2a5a62:	601a      	str	r2, [r3, #0]
  2a5a64:	605a      	str	r2, [r3, #4]
  2a5a66:	609a      	str	r2, [r3, #8]
  2a5a68:	4a19      	ldr	r2, [pc, #100]	(2a5ad0 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x7c>)
  2a5a6a:	2109      	movs	r1, #9
  2a5a6c:	6119      	str	r1, [r3, #16]
  2a5a6e:	18aa      	adds	r2, r5, r2
  2a5a70:	60da      	str	r2, [r3, #12]
  2a5a72:	3224      	adds	r2, #36
  2a5a74:	615a      	str	r2, [r3, #20]
  2a5a76:	2221      	movs	r2, #33
  2a5a78:	619a      	str	r2, [r3, #24]
  2a5a7a:	4a16      	ldr	r2, [pc, #88]	(2a5ad4 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x80>)
  2a5a7c:	18aa      	adds	r2, r5, r2
  2a5a7e:	3228      	adds	r2, #40
  2a5a80:	61da      	str	r2, [r3, #28]
  2a5a82:	2212      	movs	r2, #18
  2a5a84:	621a      	str	r2, [r3, #32]
  2a5a86:	4b14      	ldr	r3, [pc, #80]	(2a5ad8 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x84>)
  2a5a88:	58ec      	ldr	r4, [r5, r3]
  2a5a8a:	4b14      	ldr	r3, [pc, #80]	(2a5adc <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x88>)
  2a5a8c:	18e6      	adds	r6, r4, r3
  2a5a8e:	1c20      	adds	r0, r4, #0
  2a5a90:	f7fd fd2c 	bl	2a34ec <_ZN16DestructibleInfoC1Ev>
  2a5a94:	2399      	movs	r3, #153
  2a5a96:	011b      	lsls	r3, r3, #4
  2a5a98:	18e4      	adds	r4, r4, r3
  2a5a9a:	42b4      	cmp	r4, r6
  2a5a9c:	d1f7      	bne.n	2a5a8e <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x3a>
  2a5a9e:	4b10      	ldr	r3, [pc, #64]	(2a5ae0 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x8c>)
  2a5aa0:	4910      	ldr	r1, [pc, #64]	(2a5ae4 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x90>)
  2a5aa2:	2000      	movs	r0, #0
  2a5aa4:	58ec      	ldr	r4, [r5, r3]
  2a5aa6:	1869      	adds	r1, r5, r1
  2a5aa8:	1c22      	adds	r2, r4, #0
  2a5aaa:	f7d8 eecc 	blx	27e844 <_stack+0x1fe844>
  2a5aae:	4b0e      	ldr	r3, [pc, #56]	(2a5ae8 <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x94>)
  2a5ab0:	1c22      	adds	r2, r4, #0
  2a5ab2:	58e8      	ldr	r0, [r5, r3]
  2a5ab4:	2300      	movs	r3, #0
  2a5ab6:	6003      	str	r3, [r0, #0]
  2a5ab8:	6043      	str	r3, [r0, #4]
  2a5aba:	6083      	str	r3, [r0, #8]
  2a5abc:	4b0b      	ldr	r3, [pc, #44]	(2a5aec <_GLOBAL__I_.._sources_Game_World_PhysicAttributes.cpp+0x98>)
  2a5abe:	58e9      	ldr	r1, [r5, r3]
  2a5ac0:	f7d8 eec0 	blx	27e844 <_stack+0x1fe844>
  2a5ac4:	bd70      	pop	{r4, r5, r6, pc}
  2a5ac6:	46c0      	nop			(mov r8, r8)
  2a5ac8:	003ce128 	.word	0x003ce128
  2a5acc:	00379de0 	.word	0x00379de0
  2a5ad0:	fff458cc 	.word	0xfff458cc
  2a5ad4:	fff4594c 	.word	0xfff4594c
  2a5ad8:	00000800 	.word	0x00000800
  2a5adc:	00002fd0 	.word	0x00002fd0
  2a5ae0:	00001220 	.word	0x00001220
  2a5ae4:	ffc31081 	.word	0xffc31081
  2a5ae8:	00001f28 	.word	0x00001f28
  2a5aec:	00000c98 	.word	0x00000c98
