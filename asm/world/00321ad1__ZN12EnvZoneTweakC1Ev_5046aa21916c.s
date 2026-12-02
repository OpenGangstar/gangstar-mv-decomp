/* _ZN12EnvZoneTweakC1Ev
 * EnvZoneTweak::EnvZoneTweak()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68603
 * Address: 0x00321ad1  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:EnvZoneTweak
 * Source file candidate: EnvZone.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68603
 * Status: analysis listing
 */

00321ad0 <_ZN12EnvZoneTweakC1Ev>:
  321ad0:	b5f0      	push	{r4, r5, r6, r7, lr}
  321ad2:	4657      	mov	r7, sl
  321ad4:	464e      	mov	r6, r9
  321ad6:	4645      	mov	r5, r8
  321ad8:	b4e0      	push	{r5, r6, r7}
  321ada:	4c45      	ldr	r4, [pc, #276]	(321bf0 <_ZN12EnvZoneTweakC1Ev+0x120>)
  321adc:	4b45      	ldr	r3, [pc, #276]	(321bf4 <_ZN12EnvZoneTweakC1Ev+0x124>)
  321ade:	b09e      	sub	sp, #120
  321ae0:	447c      	add	r4, pc
  321ae2:	58e6      	ldr	r6, [r4, r3]
  321ae4:	1c05      	adds	r5, r0, #0
  321ae6:	af0f      	add	r7, sp, #60
  321ae8:	6833      	ldr	r3, [r6, #0]
  321aea:	931d      	str	r3, [sp, #116]
  321aec:	f760 fc8c 	bl	282408 <_ZN11Application11GetInstanceEv>
  321af0:	4b41      	ldr	r3, [pc, #260]	(321bf8 <_ZN12EnvZoneTweakC1Ev+0x128>)
  321af2:	58c1      	ldr	r1, [r0, r3]
  321af4:	1c28      	adds	r0, r5, #0
  321af6:	f768 fbc5 	bl	28a284 <_ZN6glitch8debugger10CTweakableC2EPNS_7IDeviceE>
  321afa:	4b40      	ldr	r3, [pc, #256]	(321bfc <_ZN12EnvZoneTweakC1Ev+0x12c>)
  321afc:	4940      	ldr	r1, [pc, #256]	(321c00 <_ZN12EnvZoneTweakC1Ev+0x130>)
  321afe:	1c28      	adds	r0, r5, #0
  321b00:	58e3      	ldr	r3, [r4, r3]
  321b02:	1861      	adds	r1, r4, r1
  321b04:	1dca      	adds	r2, r1, #7
  321b06:	3308      	adds	r3, #8
  321b08:	602b      	str	r3, [r5, #0]
  321b0a:	3054      	adds	r0, #84
  321b0c:	f768 ffbe 	bl	28aa8c <_ZNSs9_M_assignEPKcS0_>
  321b10:	493c      	ldr	r1, [pc, #240]	(321c04 <_ZN12EnvZoneTweakC1Ev+0x134>)
  321b12:	1c28      	adds	r0, r5, #0
  321b14:	1861      	adds	r1, r4, r1
  321b16:	9100      	str	r1, [sp, #0]
  321b18:	f768 fb86 	bl	28a228 <_ZN6glitch8debugger10CTweakable20registerVariableNameEPKc>
  321b1c:	1d2b      	adds	r3, r5, #4
  321b1e:	1c18      	adds	r0, r3, #0
  321b20:	4669      	mov	r1, sp
  321b22:	4698      	mov	r8, r3
  321b24:	f768 fc30 	bl	28a388 <_ZNSt3mapISsN6glitch8debugger10CTweakable8SMappingESt4lessISsESaISt4pairIKSsS3_EEEixIPKcEERS3_RKT_>
  321b28:	4b37      	ldr	r3, [pc, #220]	(321c08 <_ZN12EnvZoneTweakC1Ev+0x138>)
  321b2a:	4681      	mov	r9, r0
  321b2c:	2100      	movs	r1, #0
  321b2e:	58e2      	ldr	r2, [r4, r3]
  321b30:	1c38      	adds	r0, r7, #0
  321b32:	f768 fc0d 	bl	28a350 <_ZN6glitch8debugger10CTweakable8SMappingC1ENS_2io16E_ATTRIBUTE_TYPEEPv>
  321b36:	1c39      	adds	r1, r7, #0
  321b38:	4648      	mov	r0, r9
  321b3a:	f768 fffb 	bl	28ab34 <_ZN6glitch8debugger10CTweakable8SMappingaSERKS2_>
  321b3e:	a817      	add	r0, sp, #92
  321b40:	f762 f852 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  321b44:	a811      	add	r0, sp, #68
  321b46:	f762 f84f 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  321b4a:	4b30      	ldr	r3, [pc, #192]	(321c0c <_ZN12EnvZoneTweakC1Ev+0x13c>)
  321b4c:	4930      	ldr	r1, [pc, #192]	(321c10 <_ZN12EnvZoneTweakC1Ev+0x140>)
  321b4e:	1c28      	adds	r0, r5, #0
  321b50:	58e2      	ldr	r2, [r4, r3]
  321b52:	1861      	adds	r1, r4, r1
  321b54:	f769 f814 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  321b58:	4b2e      	ldr	r3, [pc, #184]	(321c14 <_ZN12EnvZoneTweakC1Ev+0x144>)
  321b5a:	492f      	ldr	r1, [pc, #188]	(321c18 <_ZN12EnvZoneTweakC1Ev+0x148>)
  321b5c:	1c28      	adds	r0, r5, #0
  321b5e:	58e2      	ldr	r2, [r4, r3]
  321b60:	1861      	adds	r1, r4, r1
  321b62:	f769 f80d 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  321b66:	492d      	ldr	r1, [pc, #180]	(321c1c <_ZN12EnvZoneTweakC1Ev+0x14c>)
  321b68:	1c28      	adds	r0, r5, #0
  321b6a:	af01      	add	r7, sp, #4
  321b6c:	1861      	adds	r1, r4, r1
  321b6e:	9100      	str	r1, [sp, #0]
  321b70:	f768 fb5a 	bl	28a228 <_ZN6glitch8debugger10CTweakable20registerVariableNameEPKc>
  321b74:	4640      	mov	r0, r8
  321b76:	4669      	mov	r1, sp
  321b78:	f768 fc06 	bl	28a388 <_ZNSt3mapISsN6glitch8debugger10CTweakable8SMappingESt4lessISsESaISt4pairIKSsS3_EEEixIPKcEERS3_RKT_>
  321b7c:	4b28      	ldr	r3, [pc, #160]	(321c20 <_ZN12EnvZoneTweakC1Ev+0x150>)
  321b7e:	4680      	mov	r8, r0
  321b80:	2103      	movs	r1, #3
  321b82:	58e2      	ldr	r2, [r4, r3]
  321b84:	1c38      	adds	r0, r7, #0
  321b86:	f768 fbe3 	bl	28a350 <_ZN6glitch8debugger10CTweakable8SMappingC1ENS_2io16E_ATTRIBUTE_TYPEEPv>
  321b8a:	1c39      	adds	r1, r7, #0
  321b8c:	4640      	mov	r0, r8
  321b8e:	f768 ffd1 	bl	28ab34 <_ZN6glitch8debugger10CTweakable8SMappingaSERKS2_>
  321b92:	a809      	add	r0, sp, #36
  321b94:	f762 f828 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  321b98:	a803      	add	r0, sp, #12
  321b9a:	f762 f825 	bl	283be8 <_ZN9stlp_priv12_String_baseIcSaIcEE19_M_deallocate_blockEv>
  321b9e:	4b21      	ldr	r3, [pc, #132]	(321c24 <_ZN12EnvZoneTweakC1Ev+0x154>)
  321ba0:	4921      	ldr	r1, [pc, #132]	(321c28 <_ZN12EnvZoneTweakC1Ev+0x158>)
  321ba2:	1c28      	adds	r0, r5, #0
  321ba4:	58e2      	ldr	r2, [r4, r3]
  321ba6:	1861      	adds	r1, r4, r1
  321ba8:	f768 ffea 	bl	28ab80 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRf>
  321bac:	4b1f      	ldr	r3, [pc, #124]	(321c2c <_ZN12EnvZoneTweakC1Ev+0x15c>)
  321bae:	4920      	ldr	r1, [pc, #128]	(321c30 <_ZN12EnvZoneTweakC1Ev+0x160>)
  321bb0:	1c28      	adds	r0, r5, #0
  321bb2:	58e2      	ldr	r2, [r4, r3]
  321bb4:	1861      	adds	r1, r4, r1
  321bb6:	f7ff ff1f 	bl	3219f8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  321bba:	4b1e      	ldr	r3, [pc, #120]	(321c34 <_ZN12EnvZoneTweakC1Ev+0x164>)
  321bbc:	491e      	ldr	r1, [pc, #120]	(321c38 <_ZN12EnvZoneTweakC1Ev+0x168>)
  321bbe:	1c28      	adds	r0, r5, #0
  321bc0:	58e2      	ldr	r2, [r4, r3]
  321bc2:	1861      	adds	r1, r4, r1
  321bc4:	f7ff ff18 	bl	3219f8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  321bc8:	4b1c      	ldr	r3, [pc, #112]	(321c3c <_ZN12EnvZoneTweakC1Ev+0x16c>)
  321bca:	491d      	ldr	r1, [pc, #116]	(321c40 <_ZN12EnvZoneTweakC1Ev+0x170>)
  321bcc:	1c28      	adds	r0, r5, #0
  321bce:	58e2      	ldr	r2, [r4, r3]
  321bd0:	1861      	adds	r1, r4, r1
  321bd2:	f7ff ff11 	bl	3219f8 <_ZN6glitch8debugger10CTweakable16registerVariableEPKcRNS_5video6SColorE>
  321bd6:	9a1d      	ldr	r2, [sp, #116]
  321bd8:	6833      	ldr	r3, [r6, #0]
  321bda:	1c28      	adds	r0, r5, #0
  321bdc:	429a      	cmp	r2, r3
  321bde:	d105      	bne.n	321bec <_ZN12EnvZoneTweakC1Ev+0x11c>
  321be0:	b01e      	add	sp, #120
  321be2:	bc1c      	pop	{r2, r3, r4}
  321be4:	4690      	mov	r8, r2
  321be6:	4699      	mov	r9, r3
  321be8:	46a2      	mov	sl, r4
  321bea:	bdf0      	pop	{r4, r5, r6, r7, pc}
  321bec:	f75c ee30 	blx	27e850 <_stack+0x1fe850>
  321bf0:	003520a4 	.word	0x003520a4
  321bf4:	00002ec8 	.word	0x00002ec8
  321bf8:	000179bc 	.word	0x000179bc
  321bfc:	000026d4 	.word	0x000026d4
  321c00:	fff49d70 	.word	0xfff49d70
  321c04:	fff49d78 	.word	0xfff49d78
  321c08:	00000da0 	.word	0x00000da0
  321c0c:	000023e0 	.word	0x000023e0
  321c10:	fff49d8c 	.word	0xfff49d8c
  321c14:	00002b74 	.word	0x00002b74
  321c18:	fff49d98 	.word	0xfff49d98
  321c1c:	fff49da4 	.word	0xfff49da4
  321c20:	00002820 	.word	0x00002820
  321c24:	0000273c 	.word	0x0000273c
  321c28:	fff49db4 	.word	0xfff49db4
  321c2c:	0000355c 	.word	0x0000355c
  321c30:	fff573c0 	.word	0xfff573c0
  321c34:	00001e04 	.word	0x00001e04
  321c38:	fff49dc4 	.word	0xfff49dc4
  321c3c:	00002ae0 	.word	0x00002ae0
  321c40:	fff49dcc 	.word	0xfff49dcc
