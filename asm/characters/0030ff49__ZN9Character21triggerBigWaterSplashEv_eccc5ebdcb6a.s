/* _ZN9Character21triggerBigWaterSplashEv
 * Character::triggerBigWaterSplash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56372
 * Address: 0x0030ff49  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56372
 * Status: analysis listing
 */

0030ff48 <_ZN9Character21triggerBigWaterSplashEv>:
  30ff48:	b5f0      	push	{r4, r5, r6, r7, lr}
  30ff4a:	2799      	movs	r7, #153
  30ff4c:	00ff      	lsls	r7, r7, #3
  30ff4e:	4e13      	ldr	r6, [pc, #76]	(30ff9c <_ZN9Character21triggerBigWaterSplashEv+0x54>)
  30ff50:	59c5      	ldr	r5, [r0, r7]
  30ff52:	b083      	sub	sp, #12
  30ff54:	447e      	add	r6, pc
  30ff56:	1c04      	adds	r4, r0, #0
  30ff58:	2d00      	cmp	r5, #0
  30ff5a:	d012      	beq.n	30ff82 <_ZN9Character21triggerBigWaterSplashEv+0x3a>
  30ff5c:	682b      	ldr	r3, [r5, #0]
  30ff5e:	1c28      	adds	r0, r5, #0
  30ff60:	2101      	movs	r1, #1
  30ff62:	6c9b      	ldr	r3, [r3, #72]
  30ff64:	4798      	blx	r3
  30ff66:	6920      	ldr	r0, [r4, #16]
  30ff68:	2599      	movs	r5, #153
  30ff6a:	00ed      	lsls	r5, r5, #3
  30ff6c:	6803      	ldr	r3, [r0, #0]
  30ff6e:	5961      	ldr	r1, [r4, r5]
  30ff70:	6ddb      	ldr	r3, [r3, #92]
  30ff72:	4798      	blx	r3
  30ff74:	5960      	ldr	r0, [r4, r5]
  30ff76:	2100      	movs	r1, #0
  30ff78:	2200      	movs	r2, #0
  30ff7a:	f7fe fad1 	bl	30e520 <_ZN9Character16startParticlesFXEPN6glitch5scene10ISceneNodeEbb>
  30ff7e:	b003      	add	sp, #12
  30ff80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30ff82:	f7a3 fcd1 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  30ff86:	4b06      	ldr	r3, [pc, #24]	(30ffa0 <_ZN9Character21triggerBigWaterSplashEv+0x58>)
  30ff88:	2200      	movs	r2, #0
  30ff8a:	58f3      	ldr	r3, [r6, r3]
  30ff8c:	6819      	ldr	r1, [r3, #0]
  30ff8e:	2300      	movs	r3, #0
  30ff90:	9500      	str	r5, [sp, #0]
  30ff92:	f7a3 ffe5 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  30ff96:	1c05      	adds	r5, r0, #0
  30ff98:	51e0      	str	r0, [r4, r7]
  30ff9a:	e7df      	b.n	30ff5c <_ZN9Character21triggerBigWaterSplashEv+0x14>
  30ff9c:	00363c30 	.word	0x00363c30
  30ffa0:	00000aa0 	.word	0x00000aa0
