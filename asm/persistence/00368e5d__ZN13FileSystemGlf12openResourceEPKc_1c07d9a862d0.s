/* _ZN13FileSystemGlf12openResourceEPKc
 * FileSystemGlf::openResource(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49487
 * Address: 0x00368e5d  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49487
 * Status: analysis listing
 */

00368e5c <_ZN13FileSystemGlf12openResourceEPKc>:
  368e5c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  368e5e:	2080      	movs	r0, #128
  368e60:	00c0      	lsls	r0, r0, #3
  368e62:	1c0e      	adds	r6, r1, #0
  368e64:	f718 fc30 	bl	2816c8 <_Znaj>
  368e68:	1c05      	adds	r5, r0, #0
  368e6a:	f719 facd 	bl	282408 <_ZN11Application11GetInstanceEv>
  368e6e:	4f1d      	ldr	r7, [pc, #116]	(368ee4 <_ZN13FileSystemGlf12openResourceEPKc+0x88>)
  368e70:	4c1d      	ldr	r4, [pc, #116]	(368ee8 <_ZN13FileSystemGlf12openResourceEPKc+0x8c>)
  368e72:	59c3      	ldr	r3, [r0, r7]
  368e74:	447c      	add	r4, pc
  368e76:	6b58      	ldr	r0, [r3, #52]
  368e78:	6803      	ldr	r3, [r0, #0]
  368e7a:	6adb      	ldr	r3, [r3, #44]
  368e7c:	4798      	blx	r3
  368e7e:	1c01      	adds	r1, r0, #0
  368e80:	1c30      	adds	r0, r6, #0
  368e82:	f716 e8c4 	blx	27f00c <_stack+0x1ff00c>
  368e86:	2800      	cmp	r0, #0
  368e88:	d016      	beq.n	368eb8 <_ZN13FileSystemGlf12openResourceEPKc+0x5c>
  368e8a:	1c28      	adds	r0, r5, #0
  368e8c:	1c31      	adds	r1, r6, #0
  368e8e:	f715 edb8 	blx	27ea00 <_stack+0x1fea00>
  368e92:	4916      	ldr	r1, [pc, #88]	(368eec <_ZN13FileSystemGlf12openResourceEPKc+0x90>)
  368e94:	22d7      	movs	r2, #215
  368e96:	2301      	movs	r3, #1
  368e98:	1861      	adds	r1, r4, r1
  368e9a:	2008      	movs	r0, #8
  368e9c:	f718 fb40 	bl	281520 <_Z11CustomAllocjPKcii>
  368ea0:	4b13      	ldr	r3, [pc, #76]	(368ef0 <_ZN13FileSystemGlf12openResourceEPKc+0x94>)
  368ea2:	1c06      	adds	r6, r0, #0
  368ea4:	1c29      	adds	r1, r5, #0
  368ea6:	58e3      	ldr	r3, [r4, r3]
  368ea8:	3308      	adds	r3, #8
  368eaa:	6003      	str	r3, [r0, #0]
  368eac:	2300      	movs	r3, #0
  368eae:	6043      	str	r3, [r0, #4]
  368eb0:	f7ff ff9c 	bl	368dec <_ZN14IFileStreamGlf4OpenEPKc>
  368eb4:	1c30      	adds	r0, r6, #0
  368eb6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  368eb8:	f719 faa6 	bl	282408 <_ZN11Application11GetInstanceEv>
  368ebc:	59c3      	ldr	r3, [r0, r7]
  368ebe:	2b00      	cmp	r3, #0
  368ec0:	d0e7      	beq.n	368e92 <_ZN13FileSystemGlf12openResourceEPKc+0x36>
  368ec2:	f719 faa1 	bl	282408 <_ZN11Application11GetInstanceEv>
  368ec6:	59c3      	ldr	r3, [r0, r7]
  368ec8:	6b58      	ldr	r0, [r3, #52]
  368eca:	6803      	ldr	r3, [r0, #0]
  368ecc:	6adb      	ldr	r3, [r3, #44]
  368ece:	4798      	blx	r3
  368ed0:	1c01      	adds	r1, r0, #0
  368ed2:	1c28      	adds	r0, r5, #0
  368ed4:	f715 ed94 	blx	27ea00 <_stack+0x1fea00>
  368ed8:	1c28      	adds	r0, r5, #0
  368eda:	1c31      	adds	r1, r6, #0
  368edc:	f716 e95c 	blx	27f198 <_stack+0x1ff198>
  368ee0:	e7d7      	b.n	368e92 <_ZN13FileSystemGlf12openResourceEPKc+0x36>
  368ee2:	46c0      	nop			(mov r8, r8)
  368ee4:	000179bc 	.word	0x000179bc
  368ee8:	0030ad10 	.word	0x0030ad10
  368eec:	fff513b8 	.word	0xfff513b8
  368ef0:	000015f4 	.word	0x000015f4
