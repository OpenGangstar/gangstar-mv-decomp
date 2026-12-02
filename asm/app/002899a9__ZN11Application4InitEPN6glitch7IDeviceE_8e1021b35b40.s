/* _ZN11Application4InitEPN6glitch7IDeviceE
 * Application::Init(glitch::IDevice*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51962
 * Address: 0x002899a9  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51962
 * Status: analysis listing
 */

002899a8 <_ZN11Application4InitEPN6glitch7IDeviceE>:
  2899a8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2899aa:	4647      	mov	r7, r8
  2899ac:	b480      	push	{r7}
  2899ae:	4b3e      	ldr	r3, [pc, #248]	(289aa8 <_ZN11Application4InitEPN6glitch7IDeviceE+0x100>)
  2899b0:	1c06      	adds	r6, r0, #0
  2899b2:	4d3e      	ldr	r5, [pc, #248]	(289aac <_ZN11Application4InitEPN6glitch7IDeviceE+0x104>)
  2899b4:	50f1      	str	r1, [r6, r3]
  2899b6:	6b4c      	ldr	r4, [r1, #52]
  2899b8:	447d      	add	r5, pc
  2899ba:	b092      	sub	sp, #72
  2899bc:	6823      	ldr	r3, [r4, #0]
  2899be:	1c0f      	adds	r7, r1, #0
  2899c0:	6b1b      	ldr	r3, [r3, #48]
  2899c2:	4698      	mov	r8, r3
  2899c4:	4b3a      	ldr	r3, [pc, #232]	(289ab0 <_ZN11Application4InitEPN6glitch7IDeviceE+0x108>)
  2899c6:	58eb      	ldr	r3, [r5, r3]
  2899c8:	6818      	ldr	r0, [r3, #0]
  2899ca:	6803      	ldr	r3, [r0, #0]
  2899cc:	68db      	ldr	r3, [r3, #12]
  2899ce:	4798      	blx	r3
  2899d0:	1c01      	adds	r1, r0, #0
  2899d2:	1c20      	adds	r0, r4, #0
  2899d4:	47c0      	blx	r8
  2899d6:	4b37      	ldr	r3, [pc, #220]	(289ab4 <_ZN11Application4InitEPN6glitch7IDeviceE+0x10c>)
  2899d8:	58eb      	ldr	r3, [r5, r3]
  2899da:	781b      	ldrb	r3, [r3, #0]
  2899dc:	4698      	mov	r8, r3
  2899de:	2b00      	cmp	r3, #0
  2899e0:	d15c      	bne.n	289a9c <_ZN11Application4InitEPN6glitch7IDeviceE+0xf4>
  2899e2:	f7f8 fd1b 	bl	28241c <_Z14GetVideoDriverv>
  2899e6:	239c      	movs	r3, #156
  2899e8:	58c2      	ldr	r2, [r0, r3]
  2899ea:	2104      	movs	r1, #4
  2899ec:	ac01      	add	r4, sp, #4
  2899ee:	438a      	bics	r2, r1
  2899f0:	50c2      	str	r2, [r0, r3]
  2899f2:	6802      	ldr	r2, [r0, #0]
  2899f4:	2380      	movs	r3, #128
  2899f6:	2110      	movs	r1, #16
  2899f8:	58d3      	ldr	r3, [r2, r3]
  2899fa:	2201      	movs	r2, #1
  2899fc:	4798      	blx	r3
  2899fe:	2001      	movs	r0, #1
  289a00:	f219 fa78 	bl	4a2ef4 <_ZN6glitch2os7Printer11setLogLevelENS_10ELOG_LEVELE>
  289a04:	4a2c      	ldr	r2, [pc, #176]	(289ab8 <_ZN11Application4InitEPN6glitch7IDeviceE+0x110>)
  289a06:	1c38      	adds	r0, r7, #0
  289a08:	18b1      	adds	r1, r6, r2
  289a0a:	f21a f8fd 	bl	4a3c08 <_ZN6glitch7IDevice16setEventReceiverEPNS_14IEventReceiverE>
  289a0e:	1c20      	adds	r0, r4, #0
  289a10:	2100      	movs	r1, #0
  289a12:	2240      	movs	r2, #64
  289a14:	f7f4 efa0 	blx	27e958 <_stack+0x1fe958>
  289a18:	23fe      	movs	r3, #254
  289a1a:	059b      	lsls	r3, r3, #22
  289a1c:	9301      	str	r3, [sp, #4]
  289a1e:	6163      	str	r3, [r4, #20]
  289a20:	62a3      	str	r3, [r4, #40]
  289a22:	63e3      	str	r3, [r4, #60]
  289a24:	4642      	mov	r2, r8
  289a26:	2340      	movs	r3, #64
  289a28:	54e2      	strb	r2, [r4, r3]
  289a2a:	4b24      	ldr	r3, [pc, #144]	(289abc <_ZN11Application4InitEPN6glitch7IDeviceE+0x114>)
  289a2c:	1c21      	adds	r1, r4, #0
  289a2e:	2241      	movs	r2, #65
  289a30:	6323      	str	r3, [r4, #48]
  289a32:	6363      	str	r3, [r4, #52]
  289a34:	4b22      	ldr	r3, [pc, #136]	(289ac0 <_ZN11Application4InitEPN6glitch7IDeviceE+0x118>)
  289a36:	58e8      	ldr	r0, [r5, r3]
  289a38:	f7f5 e938 	blx	27ecac <_stack+0x1fecac>
  289a3c:	4b21      	ldr	r3, [pc, #132]	(289ac4 <_ZN11Application4InitEPN6glitch7IDeviceE+0x11c>)
  289a3e:	4a22      	ldr	r2, [pc, #136]	(289ac8 <_ZN11Application4InitEPN6glitch7IDeviceE+0x120>)
  289a40:	2028      	movs	r0, #40
  289a42:	18ed      	adds	r5, r5, r3
  289a44:	1c29      	adds	r1, r5, #0
  289a46:	2301      	movs	r3, #1
  289a48:	f7f7 fd6a 	bl	281520 <_Z11CustomAllocjPKcii>
  289a4c:	1c04      	adds	r4, r0, #0
  289a4e:	f037 fd87 	bl	2c1560 <_ZN15CControlManagerC1Ev>
  289a52:	4b1e      	ldr	r3, [pc, #120]	(289acc <_ZN11Application4InitEPN6glitch7IDeviceE+0x124>)
  289a54:	50f4      	str	r4, [r6, r3]
  289a56:	f7fb fabf 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  289a5a:	4b1d      	ldr	r3, [pc, #116]	(289ad0 <_ZN11Application4InitEPN6glitch7IDeviceE+0x128>)
  289a5c:	22e1      	movs	r2, #225
  289a5e:	0092      	lsls	r2, r2, #2
  289a60:	50f0      	str	r0, [r6, r3]
  289a62:	20d4      	movs	r0, #212
  289a64:	1c29      	adds	r1, r5, #0
  289a66:	4698      	mov	r8, r3
  289a68:	0040      	lsls	r0, r0, #1
  289a6a:	2301      	movs	r3, #1
  289a6c:	f7f7 fd58 	bl	281520 <_Z11CustomAllocjPKcii>
  289a70:	1c04      	adds	r4, r0, #0
  289a72:	f0dc fb63 	bl	36613c <_ZN13StringManagerC1Ev>
  289a76:	4b17      	ldr	r3, [pc, #92]	(289ad4 <_ZN11Application4InitEPN6glitch7IDeviceE+0x12c>)
  289a78:	1c39      	adds	r1, r7, #0
  289a7a:	1c30      	adds	r0, r6, #0
  289a7c:	50f4      	str	r4, [r6, r3]
  289a7e:	f7fe f889 	bl	287b94 <_ZN11Application12PostPostInitEPN6glitch7IDeviceE>
  289a82:	f2bf fcb5 	bl	5493f0 <_ZN3vox9VoxEngine12GetVoxEngineEv>
  289a86:	6803      	ldr	r3, [r0, #0]
  289a88:	689b      	ldr	r3, [r3, #8]
  289a8a:	4798      	blx	r3
  289a8c:	4642      	mov	r2, r8
  289a8e:	58b0      	ldr	r0, [r6, r2]
  289a90:	f7fd fcb6 	bl	287400 <_ZN12StateMachine11switchStateI13GSMoviePlayerEEPT_v>
  289a94:	b012      	add	sp, #72
  289a96:	bc04      	pop	{r2}
  289a98:	4690      	mov	r8, r2
  289a9a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  289a9c:	f7fd fece 	bl	28783c <_Z14buildBatchMeshv>
  289aa0:	2000      	movs	r0, #0
  289aa2:	f7f4 ecf0 	blx	27e484 <_stack+0x1fe484>
  289aa6:	46c0      	nop			(mov r8, r8)
  289aa8:	000179bc 	.word	0x000179bc
  289aac:	003ea1cc 	.word	0x003ea1cc
  289ab0:	00000aac 	.word	0x00000aac
  289ab4:	00002518 	.word	0x00002518
  289ab8:	00017998 	.word	0x00017998
  289abc:	bec00000 	.word	0xbec00000
  289ac0:	00001020 	.word	0x00001020
  289ac4:	fff43c5c 	.word	0xfff43c5c
  289ac8:	00000382 	.word	0x00000382
  289acc:	000179e4 	.word	0x000179e4
  289ad0:	000179dc 	.word	0x000179dc
  289ad4:	000179e0 	.word	0x000179e0
