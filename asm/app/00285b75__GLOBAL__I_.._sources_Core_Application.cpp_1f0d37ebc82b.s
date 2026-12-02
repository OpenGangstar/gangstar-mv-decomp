/* _GLOBAL__I_.._sources_Core_Application.cpp
 * global constructors keyed to .._sources_Core_Application.cpp
 * Annotated retail objdump listing for analysis.
 * Symbol index: 628
 * Address: 0x00285b75  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: in-span mapping/local-alias source markers:Application.cpp
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: (256, 'Application.cpp')
 * Alias local source evidence: [(256, 'Application.cpp')]
 * Alias symbol indices: 628
 * Status: analysis listing
 */

00285b74 <_GLOBAL__I_.._sources_Core_Application.cpp>:
  285b74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  285b76:	4c35      	ldr	r4, [pc, #212]	(285c4c <_GLOBAL__I_.._sources_Core_Application.cpp+0xd8>)
  285b78:	4b35      	ldr	r3, [pc, #212]	(285c50 <_GLOBAL__I_.._sources_Core_Application.cpp+0xdc>)
  285b7a:	22fc      	movs	r2, #252
  285b7c:	447c      	add	r4, pc
  285b7e:	18e3      	adds	r3, r4, r3
  285b80:	0592      	lsls	r2, r2, #22
  285b82:	611a      	str	r2, [r3, #16]
  285b84:	615a      	str	r2, [r3, #20]
  285b86:	619a      	str	r2, [r3, #24]
  285b88:	4a32      	ldr	r2, [pc, #200]	(285c54 <_GLOBAL__I_.._sources_Core_Application.cpp+0xe0>)
  285b8a:	2500      	movs	r5, #0
  285b8c:	18a2      	adds	r2, r4, r2
  285b8e:	1c11      	adds	r1, r2, #0
  285b90:	3270      	adds	r2, #112
  285b92:	625a      	str	r2, [r3, #36]
  285b94:	2221      	movs	r2, #33
  285b96:	629a      	str	r2, [r3, #40]
  285b98:	4a2f      	ldr	r2, [pc, #188]	(285c58 <_GLOBAL__I_.._sources_Core_Application.cpp+0xe4>)
  285b9a:	314c      	adds	r1, #76
  285b9c:	61d9      	str	r1, [r3, #28]
  285b9e:	18a2      	adds	r2, r4, r2
  285ba0:	3274      	adds	r2, #116
  285ba2:	62da      	str	r2, [r3, #44]
  285ba4:	2109      	movs	r1, #9
  285ba6:	2212      	movs	r2, #18
  285ba8:	6219      	str	r1, [r3, #32]
  285baa:	631a      	str	r2, [r3, #48]
  285bac:	4b2b      	ldr	r3, [pc, #172]	(285c5c <_GLOBAL__I_.._sources_Core_Application.cpp+0xe8>)
  285bae:	58e0      	ldr	r0, [r4, r3]
  285bb0:	4b2b      	ldr	r3, [pc, #172]	(285c60 <_GLOBAL__I_.._sources_Core_Application.cpp+0xec>)
  285bb2:	6005      	str	r5, [r0, #0]
  285bb4:	58e1      	ldr	r1, [r4, r3]
  285bb6:	4b2b      	ldr	r3, [pc, #172]	(285c64 <_GLOBAL__I_.._sources_Core_Application.cpp+0xf0>)
  285bb8:	6045      	str	r5, [r0, #4]
  285bba:	6085      	str	r5, [r0, #8]
  285bbc:	58e6      	ldr	r6, [r4, r3]
  285bbe:	1c32      	adds	r2, r6, #0
  285bc0:	f7f8 ee40 	blx	27e844 <_stack+0x1fe844>
  285bc4:	4b28      	ldr	r3, [pc, #160]	(285c68 <_GLOBAL__I_.._sources_Core_Application.cpp+0xf4>)
  285bc6:	1c32      	adds	r2, r6, #0
  285bc8:	58e0      	ldr	r0, [r4, r3]
  285bca:	4b28      	ldr	r3, [pc, #160]	(285c6c <_GLOBAL__I_.._sources_Core_Application.cpp+0xf8>)
  285bcc:	6005      	str	r5, [r0, #0]
  285bce:	58e1      	ldr	r1, [r4, r3]
  285bd0:	f7f8 ee38 	blx	27e844 <_stack+0x1fe844>
  285bd4:	4b26      	ldr	r3, [pc, #152]	(285c70 <_GLOBAL__I_.._sources_Core_Application.cpp+0xfc>)
  285bd6:	1c32      	adds	r2, r6, #0
  285bd8:	58e0      	ldr	r0, [r4, r3]
  285bda:	4b26      	ldr	r3, [pc, #152]	(285c74 <_GLOBAL__I_.._sources_Core_Application.cpp+0x100>)
  285bdc:	6005      	str	r5, [r0, #0]
  285bde:	58e1      	ldr	r1, [r4, r3]
  285be0:	f7f8 ee30 	blx	27e844 <_stack+0x1fe844>
  285be4:	4b24      	ldr	r3, [pc, #144]	(285c78 <_GLOBAL__I_.._sources_Core_Application.cpp+0x104>)
  285be6:	1c32      	adds	r2, r6, #0
  285be8:	58e0      	ldr	r0, [r4, r3]
  285bea:	4b24      	ldr	r3, [pc, #144]	(285c7c <_GLOBAL__I_.._sources_Core_Application.cpp+0x108>)
  285bec:	6005      	str	r5, [r0, #0]
  285bee:	58e1      	ldr	r1, [r4, r3]
  285bf0:	f7f8 ee28 	blx	27e844 <_stack+0x1fe844>
  285bf4:	4b22      	ldr	r3, [pc, #136]	(285c80 <_GLOBAL__I_.._sources_Core_Application.cpp+0x10c>)
  285bf6:	1c32      	adds	r2, r6, #0
  285bf8:	58e3      	ldr	r3, [r4, r3]
  285bfa:	601d      	str	r5, [r3, #0]
  285bfc:	605d      	str	r5, [r3, #4]
  285bfe:	609d      	str	r5, [r3, #8]
  285c00:	60dd      	str	r5, [r3, #12]
  285c02:	4b20      	ldr	r3, [pc, #128]	(285c84 <_GLOBAL__I_.._sources_Core_Application.cpp+0x110>)
  285c04:	58e3      	ldr	r3, [r4, r3]
  285c06:	601d      	str	r5, [r3, #0]
  285c08:	605d      	str	r5, [r3, #4]
  285c0a:	609d      	str	r5, [r3, #8]
  285c0c:	60dd      	str	r5, [r3, #12]
  285c0e:	4b1e      	ldr	r3, [pc, #120]	(285c88 <_GLOBAL__I_.._sources_Core_Application.cpp+0x114>)
  285c10:	58e3      	ldr	r3, [r4, r3]
  285c12:	601d      	str	r5, [r3, #0]
  285c14:	605d      	str	r5, [r3, #4]
  285c16:	609d      	str	r5, [r3, #8]
  285c18:	60dd      	str	r5, [r3, #12]
  285c1a:	4b1c      	ldr	r3, [pc, #112]	(285c8c <_GLOBAL__I_.._sources_Core_Application.cpp+0x118>)
  285c1c:	58e0      	ldr	r0, [r4, r3]
  285c1e:	4b1c      	ldr	r3, [pc, #112]	(285c90 <_GLOBAL__I_.._sources_Core_Application.cpp+0x11c>)
  285c20:	6005      	str	r5, [r0, #0]
  285c22:	58e7      	ldr	r7, [r4, r3]
  285c24:	1c39      	adds	r1, r7, #0
  285c26:	f7f8 ee0e 	blx	27e844 <_stack+0x1fe844>
  285c2a:	4b1a      	ldr	r3, [pc, #104]	(285c94 <_GLOBAL__I_.._sources_Core_Application.cpp+0x120>)
  285c2c:	1c39      	adds	r1, r7, #0
  285c2e:	1c32      	adds	r2, r6, #0
  285c30:	58e0      	ldr	r0, [r4, r3]
  285c32:	6005      	str	r5, [r0, #0]
  285c34:	f7f8 ee06 	blx	27e844 <_stack+0x1fe844>
  285c38:	4b17      	ldr	r3, [pc, #92]	(285c98 <_GLOBAL__I_.._sources_Core_Application.cpp+0x124>)
  285c3a:	1c32      	adds	r2, r6, #0
  285c3c:	58e0      	ldr	r0, [r4, r3]
  285c3e:	4b17      	ldr	r3, [pc, #92]	(285c9c <_GLOBAL__I_.._sources_Core_Application.cpp+0x128>)
  285c40:	6005      	str	r5, [r0, #0]
  285c42:	58e1      	ldr	r1, [r4, r3]
  285c44:	f7f8 edfe 	blx	27e844 <_stack+0x1fe844>
  285c48:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  285c4a:	46c0      	nop			(mov r8, r8)
  285c4c:	003ee008 	.word	0x003ee008
  285c50:	0000d7c8 	.word	0x0000d7c8
  285c54:	fff4387c 	.word	0xfff4387c
  285c58:	fff438fc 	.word	0xfff438fc
  285c5c:	00001f84 	.word	0x00001f84
  285c60:	00002ff4 	.word	0x00002ff4
  285c64:	00001220 	.word	0x00001220
  285c68:	00001da0 	.word	0x00001da0
  285c6c:	00001854 	.word	0x00001854
  285c70:	000006c8 	.word	0x000006c8
  285c74:	00001490 	.word	0x00001490
  285c78:	00000890 	.word	0x00000890
  285c7c:	0000312c 	.word	0x0000312c
  285c80:	00002b08 	.word	0x00002b08
  285c84:	00002b90 	.word	0x00002b90
  285c88:	00003138 	.word	0x00003138
  285c8c:	00001fe8 	.word	0x00001fe8
  285c90:	0000083c 	.word	0x0000083c
  285c94:	00002824 	.word	0x00002824
  285c98:	000012ec 	.word	0x000012ec
  285c9c:	00001678 	.word	0x00001678
