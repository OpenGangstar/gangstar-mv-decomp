/* _ZN4Data10PropAttach4readEP11IStreamBase
 * Data::PropAttach::read(IStreamBase*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65113
 * Address: 0x00305e89  Size: 0x100
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PropAttach
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65113
 * Status: analysis listing
 */

00305e88 <_ZN4Data10PropAttach4readEP11IStreamBase>:
  305e88:	b5f0      	push	{r4, r5, r6, r7, lr}
  305e8a:	4647      	mov	r7, r8
  305e8c:	b480      	push	{r7}
  305e8e:	1d03      	adds	r3, r0, #4
  305e90:	b082      	sub	sp, #8
  305e92:	1c04      	adds	r4, r0, #0
  305e94:	1c0d      	adds	r5, r1, #0
  305e96:	1c08      	adds	r0, r1, #0
  305e98:	1c19      	adds	r1, r3, #0
  305e9a:	4698      	mov	r8, r3
  305e9c:	f7c3 f8e0 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305ea0:	2301      	movs	r3, #1
  305ea2:	9301      	str	r3, [sp, #4]
  305ea4:	af01      	add	r7, sp, #4
  305ea6:	4e35      	ldr	r6, [pc, #212]	(305f7c <_ZN4Data10PropAttach4readEP11IStreamBase+0xf4>)
  305ea8:	783b      	ldrb	r3, [r7, #0]
  305eaa:	447e      	add	r6, pc
  305eac:	2b00      	cmp	r3, #0
  305eae:	d10f      	bne.n	305ed0 <_ZN4Data10PropAttach4readEP11IStreamBase+0x48>
  305eb0:	4643      	mov	r3, r8
  305eb2:	1de2      	adds	r2, r4, #7
  305eb4:	7810      	ldrb	r0, [r2, #0]
  305eb6:	7819      	ldrb	r1, [r3, #0]
  305eb8:	4041      	eors	r1, r0
  305eba:	7019      	strb	r1, [r3, #0]
  305ebc:	7810      	ldrb	r0, [r2, #0]
  305ebe:	4041      	eors	r1, r0
  305ec0:	7011      	strb	r1, [r2, #0]
  305ec2:	7818      	ldrb	r0, [r3, #0]
  305ec4:	3a01      	subs	r2, #1
  305ec6:	4041      	eors	r1, r0
  305ec8:	7019      	strb	r1, [r3, #0]
  305eca:	3301      	adds	r3, #1
  305ecc:	4293      	cmp	r3, r2
  305ece:	d3f1      	bcc.n	305eb4 <_ZN4Data10PropAttach4readEP11IStreamBase+0x2c>
  305ed0:	2308      	movs	r3, #8
  305ed2:	191b      	adds	r3, r3, r4
  305ed4:	1c19      	adds	r1, r3, #0
  305ed6:	1c28      	adds	r0, r5, #0
  305ed8:	4698      	mov	r8, r3
  305eda:	f7c3 f8c1 	bl	2c9060 <_ZN12StreamReader6readAsIiEEvP11IStreamBasePT_>
  305ede:	2301      	movs	r3, #1
  305ee0:	9301      	str	r3, [sp, #4]
  305ee2:	783b      	ldrb	r3, [r7, #0]
  305ee4:	2b00      	cmp	r3, #0
  305ee6:	d110      	bne.n	305f0a <_ZN4Data10PropAttach4readEP11IStreamBase+0x82>
  305ee8:	1c22      	adds	r2, r4, #0
  305eea:	4643      	mov	r3, r8
  305eec:	320b      	adds	r2, #11
  305eee:	7810      	ldrb	r0, [r2, #0]
  305ef0:	7819      	ldrb	r1, [r3, #0]
  305ef2:	4041      	eors	r1, r0
  305ef4:	7019      	strb	r1, [r3, #0]
  305ef6:	7810      	ldrb	r0, [r2, #0]
  305ef8:	4041      	eors	r1, r0
  305efa:	7011      	strb	r1, [r2, #0]
  305efc:	7818      	ldrb	r0, [r3, #0]
  305efe:	3a01      	subs	r2, #1
  305f00:	4041      	eors	r1, r0
  305f02:	7019      	strb	r1, [r3, #0]
  305f04:	3301      	adds	r3, #1
  305f06:	4293      	cmp	r3, r2
  305f08:	d3f1      	bcc.n	305eee <_ZN4Data10PropAttach4readEP11IStreamBase+0x66>
  305f0a:	230c      	movs	r3, #12
  305f0c:	191b      	adds	r3, r3, r4
  305f0e:	1c19      	adds	r1, r3, #0
  305f10:	1c28      	adds	r0, r5, #0
  305f12:	4698      	mov	r8, r3
  305f14:	f7c3 f8ac 	bl	2c9070 <_ZN12StreamReader6readAsIjEEvP11IStreamBasePT_>
  305f18:	2301      	movs	r3, #1
  305f1a:	9301      	str	r3, [sp, #4]
  305f1c:	783b      	ldrb	r3, [r7, #0]
  305f1e:	2b00      	cmp	r3, #0
  305f20:	d110      	bne.n	305f44 <_ZN4Data10PropAttach4readEP11IStreamBase+0xbc>
  305f22:	1c22      	adds	r2, r4, #0
  305f24:	4643      	mov	r3, r8
  305f26:	320f      	adds	r2, #15
  305f28:	7810      	ldrb	r0, [r2, #0]
  305f2a:	7819      	ldrb	r1, [r3, #0]
  305f2c:	4041      	eors	r1, r0
  305f2e:	7019      	strb	r1, [r3, #0]
  305f30:	7810      	ldrb	r0, [r2, #0]
  305f32:	4041      	eors	r1, r0
  305f34:	7011      	strb	r1, [r2, #0]
  305f36:	7818      	ldrb	r0, [r3, #0]
  305f38:	3a01      	subs	r2, #1
  305f3a:	4041      	eors	r1, r0
  305f3c:	7019      	strb	r1, [r3, #0]
  305f3e:	3301      	adds	r3, #1
  305f40:	4293      	cmp	r3, r2
  305f42:	d3f1      	bcc.n	305f28 <_ZN4Data10PropAttach4readEP11IStreamBase+0xa0>
  305f44:	6920      	ldr	r0, [r4, #16]
  305f46:	2800      	cmp	r0, #0
  305f48:	d001      	beq.n	305f4e <_ZN4Data10PropAttach4readEP11IStreamBase+0xc6>
  305f4a:	f77b fa65 	bl	281418 <_ZdaPv>
  305f4e:	68e0      	ldr	r0, [r4, #12]
  305f50:	490b      	ldr	r1, [pc, #44]	(305f80 <_ZN4Data10PropAttach4readEP11IStreamBase+0xf8>)
  305f52:	4a0c      	ldr	r2, [pc, #48]	(305f84 <_ZN4Data10PropAttach4readEP11IStreamBase+0xfc>)
  305f54:	2302      	movs	r3, #2
  305f56:	1871      	adds	r1, r6, r1
  305f58:	3001      	adds	r0, #1
  305f5a:	f77b fae1 	bl	281520 <_Z11CustomAllocjPKcii>
  305f5e:	68e2      	ldr	r2, [r4, #12]
  305f60:	1c01      	adds	r1, r0, #0
  305f62:	6120      	str	r0, [r4, #16]
  305f64:	2300      	movs	r3, #0
  305f66:	1c28      	adds	r0, r5, #0
  305f68:	f77b fc8e 	bl	281888 <_ZN12StreamReader12readStringExEP11IStreamBasePcy>
  305f6c:	6922      	ldr	r2, [r4, #16]
  305f6e:	68e3      	ldr	r3, [r4, #12]
  305f70:	2100      	movs	r1, #0
  305f72:	b002      	add	sp, #8
  305f74:	54d1      	strb	r1, [r2, r3]
  305f76:	bc04      	pop	{r2}
  305f78:	4690      	mov	r8, r2
  305f7a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  305f7c:	0036dcda 	.word	0x0036dcda
  305f80:	fff48c6c 	.word	0xfff48c6c
  305f84:	000008af 	.word	0x000008af
