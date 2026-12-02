/* _ZN11ApplicationC2Ev
 * Application::Application()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60411
 * Address: 0x00285ab5  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60411
 * Status: analysis listing
 */

00285ab4 <_ZN11ApplicationC2Ev>:
  285ab4:	b570      	push	{r4, r5, r6, lr}
  285ab6:	2100      	movs	r1, #0
  285ab8:	4d25      	ldr	r5, [pc, #148]	(285b50 <_ZN11ApplicationC2Ev+0x9c>)
  285aba:	1c04      	adds	r4, r0, #0
  285abc:	f28f feae 	bl	51581c <_ZN3glf3AppC2ENS0_12CreationFlagE>
  285ac0:	4b24      	ldr	r3, [pc, #144]	(285b54 <_ZN11ApplicationC2Ev+0xa0>)
  285ac2:	447d      	add	r5, pc
  285ac4:	4924      	ldr	r1, [pc, #144]	(285b58 <_ZN11ApplicationC2Ev+0xa4>)
  285ac6:	58eb      	ldr	r3, [r5, r3]
  285ac8:	1c20      	adds	r0, r4, #0
  285aca:	1c1a      	adds	r2, r3, #0
  285acc:	3208      	adds	r2, #8
  285ace:	6022      	str	r2, [r4, #0]
  285ad0:	4a22      	ldr	r2, [pc, #136]	(285b5c <_ZN11ApplicationC2Ev+0xa8>)
  285ad2:	3360      	adds	r3, #96
  285ad4:	50a3      	str	r3, [r4, r2]
  285ad6:	1862      	adds	r2, r4, r1
  285ad8:	5062      	str	r2, [r4, r1]
  285ada:	3104      	adds	r1, #4
  285adc:	5062      	str	r2, [r4, r1]
  285ade:	3104      	adds	r1, #4
  285ae0:	1862      	adds	r2, r4, r1
  285ae2:	5062      	str	r2, [r4, r1]
  285ae4:	3104      	adds	r1, #4
  285ae6:	5062      	str	r2, [r4, r1]
  285ae8:	3104      	adds	r1, #4
  285aea:	1862      	adds	r2, r4, r1
  285aec:	5062      	str	r2, [r4, r1]
  285aee:	3104      	adds	r1, #4
  285af0:	5062      	str	r2, [r4, r1]
  285af2:	3104      	adds	r1, #4
  285af4:	1862      	adds	r2, r4, r1
  285af6:	5062      	str	r2, [r4, r1]
  285af8:	3104      	adds	r1, #4
  285afa:	5062      	str	r2, [r4, r1]
  285afc:	4a18      	ldr	r2, [pc, #96]	(285b60 <_ZN11ApplicationC2Ev+0xac>)
  285afe:	2300      	movs	r3, #0
  285b00:	2100      	movs	r1, #0
  285b02:	50a3      	str	r3, [r4, r2]
  285b04:	3204      	adds	r2, #4
  285b06:	50a3      	str	r3, [r4, r2]
  285b08:	3204      	adds	r2, #4
  285b0a:	50a3      	str	r3, [r4, r2]
  285b0c:	3204      	adds	r2, #4
  285b0e:	50a3      	str	r3, [r4, r2]
  285b10:	3204      	adds	r2, #4
  285b12:	50a3      	str	r3, [r4, r2]
  285b14:	3208      	adds	r2, #8
  285b16:	50a3      	str	r3, [r4, r2]
  285b18:	3204      	adds	r2, #4
  285b1a:	54a3      	strb	r3, [r4, r2]
  285b1c:	3210      	adds	r2, #16
  285b1e:	50a1      	str	r1, [r4, r2]
  285b20:	3204      	adds	r2, #4
  285b22:	50a3      	str	r3, [r4, r2]
  285b24:	22bd      	movs	r2, #189
  285b26:	0252      	lsls	r2, r2, #9
  285b28:	54a3      	strb	r3, [r4, r2]
  285b2a:	4a0e      	ldr	r2, [pc, #56]	(285b64 <_ZN11ApplicationC2Ev+0xb0>)
  285b2c:	2101      	movs	r1, #1
  285b2e:	54a1      	strb	r1, [r4, r2]
  285b30:	3203      	adds	r2, #3
  285b32:	50a3      	str	r3, [r4, r2]
  285b34:	3204      	adds	r2, #4
  285b36:	54a3      	strb	r3, [r4, r2]
  285b38:	4a0b      	ldr	r2, [pc, #44]	(285b68 <_ZN11ApplicationC2Ev+0xb4>)
  285b3a:	58aa      	ldr	r2, [r5, r2]
  285b3c:	6014      	str	r4, [r2, #0]
  285b3e:	4a0b      	ldr	r2, [pc, #44]	(285b6c <_ZN11ApplicationC2Ev+0xb8>)
  285b40:	54a3      	strb	r3, [r4, r2]
  285b42:	320a      	adds	r2, #10
  285b44:	50a3      	str	r3, [r4, r2]
  285b46:	4a0a      	ldr	r2, [pc, #40]	(285b70 <_ZN11ApplicationC2Ev+0xbc>)
  285b48:	58aa      	ldr	r2, [r5, r2]
  285b4a:	7013      	strb	r3, [r2, #0]
  285b4c:	bd70      	pop	{r4, r5, r6, pc}
  285b4e:	46c0      	nop			(mov r8, r8)
  285b50:	003ee0c2 	.word	0x003ee0c2
  285b54:	00000ab0 	.word	0x00000ab0
  285b58:	0001799c 	.word	0x0001799c
  285b5c:	00017998 	.word	0x00017998
  285b60:	000179cc 	.word	0x000179cc
  285b64:	00017a01 	.word	0x00017a01
  285b68:	000014f4 	.word	0x000014f4
  285b6c:	00017a02 	.word	0x00017a02
  285b70:	000025e0 	.word	0x000025e0
