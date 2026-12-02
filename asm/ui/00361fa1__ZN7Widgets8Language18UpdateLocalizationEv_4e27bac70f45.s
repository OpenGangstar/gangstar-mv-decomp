/* _ZN7Widgets8Language18UpdateLocalizationEv
 * Widgets::Language::UpdateLocalization()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53783
 * Address: 0x00361fa1  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53783
 * Status: analysis listing
 */

00361fa0 <_ZN7Widgets8Language18UpdateLocalizationEv>:
  361fa0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  361fa2:	1c05      	adds	r5, r0, #0
  361fa4:	f720 fa30 	bl	282408 <_ZN11Application11GetInstanceEv>
  361fa8:	4b1e      	ldr	r3, [pc, #120]	(362024 <_ZN7Widgets8Language18UpdateLocalizationEv+0x84>)
  361faa:	491f      	ldr	r1, [pc, #124]	(362028 <_ZN7Widgets8Language18UpdateLocalizationEv+0x88>)
  361fac:	68af      	ldr	r7, [r5, #8]
  361fae:	58c6      	ldr	r6, [r0, r3]
  361fb0:	4c1e      	ldr	r4, [pc, #120]	(36202c <_ZN7Widgets8Language18UpdateLocalizationEv+0x8c>)
  361fb2:	1c30      	adds	r0, r6, #0
  361fb4:	f004 fcdc 	bl	366970 <_ZNK13StringManager9getStringEi>
  361fb8:	491d      	ldr	r1, [pc, #116]	(362030 <_ZN7Widgets8Language18UpdateLocalizationEv+0x90>)
  361fba:	447c      	add	r4, pc
  361fbc:	1c02      	adds	r2, r0, #0
  361fbe:	1861      	adds	r1, r4, r1
  361fc0:	1c38      	adds	r0, r7, #0
  361fc2:	2301      	movs	r3, #1
  361fc4:	f04f fd08 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361fc8:	696a      	ldr	r2, [r5, #20]
  361fca:	4b1a      	ldr	r3, [pc, #104]	(362034 <_ZN7Widgets8Language18UpdateLocalizationEv+0x94>)
  361fcc:	1c30      	adds	r0, r6, #0
  361fce:	0092      	lsls	r2, r2, #2
  361fd0:	18e3      	adds	r3, r4, r3
  361fd2:	58d1      	ldr	r1, [r2, r3]
  361fd4:	68af      	ldr	r7, [r5, #8]
  361fd6:	f004 fccb 	bl	366970 <_ZNK13StringManager9getStringEi>
  361fda:	4917      	ldr	r1, [pc, #92]	(362038 <_ZN7Widgets8Language18UpdateLocalizationEv+0x98>)
  361fdc:	1c02      	adds	r2, r0, #0
  361fde:	2301      	movs	r3, #1
  361fe0:	1861      	adds	r1, r4, r1
  361fe2:	1c38      	adds	r0, r7, #0
  361fe4:	f04f fcf8 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  361fe8:	4914      	ldr	r1, [pc, #80]	(36203c <_ZN7Widgets8Language18UpdateLocalizationEv+0x9c>)
  361fea:	1c30      	adds	r0, r6, #0
  361fec:	68ad      	ldr	r5, [r5, #8]
  361fee:	f004 fcbf 	bl	366970 <_ZNK13StringManager9getStringEi>
  361ff2:	4913      	ldr	r1, [pc, #76]	(362040 <_ZN7Widgets8Language18UpdateLocalizationEv+0xa0>)
  361ff4:	1c02      	adds	r2, r0, #0
  361ff6:	2301      	movs	r3, #1
  361ff8:	1861      	adds	r1, r4, r1
  361ffa:	1c28      	adds	r0, r5, #0
  361ffc:	f04f fcec 	bl	3b19d8 <_ZN8RenderFX7SetTextEPKcS1_b>
  362000:	f7f3 ff6c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  362004:	23f6      	movs	r3, #246
  362006:	005b      	lsls	r3, r3, #1
  362008:	58c2      	ldr	r2, [r0, r3]
  36200a:	2300      	movs	r3, #0
  36200c:	2a01      	cmp	r2, #1
  36200e:	dd03      	ble.n	362018 <_ZN7Widgets8Language18UpdateLocalizationEv+0x78>
  362010:	23f4      	movs	r3, #244
  362012:	005b      	lsls	r3, r3, #1
  362014:	58c3      	ldr	r3, [r0, r3]
  362016:	685b      	ldr	r3, [r3, #4]
  362018:	1c18      	adds	r0, r3, #0
  36201a:	2102      	movs	r1, #2
  36201c:	2201      	movs	r2, #1
  36201e:	f7ff ff61 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  362022:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  362024:	000179e0 	.word	0x000179e0
  362028:	00001005 	.word	0x00001005
  36202c:	00311bca 	.word	0x00311bca
  362030:	fff50f50 	.word	0xfff50f50
  362034:	fff4ffec 	.word	0xfff4ffec
  362038:	fff50f68 	.word	0xfff50f68
  36203c:	00001030 	.word	0x00001030
  362040:	fff50f80 	.word	0xfff50f80
