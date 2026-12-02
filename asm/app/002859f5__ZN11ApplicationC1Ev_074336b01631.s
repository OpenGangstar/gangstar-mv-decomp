/* _ZN11ApplicationC1Ev
 * Application::Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55597
 * Address: 0x002859f5  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55597
 * Status: analysis listing
 */

002859f4 <_ZN11ApplicationC1Ev>:
  2859f4:	b570      	push	{r4, r5, r6, lr}
  2859f6:	2100      	movs	r1, #0
  2859f8:	4d25      	ldr	r5, [pc, #148]	(285a90 <_ZN11ApplicationC1Ev+0x9c>)
  2859fa:	1c04      	adds	r4, r0, #0
  2859fc:	f28f ff0e 	bl	51581c <_ZN3glf3AppC2ENS0_12CreationFlagE>
  285a00:	4b24      	ldr	r3, [pc, #144]	(285a94 <_ZN11ApplicationC1Ev+0xa0>)
  285a02:	447d      	add	r5, pc
  285a04:	4924      	ldr	r1, [pc, #144]	(285a98 <_ZN11ApplicationC1Ev+0xa4>)
  285a06:	58eb      	ldr	r3, [r5, r3]
  285a08:	1c20      	adds	r0, r4, #0
  285a0a:	1c1a      	adds	r2, r3, #0
  285a0c:	3208      	adds	r2, #8
  285a0e:	6022      	str	r2, [r4, #0]
  285a10:	4a22      	ldr	r2, [pc, #136]	(285a9c <_ZN11ApplicationC1Ev+0xa8>)
  285a12:	3360      	adds	r3, #96
  285a14:	50a3      	str	r3, [r4, r2]
  285a16:	1862      	adds	r2, r4, r1
  285a18:	5062      	str	r2, [r4, r1]
  285a1a:	3104      	adds	r1, #4
  285a1c:	5062      	str	r2, [r4, r1]
  285a1e:	3104      	adds	r1, #4
  285a20:	1862      	adds	r2, r4, r1
  285a22:	5062      	str	r2, [r4, r1]
  285a24:	3104      	adds	r1, #4
  285a26:	5062      	str	r2, [r4, r1]
  285a28:	3104      	adds	r1, #4
  285a2a:	1862      	adds	r2, r4, r1
  285a2c:	5062      	str	r2, [r4, r1]
  285a2e:	3104      	adds	r1, #4
  285a30:	5062      	str	r2, [r4, r1]
  285a32:	3104      	adds	r1, #4
  285a34:	1862      	adds	r2, r4, r1
  285a36:	5062      	str	r2, [r4, r1]
  285a38:	3104      	adds	r1, #4
  285a3a:	5062      	str	r2, [r4, r1]
  285a3c:	4a18      	ldr	r2, [pc, #96]	(285aa0 <_ZN11ApplicationC1Ev+0xac>)
  285a3e:	2300      	movs	r3, #0
  285a40:	2100      	movs	r1, #0
  285a42:	50a3      	str	r3, [r4, r2]
  285a44:	3204      	adds	r2, #4
  285a46:	50a3      	str	r3, [r4, r2]
  285a48:	3204      	adds	r2, #4
  285a4a:	50a3      	str	r3, [r4, r2]
  285a4c:	3204      	adds	r2, #4
  285a4e:	50a3      	str	r3, [r4, r2]
  285a50:	3204      	adds	r2, #4
  285a52:	50a3      	str	r3, [r4, r2]
  285a54:	3208      	adds	r2, #8
  285a56:	50a3      	str	r3, [r4, r2]
  285a58:	3204      	adds	r2, #4
  285a5a:	54a3      	strb	r3, [r4, r2]
  285a5c:	3210      	adds	r2, #16
  285a5e:	50a1      	str	r1, [r4, r2]
  285a60:	3204      	adds	r2, #4
  285a62:	50a3      	str	r3, [r4, r2]
  285a64:	22bd      	movs	r2, #189
  285a66:	0252      	lsls	r2, r2, #9
  285a68:	54a3      	strb	r3, [r4, r2]
  285a6a:	4a0e      	ldr	r2, [pc, #56]	(285aa4 <_ZN11ApplicationC1Ev+0xb0>)
  285a6c:	2101      	movs	r1, #1
  285a6e:	54a1      	strb	r1, [r4, r2]
  285a70:	3203      	adds	r2, #3
  285a72:	50a3      	str	r3, [r4, r2]
  285a74:	3204      	adds	r2, #4
  285a76:	54a3      	strb	r3, [r4, r2]
  285a78:	4a0b      	ldr	r2, [pc, #44]	(285aa8 <_ZN11ApplicationC1Ev+0xb4>)
  285a7a:	58aa      	ldr	r2, [r5, r2]
  285a7c:	6014      	str	r4, [r2, #0]
  285a7e:	4a0b      	ldr	r2, [pc, #44]	(285aac <_ZN11ApplicationC1Ev+0xb8>)
  285a80:	54a3      	strb	r3, [r4, r2]
  285a82:	320a      	adds	r2, #10
  285a84:	50a3      	str	r3, [r4, r2]
  285a86:	4a0a      	ldr	r2, [pc, #40]	(285ab0 <_ZN11ApplicationC1Ev+0xbc>)
  285a88:	58aa      	ldr	r2, [r5, r2]
  285a8a:	7013      	strb	r3, [r2, #0]
  285a8c:	bd70      	pop	{r4, r5, r6, pc}
  285a8e:	46c0      	nop			(mov r8, r8)
  285a90:	003ee182 	.word	0x003ee182
  285a94:	00000ab0 	.word	0x00000ab0
  285a98:	0001799c 	.word	0x0001799c
  285a9c:	00017998 	.word	0x00017998
  285aa0:	000179cc 	.word	0x000179cc
  285aa4:	00017a01 	.word	0x00017a01
  285aa8:	000014f4 	.word	0x000014f4
  285aac:	00017a02 	.word	0x00017a02
  285ab0:	000025e0 	.word	0x000025e0
