/* _Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc
 * SunMoonSetup(glitch::scene::CSceneManager*, glitch::scene::ISceneNode*, char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70524
 * Address: 0x00291c9d  Size: 0xfc
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:SunMoonSetup
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70524
 * Status: analysis listing
 */

00291c9c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc>:
  291c9c:	b5f0      	push	{r4, r5, r6, r7, lr}
  291c9e:	4657      	mov	r7, sl
  291ca0:	464e      	mov	r6, r9
  291ca2:	4645      	mov	r5, r8
  291ca4:	b4e0      	push	{r5, r6, r7}
  291ca6:	4692      	mov	sl, r2
  291ca8:	680a      	ldr	r2, [r1, #0]
  291caa:	23a0      	movs	r3, #160
  291cac:	b08c      	sub	sp, #48
  291cae:	58d3      	ldr	r3, [r2, r3]
  291cb0:	4681      	mov	r9, r0
  291cb2:	1c08      	adds	r0, r1, #0
  291cb4:	4798      	blx	r3
  291cb6:	6803      	ldr	r3, [r0, #0]
  291cb8:	ad04      	add	r5, sp, #16
  291cba:	4e34      	ldr	r6, [pc, #208]	(291d8c <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc+0xf0>)
  291cbc:	9304      	str	r3, [sp, #16]
  291cbe:	6843      	ldr	r3, [r0, #4]
  291cc0:	af07      	add	r7, sp, #28
  291cc2:	2401      	movs	r4, #1
  291cc4:	606b      	str	r3, [r5, #4]
  291cc6:	6883      	ldr	r3, [r0, #8]
  291cc8:	1c28      	adds	r0, r5, #0
  291cca:	4264      	negs	r4, r4
  291ccc:	60ab      	str	r3, [r5, #8]
  291cce:	f7fe f8d3 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  291cd2:	9804      	ldr	r0, [sp, #16]
  291cd4:	492e      	ldr	r1, [pc, #184]	(291d90 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc+0xf4>)
  291cd6:	f7ed ea5a 	blx	27f18c <_stack+0x1ff18c>
  291cda:	492d      	ldr	r1, [pc, #180]	(291d90 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc+0xf4>)
  291cdc:	9004      	str	r0, [sp, #16]
  291cde:	6868      	ldr	r0, [r5, #4]
  291ce0:	f7ed ea54 	blx	27f18c <_stack+0x1ff18c>
  291ce4:	492a      	ldr	r1, [pc, #168]	(291d90 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc+0xf4>)
  291ce6:	6068      	str	r0, [r5, #4]
  291ce8:	68a8      	ldr	r0, [r5, #8]
  291cea:	f7ed ea50 	blx	27f18c <_stack+0x1ff18c>
  291cee:	60a8      	str	r0, [r5, #8]
  291cf0:	f7f0 fb94 	bl	28241c <_Z14GetVideoDriverv>
  291cf4:	238a      	movs	r3, #138
  291cf6:	05db      	lsls	r3, r3, #23
  291cf8:	4926      	ldr	r1, [pc, #152]	(291d94 <_Z12SunMoonSetupPN6glitch5scene13CSceneManagerEPNS0_10ISceneNodeEPKc+0xf8>)
  291cfa:	607b      	str	r3, [r7, #4]
  291cfc:	9307      	str	r3, [sp, #28]
  291cfe:	ab0b      	add	r3, sp, #44
  291d00:	4680      	mov	r8, r0
  291d02:	447e      	add	r6, pc
  291d04:	701c      	strb	r4, [r3, #0]
  291d06:	705c      	strb	r4, [r3, #1]
  291d08:	709c      	strb	r4, [r3, #2]
  291d0a:	70dc      	strb	r4, [r3, #3]
  291d0c:	20f8      	movs	r0, #248
  291d0e:	ab0a      	add	r3, sp, #40
  291d10:	22a2      	movs	r2, #162
  291d12:	701c      	strb	r4, [r3, #0]
  291d14:	705c      	strb	r4, [r3, #1]
  291d16:	709c      	strb	r4, [r3, #2]
  291d18:	70dc      	strb	r4, [r3, #3]
  291d1a:	1871      	adds	r1, r6, r1
  291d1c:	00d2      	lsls	r2, r2, #3
  291d1e:	2301      	movs	r3, #1
  291d20:	0040      	lsls	r0, r0, #1
  291d22:	f7ef fbfd 	bl	281520 <_Z11CustomAllocjPKcii>
  291d26:	9b0b      	ldr	r3, [sp, #44]
  291d28:	1c06      	adds	r6, r0, #0
  291d2a:	4641      	mov	r1, r8
  291d2c:	9301      	str	r3, [sp, #4]
  291d2e:	9b0a      	ldr	r3, [sp, #40]
  291d30:	2200      	movs	r2, #0
  291d32:	9700      	str	r7, [sp, #0]
  291d34:	9302      	str	r3, [sp, #8]
  291d36:	1c2b      	adds	r3, r5, #0
  291d38:	f153 fd3e 	bl	3e57b8 <_ZN6glitch5scene19CBillboardSceneNodeC1EPNS_5video12IVideoDriverEiRKNS_4core8vector3dIfEERKNS5_11dimension2dIfEENS2_6SColorESE_>
  291d3c:	6872      	ldr	r2, [r6, #4]
  291d3e:	1d35      	adds	r5, r6, #4
  291d40:	23d4      	movs	r3, #212
  291d42:	58d3      	ldr	r3, [r2, r3]
  291d44:	1c28      	adds	r0, r5, #0
  291d46:	1c21      	adds	r1, r4, #0
  291d48:	4798      	blx	r3
  291d4a:	6873      	ldr	r3, [r6, #4]
  291d4c:	ac09      	add	r4, sp, #36
  291d4e:	1c28      	adds	r0, r5, #0
  291d50:	6c9b      	ldr	r3, [r3, #72]
  291d52:	2101      	movs	r1, #1
  291d54:	4798      	blx	r3
  291d56:	4651      	mov	r1, sl
  291d58:	2208      	movs	r2, #8
  291d5a:	1c20      	adds	r0, r4, #0
  291d5c:	f7fe fff6 	bl	290d4c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE>
  291d60:	1c30      	adds	r0, r6, #0
  291d62:	1c21      	adds	r1, r4, #0
  291d64:	f153 f9b4 	bl	3e50d0 <_ZN6glitch5scene19CBillboardSceneNode11setMaterialERKN5boost13intrusive_ptrINS_5video9CMaterialEEE>
  291d68:	1c20      	adds	r0, r4, #0
  291d6a:	f7f1 ff2b 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  291d6e:	464a      	mov	r2, r9
  291d70:	23e4      	movs	r3, #228
  291d72:	58d0      	ldr	r0, [r2, r3]
  291d74:	1c29      	adds	r1, r5, #0
  291d76:	6803      	ldr	r3, [r0, #0]
  291d78:	6ddb      	ldr	r3, [r3, #92]
  291d7a:	4798      	blx	r3
  291d7c:	b00c      	add	sp, #48
  291d7e:	1c30      	adds	r0, r6, #0
  291d80:	bc1c      	pop	{r2, r3, r4}
  291d82:	4690      	mov	r8, r2
  291d84:	4699      	mov	r9, r3
  291d86:	46a2      	mov	sl, r4
  291d88:	bdf0      	pop	{r4, r5, r6, r7, pc}
  291d8a:	46c0      	nop			(mov r8, r8)
  291d8c:	003e1e82 	.word	0x003e1e82
  291d90:	447a0000 	.word	0x447a0000
  291d94:	fff44804 	.word	0xfff44804
