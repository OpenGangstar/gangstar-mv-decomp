/* _ZN9Character23triggerSmallWaterSplashEf
 * Character::triggerSmallWaterSplash(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64134
 * Address: 0x0030fec1  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64134
 * Status: analysis listing
 */

0030fec0 <_ZN9Character23triggerSmallWaterSplashEf>:
  30fec0:	b5f0      	push	{r4, r5, r6, r7, lr}
  30fec2:	4647      	mov	r7, r8
  30fec4:	b480      	push	{r7}
  30fec6:	4f1d      	ldr	r7, [pc, #116]	(30ff3c <_ZN9Character23triggerSmallWaterSplashEf+0x7c>)
  30fec8:	4e1d      	ldr	r6, [pc, #116]	(30ff40 <_ZN9Character23triggerSmallWaterSplashEf+0x80>)
  30feca:	b086      	sub	sp, #24
  30fecc:	59c5      	ldr	r5, [r0, r7]
  30fece:	447e      	add	r6, pc
  30fed0:	1c04      	adds	r4, r0, #0
  30fed2:	4688      	mov	r8, r1
  30fed4:	2d00      	cmp	r5, #0
  30fed6:	d024      	beq.n	30ff22 <_ZN9Character23triggerSmallWaterSplashEf+0x62>
  30fed8:	682b      	ldr	r3, [r5, #0]
  30feda:	1c28      	adds	r0, r5, #0
  30fedc:	2101      	movs	r1, #1
  30fede:	6c9b      	ldr	r3, [r3, #72]
  30fee0:	4798      	blx	r3
  30fee2:	6920      	ldr	r0, [r4, #16]
  30fee4:	4d15      	ldr	r5, [pc, #84]	(30ff3c <_ZN9Character23triggerSmallWaterSplashEf+0x7c>)
  30fee6:	6803      	ldr	r3, [r0, #0]
  30fee8:	5961      	ldr	r1, [r4, r5]
  30feea:	6ddb      	ldr	r3, [r3, #92]
  30feec:	4798      	blx	r3
  30feee:	5960      	ldr	r0, [r4, r5]
  30fef0:	23a0      	movs	r3, #160
  30fef2:	6802      	ldr	r2, [r0, #0]
  30fef4:	58d3      	ldr	r3, [r2, r3]
  30fef6:	4798      	blx	r3
  30fef8:	6803      	ldr	r3, [r0, #0]
  30fefa:	a903      	add	r1, sp, #12
  30fefc:	9303      	str	r3, [sp, #12]
  30fefe:	6843      	ldr	r3, [r0, #4]
  30ff00:	604b      	str	r3, [r1, #4]
  30ff02:	4643      	mov	r3, r8
  30ff04:	608b      	str	r3, [r1, #8]
  30ff06:	5960      	ldr	r0, [r4, r5]
  30ff08:	23a4      	movs	r3, #164
  30ff0a:	6802      	ldr	r2, [r0, #0]
  30ff0c:	58d3      	ldr	r3, [r2, r3]
  30ff0e:	4798      	blx	r3
  30ff10:	5960      	ldr	r0, [r4, r5]
  30ff12:	2101      	movs	r1, #1
  30ff14:	2200      	movs	r2, #0
  30ff16:	f7fe fb03 	bl	30e520 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb>
  30ff1a:	b006      	add	sp, #24
  30ff1c:	bc04      	pop	{r2}
  30ff1e:	4690      	mov	r8, r2
  30ff20:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30ff22:	f7a3 fd01 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  30ff26:	4b07      	ldr	r3, [pc, #28]	(30ff44 <_ZN9Character23triggerSmallWaterSplashEf+0x84>)
  30ff28:	2200      	movs	r2, #0
  30ff2a:	58f3      	ldr	r3, [r6, r3]
  30ff2c:	6819      	ldr	r1, [r3, #0]
  30ff2e:	2300      	movs	r3, #0
  30ff30:	9500      	str	r5, [sp, #0]
  30ff32:	f7a4 f815 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  30ff36:	1c05      	adds	r5, r0, #0
  30ff38:	51e0      	str	r0, [r4, r7]
  30ff3a:	e7cd      	b.n	30fed8 <_ZN9Character23triggerSmallWaterSplashEf+0x18>
  30ff3c:	000004cc 	.word	0x000004cc
  30ff40:	00363cb6 	.word	0x00363cb6
  30ff44:	00000ed4 	.word	0x00000ed4
