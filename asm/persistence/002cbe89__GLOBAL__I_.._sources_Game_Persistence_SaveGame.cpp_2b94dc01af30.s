/* _GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp
 * global constructors keyed to .._sources_Game_Persistence_SaveGame.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 4844
 * Address: 0x002cbe89  Size: 0xdc
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:SaveGame.cpp
 * Source file candidate: SaveGame.cpp
 * Section: .text
 * Local source marker: (4784, 'SaveGame.cpp')
 * Alias local source evidence: [(4784, 'SaveGame.cpp')]
 * Alias symbol indices: 4844
 * Status: analysis listing
 */

002cbe88 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp>:
  2cbe88:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2cbe8a:	4d2a      	ldr	r5, [pc, #168]	(2cbf34 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xac>)
  2cbe8c:	4b2a      	ldr	r3, [pc, #168]	(2cbf38 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xb0>)
  2cbe8e:	22fc      	movs	r2, #252
  2cbe90:	447d      	add	r5, pc
  2cbe92:	18eb      	adds	r3, r5, r3
  2cbe94:	0592      	lsls	r2, r2, #22
  2cbe96:	605a      	str	r2, [r3, #4]
  2cbe98:	609a      	str	r2, [r3, #8]
  2cbe9a:	60da      	str	r2, [r3, #12]
  2cbe9c:	4a27      	ldr	r2, [pc, #156]	(2cbf3c <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xb4>)
  2cbe9e:	2109      	movs	r1, #9
  2cbea0:	6159      	str	r1, [r3, #20]
  2cbea2:	18aa      	adds	r2, r5, r2
  2cbea4:	611a      	str	r2, [r3, #16]
  2cbea6:	3224      	adds	r2, #36
  2cbea8:	619a      	str	r2, [r3, #24]
  2cbeaa:	2221      	movs	r2, #33
  2cbeac:	61da      	str	r2, [r3, #28]
  2cbeae:	4a24      	ldr	r2, [pc, #144]	(2cbf40 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xb8>)
  2cbeb0:	2400      	movs	r4, #0
  2cbeb2:	18aa      	adds	r2, r5, r2
  2cbeb4:	3228      	adds	r2, #40
  2cbeb6:	621a      	str	r2, [r3, #32]
  2cbeb8:	2212      	movs	r2, #18
  2cbeba:	625a      	str	r2, [r3, #36]
  2cbebc:	4b21      	ldr	r3, [pc, #132]	(2cbf44 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xbc>)
  2cbebe:	58e8      	ldr	r0, [r5, r3]
  2cbec0:	4b21      	ldr	r3, [pc, #132]	(2cbf48 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xc0>)
  2cbec2:	6004      	str	r4, [r0, #0]
  2cbec4:	58ef      	ldr	r7, [r5, r3]
  2cbec6:	4b21      	ldr	r3, [pc, #132]	(2cbf4c <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xc4>)
  2cbec8:	6044      	str	r4, [r0, #4]
  2cbeca:	1c39      	adds	r1, r7, #0
  2cbecc:	58ee      	ldr	r6, [r5, r3]
  2cbece:	6084      	str	r4, [r0, #8]
  2cbed0:	60c4      	str	r4, [r0, #12]
  2cbed2:	1c32      	adds	r2, r6, #0
  2cbed4:	6104      	str	r4, [r0, #16]
  2cbed6:	f7b2 ecb6 	blx	27e844 <_stack+0x1fe844>
  2cbeda:	4b1d      	ldr	r3, [pc, #116]	(2cbf50 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xc8>)
  2cbedc:	1c32      	adds	r2, r6, #0
  2cbede:	1c39      	adds	r1, r7, #0
  2cbee0:	58e8      	ldr	r0, [r5, r3]
  2cbee2:	6004      	str	r4, [r0, #0]
  2cbee4:	6044      	str	r4, [r0, #4]
  2cbee6:	6084      	str	r4, [r0, #8]
  2cbee8:	60c4      	str	r4, [r0, #12]
  2cbeea:	6104      	str	r4, [r0, #16]
  2cbeec:	f7b2 ecaa 	blx	27e844 <_stack+0x1fe844>
  2cbef0:	4b18      	ldr	r3, [pc, #96]	(2cbf54 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xcc>)
  2cbef2:	1c32      	adds	r2, r6, #0
  2cbef4:	58e8      	ldr	r0, [r5, r3]
  2cbef6:	4b18      	ldr	r3, [pc, #96]	(2cbf58 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xd0>)
  2cbef8:	6004      	str	r4, [r0, #0]
  2cbefa:	58ef      	ldr	r7, [r5, r3]
  2cbefc:	6044      	str	r4, [r0, #4]
  2cbefe:	6084      	str	r4, [r0, #8]
  2cbf00:	1c39      	adds	r1, r7, #0
  2cbf02:	f7b2 eca0 	blx	27e844 <_stack+0x1fe844>
  2cbf06:	4b15      	ldr	r3, [pc, #84]	(2cbf5c <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xd4>)
  2cbf08:	1c32      	adds	r2, r6, #0
  2cbf0a:	1c39      	adds	r1, r7, #0
  2cbf0c:	58e8      	ldr	r0, [r5, r3]
  2cbf0e:	6004      	str	r4, [r0, #0]
  2cbf10:	6044      	str	r4, [r0, #4]
  2cbf12:	6084      	str	r4, [r0, #8]
  2cbf14:	f7b2 ec96 	blx	27e844 <_stack+0x1fe844>
  2cbf18:	4b11      	ldr	r3, [pc, #68]	(2cbf60 <_GLOBAL__I_.._sources_Game_Persistence_SaveGame.cpp+0xd8>)
  2cbf1a:	2200      	movs	r2, #0
  2cbf1c:	58eb      	ldr	r3, [r5, r3]
  2cbf1e:	601a      	str	r2, [r3, #0]
  2cbf20:	605a      	str	r2, [r3, #4]
  2cbf22:	609a      	str	r2, [r3, #8]
  2cbf24:	60da      	str	r2, [r3, #12]
  2cbf26:	611a      	str	r2, [r3, #16]
  2cbf28:	615a      	str	r2, [r3, #20]
  2cbf2a:	22fe      	movs	r2, #254
  2cbf2c:	0592      	lsls	r2, r2, #22
  2cbf2e:	619a      	str	r2, [r3, #24]
  2cbf30:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2cbf32:	46c0      	nop			(mov r8, r8)
  2cbf34:	003a7cf4 	.word	0x003a7cf4
  2cbf38:	00431850 	.word	0x00431850
  2cbf3c:	fff46ff0 	.word	0xfff46ff0
  2cbf40:	fff47070 	.word	0xfff47070
  2cbf44:	0000315c 	.word	0x0000315c
  2cbf48:	00000d6c 	.word	0x00000d6c
  2cbf4c:	00001220 	.word	0x00001220
  2cbf50:	00002b18 	.word	0x00002b18
  2cbf54:	00002288 	.word	0x00002288
  2cbf58:	00000b48 	.word	0x00000b48
  2cbf5c:	00001800 	.word	0x00001800
  2cbf60:	00001ec4 	.word	0x00001ec4
