/* _ZN11Application11HandleEventEN3glf5EventEPKv
 * Application::HandleEvent(glf::Event, void const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62281
 * Address: 0x00286b81  Size: 0x1dc
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62281
 * Status: analysis listing
 */

00286b80 <_ZN11Application11HandleEventEN3glf5EventEPKv>:
  286b80:	b570      	push	{r4, r5, r6, lr}
  286b82:	4b69      	ldr	r3, [pc, #420]	(286d28 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1a8>)
  286b84:	4c69      	ldr	r4, [pc, #420]	(286d2c <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1ac>)
  286b86:	4019      	ands	r1, r3
  286b88:	447c      	add	r4, pc
  286b8a:	2904      	cmp	r1, #4
  286b8c:	d01f      	beq.n	286bce <_ZN11Application11HandleEventEN3glf5EventEPKv+0x4e>
  286b8e:	2904      	cmp	r1, #4
  286b90:	d914      	bls.n	286bbc <_ZN11Application11HandleEventEN3glf5EventEPKv+0x3c>
  286b92:	2908      	cmp	r1, #8
  286b94:	d016      	beq.n	286bc4 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x44>
  286b96:	2909      	cmp	r1, #9
  286b98:	d112      	bne.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286b9a:	4b65      	ldr	r3, [pc, #404]	(286d30 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b0>)
  286b9c:	58e3      	ldr	r3, [r4, r3]
  286b9e:	781b      	ldrb	r3, [r3, #0]
  286ba0:	2b00      	cmp	r3, #0
  286ba2:	d000      	beq.n	286ba6 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x26>
  286ba4:	e062      	b.n	286c6c <_ZN11Application11HandleEventEN3glf5EventEPKv+0xec>
  286ba6:	4a63      	ldr	r2, [pc, #396]	(286d34 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b4>)
  286ba8:	58a1      	ldr	r1, [r4, r2]
  286baa:	2201      	movs	r2, #1
  286bac:	700a      	strb	r2, [r1, #0]
  286bae:	4962      	ldr	r1, [pc, #392]	(286d38 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b8>)
  286bb0:	5861      	ldr	r1, [r4, r1]
  286bb2:	600b      	str	r3, [r1, #0]
  286bb4:	4b61      	ldr	r3, [pc, #388]	(286d3c <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1bc>)
  286bb6:	58e3      	ldr	r3, [r4, r3]
  286bb8:	701a      	strb	r2, [r3, #0]
  286bba:	e001      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286bbc:	2903      	cmp	r1, #3
  286bbe:	d018      	beq.n	286bf2 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x72>
  286bc0:	2000      	movs	r0, #0
  286bc2:	bd70      	pop	{r4, r5, r6, pc}
  286bc4:	4b5c      	ldr	r3, [pc, #368]	(286d38 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b8>)
  286bc6:	2200      	movs	r2, #0
  286bc8:	58e3      	ldr	r3, [r4, r3]
  286bca:	601a      	str	r2, [r3, #0]
  286bcc:	e7f8      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286bce:	f082 f8db 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  286bd2:	f080 f8c1 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  286bd6:	4b56      	ldr	r3, [pc, #344]	(286d30 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b0>)
  286bd8:	58e3      	ldr	r3, [r4, r3]
  286bda:	781b      	ldrb	r3, [r3, #0]
  286bdc:	2b00      	cmp	r3, #0
  286bde:	d129      	bne.n	286c34 <_ZN11Application11HandleEventEN3glf5EventEPKv+0xb4>
  286be0:	4b57      	ldr	r3, [pc, #348]	(286d40 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c0>)
  286be2:	58e3      	ldr	r3, [r4, r3]
  286be4:	781b      	ldrb	r3, [r3, #0]
  286be6:	2b00      	cmp	r3, #0
  286be8:	d0ea      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286bea:	2001      	movs	r0, #1
  286bec:	f009 f99e 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  286bf0:	e7e6      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286bf2:	f082 f8c9 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  286bf6:	f080 f8af 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  286bfa:	4b4d      	ldr	r3, [pc, #308]	(286d30 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b0>)
  286bfc:	58e3      	ldr	r3, [r4, r3]
  286bfe:	781b      	ldrb	r3, [r3, #0]
  286c00:	2b00      	cmp	r3, #0
  286c02:	d108      	bne.n	286c16 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x96>
  286c04:	4b4e      	ldr	r3, [pc, #312]	(286d40 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c0>)
  286c06:	58e3      	ldr	r3, [r4, r3]
  286c08:	781b      	ldrb	r3, [r3, #0]
  286c0a:	2b00      	cmp	r3, #0
  286c0c:	d0d8      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c0e:	2003      	movs	r0, #3
  286c10:	f009 f98c 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  286c14:	e7d4      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c16:	4b4a      	ldr	r3, [pc, #296]	(286d40 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c0>)
  286c18:	58e3      	ldr	r3, [r4, r3]
  286c1a:	781b      	ldrb	r3, [r3, #0]
  286c1c:	2b00      	cmp	r3, #0
  286c1e:	d0cf      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c20:	2003      	movs	r0, #3
  286c22:	f009 f983 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  286c26:	f0cf f959 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  286c2a:	f0cd feab 	bl	354984 <_ZNK11MenuManager12isInGameMenuEv>
  286c2e:	2800      	cmp	r0, #0
  286c30:	d0c6      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c32:	e00d      	b.n	286c50 <_ZN11Application11HandleEventEN3glf5EventEPKv+0xd0>
  286c34:	4b42      	ldr	r3, [pc, #264]	(286d40 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c0>)
  286c36:	58e3      	ldr	r3, [r4, r3]
  286c38:	781b      	ldrb	r3, [r3, #0]
  286c3a:	2b00      	cmp	r3, #0
  286c3c:	d0c0      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c3e:	2001      	movs	r0, #1
  286c40:	f009 f974 	bl	28ff2c <_ZN9GS3DStuff21SetCurrentOrientationEN6glitch5video13E_ORIENTATIONE>
  286c44:	f0cf f94a 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  286c48:	f0cd fe9c 	bl	354984 <_ZNK11MenuManager12isInGameMenuEv>
  286c4c:	2800      	cmp	r0, #0
  286c4e:	d0b7      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c50:	4b3c      	ldr	r3, [pc, #240]	(286d44 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c4>)
  286c52:	58e3      	ldr	r3, [r4, r3]
  286c54:	781b      	ldrb	r3, [r3, #0]
  286c56:	2b00      	cmp	r3, #0
  286c58:	d0b2      	beq.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c5a:	4b3b      	ldr	r3, [pc, #236]	(286d48 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c8>)
  286c5c:	58e3      	ldr	r3, [r4, r3]
  286c5e:	6818      	ldr	r0, [r3, #0]
  286c60:	3803      	subs	r0, #3
  286c62:	4243      	negs	r3, r0
  286c64:	4158      	adcs	r0, r3
  286c66:	f7fb fbc9 	bl	2823fc <_Z13showStatusBarb>
  286c6a:	e7a9      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286c6c:	4b37      	ldr	r3, [pc, #220]	(286d4c <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1cc>)
  286c6e:	58e3      	ldr	r3, [r4, r3]
  286c70:	681d      	ldr	r5, [r3, #0]
  286c72:	1c28      	adds	r0, r5, #0
  286c74:	f02e fdb0 	bl	2b57d8 <_ZN11CHudManager16isMinimapVisibleEv>
  286c78:	2800      	cmp	r0, #0
  286c7a:	d125      	bne.n	286cc8 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x148>
  286c7c:	4b34      	ldr	r3, [pc, #208]	(286d50 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1d0>)
  286c7e:	58e3      	ldr	r3, [r4, r3]
  286c80:	6818      	ldr	r0, [r3, #0]
  286c82:	2800      	cmp	r0, #0
  286c84:	d026      	beq.n	286cd4 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x154>
  286c86:	6803      	ldr	r3, [r0, #0]
  286c88:	695b      	ldr	r3, [r3, #20]
  286c8a:	4798      	blx	r3
  286c8c:	2800      	cmp	r0, #0
  286c8e:	d021      	beq.n	286cd4 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x154>
  286c90:	f7fe f984 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286c94:	f0e8 fd72 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  286c98:	2000      	movs	r0, #0
  286c9a:	f013 fc59 	bl	29a550 <_ZN12GSInGameMenu12switchFadeinEb>
  286c9e:	f7fe f99b 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286ca2:	f7ff ff55 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  286ca6:	4b2b      	ldr	r3, [pc, #172]	(286d54 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1d4>)
  286ca8:	58e3      	ldr	r3, [r4, r3]
  286caa:	781b      	ldrb	r3, [r3, #0]
  286cac:	2b00      	cmp	r3, #0
  286cae:	d032      	beq.n	286d16 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x196>
  286cb0:	4b20      	ldr	r3, [pc, #128]	(286d34 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b4>)
  286cb2:	2100      	movs	r1, #0
  286cb4:	58e2      	ldr	r2, [r4, r3]
  286cb6:	2301      	movs	r3, #1
  286cb8:	7013      	strb	r3, [r2, #0]
  286cba:	4a1f      	ldr	r2, [pc, #124]	(286d38 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b8>)
  286cbc:	58a2      	ldr	r2, [r4, r2]
  286cbe:	6011      	str	r1, [r2, #0]
  286cc0:	4a1e      	ldr	r2, [pc, #120]	(286d3c <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1bc>)
  286cc2:	58a2      	ldr	r2, [r4, r2]
  286cc4:	7013      	strb	r3, [r2, #0]
  286cc6:	e77b      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286cc8:	1c28      	adds	r0, r5, #0
  286cca:	f02e fd43 	bl	2b5754 <_ZNK11CHudManager8isLockedEv>
  286cce:	2800      	cmp	r0, #0
  286cd0:	d0de      	beq.n	286c90 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x110>
  286cd2:	e7d3      	b.n	286c7c <_ZN11Application11HandleEventEN3glf5EventEPKv+0xfc>
  286cd4:	4b20      	ldr	r3, [pc, #128]	(286d58 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1d8>)
  286cd6:	58e3      	ldr	r3, [r4, r3]
  286cd8:	781b      	ldrb	r3, [r3, #0]
  286cda:	2b00      	cmp	r3, #0
  286cdc:	d1e3      	bne.n	286ca6 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x126>
  286cde:	f0cf f8fd 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  286ce2:	f0cd fe4f 	bl	354984 <_ZNK11MenuManager12isInGameMenuEv>
  286ce6:	2800      	cmp	r0, #0
  286ce8:	d0dd      	beq.n	286ca6 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x126>
  286cea:	4b16      	ldr	r3, [pc, #88]	(286d44 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1c4>)
  286cec:	58e3      	ldr	r3, [r4, r3]
  286cee:	781b      	ldrb	r3, [r3, #0]
  286cf0:	2b00      	cmp	r3, #0
  286cf2:	d1d8      	bne.n	286ca6 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x126>
  286cf4:	f7fe f952 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286cf8:	f0e8 fd40 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  286cfc:	2001      	movs	r0, #1
  286cfe:	f013 fc27 	bl	29a550 <_ZN12GSInGameMenu12switchFadeinEb>
  286d02:	f0cf f8eb 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  286d06:	2100      	movs	r1, #0
  286d08:	f0ce fbfa 	bl	355500 <_ZN11MenuManager6popAllEb>
  286d0c:	f7fe f964 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286d10:	f7ff ff1e 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  286d14:	e7c7      	b.n	286ca6 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x126>
  286d16:	4b07      	ldr	r3, [pc, #28]	(286d34 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b4>)
  286d18:	58e2      	ldr	r2, [r4, r3]
  286d1a:	2301      	movs	r3, #1
  286d1c:	7013      	strb	r3, [r2, #0]
  286d1e:	4a06      	ldr	r2, [pc, #24]	(286d38 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x1b8>)
  286d20:	58a2      	ldr	r2, [r4, r2]
  286d22:	6013      	str	r3, [r2, #0]
  286d24:	e74c      	b.n	286bc0 <_ZN11Application11HandleEventEN3glf5EventEPKv+0x40>
  286d26:	46c0      	nop			(mov r8, r8)
  286d28:	00ffffff 	.word	0x00ffffff
  286d2c:	003ecffc 	.word	0x003ecffc
  286d30:	00002ca0 	.word	0x00002ca0
  286d34:	00000dbc 	.word	0x00000dbc
  286d38:	00000ef4 	.word	0x00000ef4
  286d3c:	000015e0 	.word	0x000015e0
  286d40:	000027e0 	.word	0x000027e0
  286d44:	0000129c 	.word	0x0000129c
  286d48:	00000984 	.word	0x00000984
  286d4c:	000034a4 	.word	0x000034a4
  286d50:	00002844 	.word	0x00002844
  286d54:	00002eb4 	.word	0x00002eb4
  286d58:	00003344 	.word	0x00003344
