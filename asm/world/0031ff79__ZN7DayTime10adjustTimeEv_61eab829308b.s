/* _ZN7DayTime10adjustTimeEv
 * DayTime::adjustTime()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53480
 * Address: 0x0031ff79  Size: 0x114
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DayTime
 * Source file candidate: DayTime.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53480
 * Status: analysis listing
 */

0031ff78 <_ZN7DayTime10adjustTimeEv>:
  31ff78:	b5f0      	push	{r4, r5, r6, r7, lr}
  31ff7a:	465f      	mov	r7, fp
  31ff7c:	4656      	mov	r6, sl
  31ff7e:	464d      	mov	r5, r9
  31ff80:	4644      	mov	r4, r8
  31ff82:	b4f0      	push	{r4, r5, r6, r7}
  31ff84:	483c      	ldr	r0, [pc, #240]	(320078 <_ZN7DayTime10adjustTimeEv+0x100>)
  31ff86:	4b3d      	ldr	r3, [pc, #244]	(32007c <_ZN7DayTime10adjustTimeEv+0x104>)
  31ff88:	b08f      	sub	sp, #60
  31ff8a:	4682      	mov	sl, r0
  31ff8c:	44fa      	add	sl, pc
  31ff8e:	4651      	mov	r1, sl
  31ff90:	58cb      	ldr	r3, [r1, r3]
  31ff92:	6818      	ldr	r0, [r3, #0]
  31ff94:	f0c9 faae 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  31ff98:	6803      	ldr	r3, [r0, #0]
  31ff9a:	689d      	ldr	r5, [r3, #8]
  31ff9c:	682b      	ldr	r3, [r5, #0]
  31ff9e:	1c28      	adds	r0, r5, #0
  31ffa0:	6c5b      	ldr	r3, [r3, #68]
  31ffa2:	4798      	blx	r3
  31ffa4:	4a36      	ldr	r2, [pc, #216]	(320080 <_ZN7DayTime10adjustTimeEv+0x108>)
  31ffa6:	2300      	movs	r3, #0
  31ffa8:	9306      	str	r3, [sp, #24]
  31ffaa:	4693      	mov	fp, r2
  31ffac:	9307      	str	r3, [sp, #28]
  31ffae:	9308      	str	r3, [sp, #32]
  31ffb0:	9309      	str	r3, [sp, #36]
  31ffb2:	930a      	str	r3, [sp, #40]
  31ffb4:	930b      	str	r3, [sp, #44]
  31ffb6:	930c      	str	r3, [sp, #48]
  31ffb8:	930d      	str	r3, [sp, #52]
  31ffba:	4653      	mov	r3, sl
  31ffbc:	445b      	add	r3, fp
  31ffbe:	681c      	ldr	r4, [r3, #0]
  31ffc0:	2200      	movs	r2, #0
  31ffc2:	2300      	movs	r3, #0
  31ffc4:	2130      	movs	r1, #48
  31ffc6:	9202      	str	r2, [sp, #8]
  31ffc8:	9303      	str	r3, [sp, #12]
  31ffca:	1c06      	adds	r6, r0, #0
  31ffcc:	1909      	adds	r1, r1, r4
  31ffce:	a806      	add	r0, sp, #24
  31ffd0:	4680      	mov	r8, r0
  31ffd2:	9405      	str	r4, [sp, #20]
  31ffd4:	4689      	mov	r9, r1
  31ffd6:	1c07      	adds	r7, r0, #0
  31ffd8:	682b      	ldr	r3, [r5, #0]
  31ffda:	6821      	ldr	r1, [r4, #0]
  31ffdc:	1c28      	adds	r0, r5, #0
  31ffde:	6b9b      	ldr	r3, [r3, #56]
  31ffe0:	4798      	blx	r3
  31ffe2:	6833      	ldr	r3, [r6, #0]
  31ffe4:	1c01      	adds	r1, r0, #0
  31ffe6:	1c30      	adds	r0, r6, #0
  31ffe8:	6a9b      	ldr	r3, [r3, #40]
  31ffea:	4798      	blx	r3
  31ffec:	9a02      	ldr	r2, [sp, #8]
  31ffee:	9b03      	ldr	r3, [sp, #12]
  31fff0:	9000      	str	r0, [sp, #0]
  31fff2:	17c0      	asrs	r0, r0, #31
  31fff4:	9001      	str	r0, [sp, #4]
  31fff6:	9800      	ldr	r0, [sp, #0]
  31fff8:	9901      	ldr	r1, [sp, #4]
  31fffa:	340c      	adds	r4, #12
  31fffc:	1812      	adds	r2, r2, r0
  31fffe:	414b      	adcs	r3, r1
  320000:	c703      	stmia	r7!, {r0, r1}
  320002:	9202      	str	r2, [sp, #8]
  320004:	9303      	str	r3, [sp, #12]
  320006:	454c      	cmp	r4, r9
  320008:	d1e6      	bne.n	31ffd8 <_ZN7DayTime10adjustTimeEv+0x60>
  32000a:	4b1e      	ldr	r3, [pc, #120]	(320084 <_ZN7DayTime10adjustTimeEv+0x10c>)
  32000c:	4650      	mov	r0, sl
  32000e:	491e      	ldr	r1, [pc, #120]	(320088 <_ZN7DayTime10adjustTimeEv+0x110>)
  320010:	58c3      	ldr	r3, [r0, r3]
  320012:	4646      	mov	r6, r8
  320014:	6818      	ldr	r0, [r3, #0]
  320016:	f75f e8ba 	blx	27f18c <_stack+0x1ff18c>
  32001a:	f75e ecf8 	blx	27ea0c <_stack+0x1fea0c>
  32001e:	4b15      	ldr	r3, [pc, #84]	(320074 <_ZN7DayTime10adjustTimeEv+0xfc>)
  320020:	4a13      	ldr	r2, [pc, #76]	(320070 <_ZN7DayTime10adjustTimeEv+0xf8>)
  320022:	f75e eaf0 	blx	27e604 <_stack+0x1fe604>
  320026:	4651      	mov	r1, sl
  320028:	4459      	add	r1, fp
  32002a:	9f05      	ldr	r7, [sp, #20]
  32002c:	680c      	ldr	r4, [r1, #0]
  32002e:	1c15      	adds	r5, r2, #0
  320030:	3734      	adds	r7, #52
  320032:	3404      	adds	r4, #4
  320034:	46b8      	mov	r8, r7
  320036:	6823      	ldr	r3, [r4, #0]
  320038:	601d      	str	r5, [r3, #0]
  32003a:	ce03      	ldmia	r6!, {r0, r1}
  32003c:	4b0d      	ldr	r3, [pc, #52]	(320074 <_ZN7DayTime10adjustTimeEv+0xfc>)
  32003e:	4a0c      	ldr	r2, [pc, #48]	(320070 <_ZN7DayTime10adjustTimeEv+0xf8>)
  320040:	f75e eea0 	blx	27ed84 <_stack+0x1fed84>
  320044:	9a02      	ldr	r2, [sp, #8]
  320046:	9b03      	ldr	r3, [sp, #12]
  320048:	f75e eadc 	blx	27e604 <_stack+0x1fe604>
  32004c:	6867      	ldr	r7, [r4, #4]
  32004e:	6038      	str	r0, [r7, #0]
  320050:	6863      	ldr	r3, [r4, #4]
  320052:	340c      	adds	r4, #12
  320054:	681b      	ldr	r3, [r3, #0]
  320056:	18ed      	adds	r5, r5, r3
  320058:	4544      	cmp	r4, r8
  32005a:	d1ec      	bne.n	320036 <_ZN7DayTime10adjustTimeEv+0xbe>
  32005c:	b00f      	add	sp, #60
  32005e:	bc3c      	pop	{r2, r3, r4, r5}
  320060:	4690      	mov	r8, r2
  320062:	4699      	mov	r9, r3
  320064:	46a2      	mov	sl, r4
  320066:	46ab      	mov	fp, r5
  320068:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32006a:	46c0      	nop			(mov r8, r8)
  32006c:	46c0      	nop			(mov r8, r8)
  32006e:	46c0      	nop			(mov r8, r8)
  320070:	05265c00 	.word	0x05265c00
  320074:	00000000 	.word	0x00000000
  320078:	00353bf8 	.word	0x00353bf8
  32007c:	00000bfc 	.word	0x00000bfc
  320080:	000033cc 	.word	0x000033cc
  320084:	000005dc 	.word	0x000005dc
  320088:	4a5bba00 	.word	0x4a5bba00
