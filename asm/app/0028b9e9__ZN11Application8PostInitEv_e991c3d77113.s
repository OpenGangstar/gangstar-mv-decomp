/* _ZN11Application8PostInitEv
 * Application::PostInit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55954
 * Address: 0x0028b9e9  Size: 0x200
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55954
 * Status: analysis listing
 */

0028b9e8 <_ZN11Application8PostInitEv>:
  28b9e8:	b5f0      	push	{r4, r5, r6, r7, lr}
  28b9ea:	4657      	mov	r7, sl
  28b9ec:	464e      	mov	r6, r9
  28b9ee:	4645      	mov	r5, r8
  28b9f0:	b4e0      	push	{r5, r6, r7}
  28b9f2:	1c05      	adds	r5, r0, #0
  28b9f4:	f289 fbba 	bl	51516c <_ZN3glf3App11GetInputMgrEv>
  28b9f8:	4c5f      	ldr	r4, [pc, #380]	(28bb78 <_ZN11Application8PostInitEv+0x190>)
  28b9fa:	4b60      	ldr	r3, [pc, #384]	(28bb7c <_ZN11Application8PostInitEv+0x194>)
  28b9fc:	4680      	mov	r8, r0
  28b9fe:	447c      	add	r4, pc
  28ba00:	18e6      	adds	r6, r4, r3
  28ba02:	1c31      	adds	r1, r6, #0
  28ba04:	4a5e      	ldr	r2, [pc, #376]	(28bb80 <_ZN11Application8PostInitEv+0x198>)
  28ba06:	4699      	mov	r9, r3
  28ba08:	2004      	movs	r0, #4
  28ba0a:	2301      	movs	r3, #1
  28ba0c:	f7f5 fd88 	bl	281520 <_Z11CustomAllocjPKcii>
  28ba10:	1c07      	adds	r7, r0, #0
  28ba12:	f0dd f94d 	bl	368cb0 <_ZN13FileSystemGlfC1Ev>
  28ba16:	4b5b      	ldr	r3, [pc, #364]	(28bb84 <_ZN11Application8PostInitEv+0x19c>)
  28ba18:	1c31      	adds	r1, r6, #0
  28ba1a:	4a5b      	ldr	r2, [pc, #364]	(28bb88 <_ZN11Application8PostInitEv+0x1a0>)
  28ba1c:	50ef      	str	r7, [r5, r3]
  28ba1e:	2050      	movs	r0, #80
  28ba20:	2301      	movs	r3, #1
  28ba22:	f7f5 fd7d 	bl	281520 <_Z11CustomAllocjPKcii>
  28ba26:	4641      	mov	r1, r8
  28ba28:	1c07      	adds	r7, r0, #0
  28ba2a:	f0dc ffef 	bl	368a0c <_ZN16AccelerometerGlfC1ERN3glf12InputManagerE>
  28ba2e:	4b57      	ldr	r3, [pc, #348]	(28bb8c <_ZN11Application8PostInitEv+0x1a4>)
  28ba30:	20f0      	movs	r0, #240
  28ba32:	4a57      	ldr	r2, [pc, #348]	(28bb90 <_ZN11Application8PostInitEv+0x1a8>)
  28ba34:	50ef      	str	r7, [r5, r3]
  28ba36:	1c31      	adds	r1, r6, #0
  28ba38:	469a      	mov	sl, r3
  28ba3a:	0040      	lsls	r0, r0, #1
  28ba3c:	2301      	movs	r3, #1
  28ba3e:	f7f5 fd6f 	bl	281520 <_Z11CustomAllocjPKcii>
  28ba42:	4f54      	ldr	r7, [pc, #336]	(28bb94 <_ZN11Application8PostInitEv+0x1ac>)
  28ba44:	4641      	mov	r1, r8
  28ba46:	1c06      	adds	r6, r0, #0
  28ba48:	f0db ff4c 	bl	3678e4 <_ZN14TouchScreenGlfC1ERN3glf12InputManagerE>
  28ba4c:	4653      	mov	r3, sl
  28ba4e:	58e9      	ldr	r1, [r5, r3]
  28ba50:	51ee      	str	r6, [r5, r7]
  28ba52:	1c28      	adds	r0, r5, #0
  28ba54:	f7f9 fdb4 	bl	2855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  28ba58:	59e9      	ldr	r1, [r5, r7]
  28ba5a:	1c28      	adds	r0, r5, #0
  28ba5c:	f7f9 fdb0 	bl	2855c0 <_ZN11Application17RegisterForUpdateEP10IUpdatable>
  28ba60:	1c28      	adds	r0, r5, #0
  28ba62:	f217 ffff 	bl	4a3a64 <_ZN6glitch14createDeviceExEPN3glf3AppE>
  28ba66:	1c06      	adds	r6, r0, #0
  28ba68:	6900      	ldr	r0, [r0, #16]
  28ba6a:	2380      	movs	r3, #128
  28ba6c:	2110      	movs	r1, #16
  28ba6e:	6802      	ldr	r2, [r0, #0]
  28ba70:	58d3      	ldr	r3, [r2, r3]
  28ba72:	2200      	movs	r2, #0
  28ba74:	4798      	blx	r3
  28ba76:	f2d7 f965 	bl	562d44 <_ZN3vox19FileSystemInterface11GetInstanceEv>
  28ba7a:	4b47      	ldr	r3, [pc, #284]	(28bb98 <_ZN11Application8PostInitEv+0x1b0>)
  28ba7c:	4a47      	ldr	r2, [pc, #284]	(28bb9c <_ZN11Application8PostInitEv+0x1b4>)
  28ba7e:	1c28      	adds	r0, r5, #0
  28ba80:	58e3      	ldr	r3, [r4, r3]
  28ba82:	58a2      	ldr	r2, [r4, r2]
  28ba84:	1c31      	adds	r1, r6, #0
  28ba86:	611a      	str	r2, [r3, #16]
  28ba88:	4a45      	ldr	r2, [pc, #276]	(28bba0 <_ZN11Application8PostInitEv+0x1b8>)
  28ba8a:	58a2      	ldr	r2, [r4, r2]
  28ba8c:	615a      	str	r2, [r3, #20]
  28ba8e:	4a45      	ldr	r2, [pc, #276]	(28bba4 <_ZN11Application8PostInitEv+0x1bc>)
  28ba90:	58a2      	ldr	r2, [r4, r2]
  28ba92:	601a      	str	r2, [r3, #0]
  28ba94:	4a44      	ldr	r2, [pc, #272]	(28bba8 <_ZN11Application8PostInitEv+0x1c0>)
  28ba96:	58a2      	ldr	r2, [r4, r2]
  28ba98:	609a      	str	r2, [r3, #8]
  28ba9a:	4a44      	ldr	r2, [pc, #272]	(28bbac <_ZN11Application8PostInitEv+0x1c4>)
  28ba9c:	58a2      	ldr	r2, [r4, r2]
  28ba9e:	60da      	str	r2, [r3, #12]
  28baa0:	f7fe f81a 	bl	289ad8 <_ZN11Application9InitWin32EPN6glitch7IDeviceE>
  28baa4:	4b42      	ldr	r3, [pc, #264]	(28bbb0 <_ZN11Application8PostInitEv+0x1c8>)
  28baa6:	58e3      	ldr	r3, [r4, r3]
  28baa8:	781b      	ldrb	r3, [r3, #0]
  28baaa:	2b00      	cmp	r3, #0
  28baac:	d15e      	bne.n	28bb6c <_ZN11Application8PostInitEv+0x184>
  28baae:	f7f6 fcb5 	bl	28241c <_Z14GetVideoDriverv>
  28bab2:	2100      	movs	r1, #0
  28bab4:	f1d7 fff6 	bl	463aa4 <_ZN6glitch5video12IVideoDriver14setOrientationENS0_13E_ORIENTATIONE>
  28bab8:	f0cd f830 	bl	358b1c <_ZN5Menus18OptionGameSettings14GetOrientationEv>
  28babc:	f0cd fbb6 	bl	35922c <_ZN5Menus18OptionGameSettings14SetOrientationEi>
  28bac0:	4b3c      	ldr	r3, [pc, #240]	(28bbb4 <_ZN11Application8PostInitEv+0x1cc>)
  28bac2:	2201      	movs	r2, #1
  28bac4:	58e3      	ldr	r3, [r4, r3]
  28bac6:	701a      	strb	r2, [r3, #0]
  28bac8:	f7f8 f8ae 	bl	283c28 <_Z15GetRendererNamev>
  28bacc:	f005 f872 	bl	290bb4 <_ZN9GS3DStuff18setPerformanceTypeEPKc>
  28bad0:	4839      	ldr	r0, [pc, #228]	(28bbb8 <_ZN11Application8PostInitEv+0x1d0>)
  28bad2:	1820      	adds	r0, r4, r0
  28bad4:	f005 fb78 	bl	2911c8 <_ZN9GS3DStuff22loadPerformanceProfileEPKc>
  28bad8:	4a38      	ldr	r2, [pc, #224]	(28bbbc <_ZN11Application8PostInitEv+0x1d4>)
  28bada:	4b39      	ldr	r3, [pc, #228]	(28bbc0 <_ZN11Application8PostInitEv+0x1d8>)
  28badc:	207c      	movs	r0, #124
  28bade:	58a2      	ldr	r2, [r4, r2]
  28bae0:	58e3      	ldr	r3, [r4, r3]
  28bae2:	6812      	ldr	r2, [r2, #0]
  28bae4:	601a      	str	r2, [r3, #0]
  28bae6:	464b      	mov	r3, r9
  28bae8:	18e5      	adds	r5, r4, r3
  28baea:	1c29      	adds	r1, r5, #0
  28baec:	4a35      	ldr	r2, [pc, #212]	(28bbc4 <_ZN11Application8PostInitEv+0x1dc>)
  28baee:	2301      	movs	r3, #1
  28baf0:	f7f5 fd16 	bl	281520 <_Z11CustomAllocjPKcii>
  28baf4:	1c07      	adds	r7, r0, #0
  28baf6:	f7ff fe5d 	bl	28b7b4 <_ZN12GlobalTweaksC1Ev>
  28bafa:	4b33      	ldr	r3, [pc, #204]	(28bbc8 <_ZN11Application8PostInitEv+0x1e0>)
  28bafc:	1c29      	adds	r1, r5, #0
  28bafe:	4a33      	ldr	r2, [pc, #204]	(28bbcc <_ZN11Application8PostInitEv+0x1e4>)
  28bb00:	58e3      	ldr	r3, [r4, r3]
  28bb02:	207c      	movs	r0, #124
  28bb04:	601f      	str	r7, [r3, #0]
  28bb06:	2301      	movs	r3, #1
  28bb08:	f7f5 fd0a 	bl	281520 <_Z11CustomAllocjPKcii>
  28bb0c:	1c07      	adds	r7, r0, #0
  28bb0e:	f7ff fdb1 	bl	28b674 <_ZN12PlayerDebugsC1Ev>
  28bb12:	4b2f      	ldr	r3, [pc, #188]	(28bbd0 <_ZN11Application8PostInitEv+0x1e8>)
  28bb14:	1c29      	adds	r1, r5, #0
  28bb16:	4a2f      	ldr	r2, [pc, #188]	(28bbd4 <_ZN11Application8PostInitEv+0x1ec>)
  28bb18:	58e3      	ldr	r3, [r4, r3]
  28bb1a:	207c      	movs	r0, #124
  28bb1c:	601f      	str	r7, [r3, #0]
  28bb1e:	2301      	movs	r3, #1
  28bb20:	f7f5 fcfe 	bl	281520 <_Z11CustomAllocjPKcii>
  28bb24:	1c07      	adds	r7, r0, #0
  28bb26:	f7ff fccd 	bl	28b4c4 <_ZN9NPCDebugsC1Ev>
  28bb2a:	4b2b      	ldr	r3, [pc, #172]	(28bbd8 <_ZN11Application8PostInitEv+0x1f0>)
  28bb2c:	1c29      	adds	r1, r5, #0
  28bb2e:	4a2b      	ldr	r2, [pc, #172]	(28bbdc <_ZN11Application8PostInitEv+0x1f4>)
  28bb30:	58e3      	ldr	r3, [r4, r3]
  28bb32:	207c      	movs	r0, #124
  28bb34:	601f      	str	r7, [r3, #0]
  28bb36:	2301      	movs	r3, #1
  28bb38:	f7f5 fcf2 	bl	281520 <_Z11CustomAllocjPKcii>
  28bb3c:	1c05      	adds	r5, r0, #0
  28bb3e:	f7ff facd 	bl	28b0dc <_ZN11OptimTweaksC1Ev>
  28bb42:	4b27      	ldr	r3, [pc, #156]	(28bbe0 <_ZN11Application8PostInitEv+0x1f8>)
  28bb44:	58e3      	ldr	r3, [r4, r3]
  28bb46:	601d      	str	r5, [r3, #0]
  28bb48:	4b26      	ldr	r3, [pc, #152]	(28bbe4 <_ZN11Application8PostInitEv+0x1fc>)
  28bb4a:	58e3      	ldr	r3, [r4, r3]
  28bb4c:	6818      	ldr	r0, [r3, #0]
  28bb4e:	23c0      	movs	r3, #192
  28bb50:	02db      	lsls	r3, r3, #11
  28bb52:	6183      	str	r3, [r0, #24]
  28bb54:	f1df fb7e 	bl	46b254 <_ZN6glitch7collada26CAnimationStreamingManager16checkMemoryUsageEv>
  28bb58:	6833      	ldr	r3, [r6, #0]
  28bb5a:	1c30      	adds	r0, r6, #0
  28bb5c:	2101      	movs	r1, #1
  28bb5e:	6b9b      	ldr	r3, [r3, #56]
  28bb60:	4798      	blx	r3
  28bb62:	bc1c      	pop	{r2, r3, r4}
  28bb64:	4690      	mov	r8, r2
  28bb66:	4699      	mov	r9, r3
  28bb68:	46a2      	mov	sl, r4
  28bb6a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28bb6c:	f7f6 fc56 	bl	28241c <_Z14GetVideoDriverv>
  28bb70:	2103      	movs	r1, #3
  28bb72:	f1d7 ff97 	bl	463aa4 <_ZN6glitch5video12IVideoDriver14setOrientationENS0_13E_ORIENTATIONE>
  28bb76:	e79f      	b.n	28bab8 <_ZN11Application8PostInitEv+0xd0>
  28bb78:	003e8186 	.word	0x003e8186
  28bb7c:	fff43c5c 	.word	0xfff43c5c
  28bb80:	00000cb7 	.word	0x00000cb7
  28bb84:	000179cc 	.word	0x000179cc
  28bb88:	00000cb8 	.word	0x00000cb8
  28bb8c:	000179d4 	.word	0x000179d4
  28bb90:	00000cb9 	.word	0x00000cb9
  28bb94:	000179d0 	.word	0x000179d0
  28bb98:	00000ff8 	.word	0x00000ff8
  28bb9c:	00001f08 	.word	0x00001f08
  28bba0:	00002098 	.word	0x00002098
  28bba4:	00002a64 	.word	0x00002a64
  28bba8:	00002ab4 	.word	0x00002ab4
  28bbac:	00000e90 	.word	0x00000e90
  28bbb0:	000022c0 	.word	0x000022c0
  28bbb4:	00002980 	.word	0x00002980
  28bbb8:	fff443d0 	.word	0xfff443d0
  28bbbc:	00001948 	.word	0x00001948
  28bbc0:	00000708 	.word	0x00000708
  28bbc4:	00000cf5 	.word	0x00000cf5
  28bbc8:	0000215c 	.word	0x0000215c
  28bbcc:	00000cf6 	.word	0x00000cf6
  28bbd0:	00001620 	.word	0x00001620
  28bbd4:	00000cf7 	.word	0x00000cf7
  28bbd8:	000022a0 	.word	0x000022a0
  28bbdc:	00000cf8 	.word	0x00000cf8
  28bbe0:	00002c0c 	.word	0x00002c0c
  28bbe4:	0000078c 	.word	0x0000078c
