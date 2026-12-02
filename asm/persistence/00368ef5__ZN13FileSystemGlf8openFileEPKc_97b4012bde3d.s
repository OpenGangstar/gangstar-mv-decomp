/* _ZN13FileSystemGlf8openFileEPKc
 * FileSystemGlf::openFile(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65362
 * Address: 0x00368ef5  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileSystemGlf
 * Source file candidate: FileSystemBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65362
 * Status: analysis listing
 */

00368ef4 <_ZN13FileSystemGlf8openFileEPKc>:
  368ef4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  368ef6:	2080      	movs	r0, #128
  368ef8:	00c0      	lsls	r0, r0, #3
  368efa:	1c0e      	adds	r6, r1, #0
  368efc:	f718 fbe4 	bl	2816c8 <_Znaj>
  368f00:	1c05      	adds	r5, r0, #0
  368f02:	f719 fa81 	bl	282408 <_ZN11Application11GetInstanceEv>
  368f06:	4f1d      	ldr	r7, [pc, #116]	(368f7c <_ZN13FileSystemGlf8openFileEPKc+0x88>)
  368f08:	4c1d      	ldr	r4, [pc, #116]	(368f80 <_ZN13FileSystemGlf8openFileEPKc+0x8c>)
  368f0a:	59c3      	ldr	r3, [r0, r7]
  368f0c:	447c      	add	r4, pc
  368f0e:	6b58      	ldr	r0, [r3, #52]
  368f10:	6803      	ldr	r3, [r0, #0]
  368f12:	6adb      	ldr	r3, [r3, #44]
  368f14:	4798      	blx	r3
  368f16:	1c01      	adds	r1, r0, #0
  368f18:	1c30      	adds	r0, r6, #0
  368f1a:	f716 e878 	blx	27f00c <_stack+0x1ff00c>
  368f1e:	2800      	cmp	r0, #0
  368f20:	d016      	beq.n	368f50 <_ZN13FileSystemGlf8openFileEPKc+0x5c>
  368f22:	1c28      	adds	r0, r5, #0
  368f24:	1c31      	adds	r1, r6, #0
  368f26:	f715 ed6c 	blx	27ea00 <_stack+0x1fea00>
  368f2a:	4916      	ldr	r1, [pc, #88]	(368f84 <_ZN13FileSystemGlf8openFileEPKc+0x90>)
  368f2c:	22bc      	movs	r2, #188
  368f2e:	2301      	movs	r3, #1
  368f30:	1861      	adds	r1, r4, r1
  368f32:	2008      	movs	r0, #8
  368f34:	f718 faf4 	bl	281520 <_Z11CustomAllocjPKcii>
  368f38:	4b13      	ldr	r3, [pc, #76]	(368f88 <_ZN13FileSystemGlf8openFileEPKc+0x94>)
  368f3a:	1c06      	adds	r6, r0, #0
  368f3c:	1c29      	adds	r1, r5, #0
  368f3e:	58e3      	ldr	r3, [r4, r3]
  368f40:	3308      	adds	r3, #8
  368f42:	6003      	str	r3, [r0, #0]
  368f44:	2300      	movs	r3, #0
  368f46:	6043      	str	r3, [r0, #4]
  368f48:	f7ff ff50 	bl	368dec <_ZN14IFileStreamGlf4OpenEPKc>
  368f4c:	1c30      	adds	r0, r6, #0
  368f4e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  368f50:	f719 fa5a 	bl	282408 <_ZN11Application11GetInstanceEv>
  368f54:	59c3      	ldr	r3, [r0, r7]
  368f56:	2b00      	cmp	r3, #0
  368f58:	d0e7      	beq.n	368f2a <_ZN13FileSystemGlf8openFileEPKc+0x36>
  368f5a:	f719 fa55 	bl	282408 <_ZN11Application11GetInstanceEv>
  368f5e:	59c3      	ldr	r3, [r0, r7]
  368f60:	6b58      	ldr	r0, [r3, #52]
  368f62:	6803      	ldr	r3, [r0, #0]
  368f64:	6adb      	ldr	r3, [r3, #44]
  368f66:	4798      	blx	r3
  368f68:	1c01      	adds	r1, r0, #0
  368f6a:	1c28      	adds	r0, r5, #0
  368f6c:	f715 ed48 	blx	27ea00 <_stack+0x1fea00>
  368f70:	1c28      	adds	r0, r5, #0
  368f72:	1c31      	adds	r1, r6, #0
  368f74:	f716 e910 	blx	27f198 <_stack+0x1ff198>
  368f78:	e7d7      	b.n	368f2a <_ZN13FileSystemGlf8openFileEPKc+0x36>
  368f7a:	46c0      	nop			(mov r8, r8)
  368f7c:	000179bc 	.word	0x000179bc
  368f80:	0030ac78 	.word	0x0030ac78
  368f84:	fff513b8 	.word	0xfff513b8
  368f88:	000015f4 	.word	0x000015f4
