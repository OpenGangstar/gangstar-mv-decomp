/* _ZN3Car10spinWheelsEf
 * Car::spinWheels(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49438
 * Address: 0x00339b49  Size: 0x524
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49438
 * Status: analysis listing
 */

00339b48 <_ZN3Car10spinWheelsEf>:
  339b48:	b5f0      	push	{r4, r5, r6, r7, lr}
  339b4a:	465f      	mov	r7, fp
  339b4c:	4656      	mov	r6, sl
  339b4e:	464d      	mov	r5, r9
  339b50:	4644      	mov	r4, r8
  339b52:	b4f0      	push	{r4, r5, r6, r7}
  339b54:	4afd      	ldr	r2, [pc, #1012]	(339f4c <_ZN3Car10spinWheelsEf+0x404>)
  339b56:	b0a7      	sub	sp, #156
  339b58:	239a      	movs	r3, #154
  339b5a:	447a      	add	r2, pc
  339b5c:	9202      	str	r2, [sp, #8]
  339b5e:	9103      	str	r1, [sp, #12]
  339b60:	005b      	lsls	r3, r3, #1
  339b62:	58c1      	ldr	r1, [r0, r3]
  339b64:	239c      	movs	r3, #156
  339b66:	005b      	lsls	r3, r3, #1
  339b68:	58c6      	ldr	r6, [r0, r3]
  339b6a:	239e      	movs	r3, #158
  339b6c:	005b      	lsls	r3, r3, #1
  339b6e:	58c7      	ldr	r7, [r0, r3]
  339b70:	1c04      	adds	r4, r0, #0
  339b72:	1c08      	adds	r0, r1, #0
  339b74:	f745 eb0a 	blx	27f18c <_stack+0x1ff18c>
  339b78:	4680      	mov	r8, r0
  339b7a:	1c31      	adds	r1, r6, #0
  339b7c:	1c30      	adds	r0, r6, #0
  339b7e:	f745 eb06 	blx	27f18c <_stack+0x1ff18c>
  339b82:	1c01      	adds	r1, r0, #0
  339b84:	4640      	mov	r0, r8
  339b86:	f745 ea2a 	blx	27efdc <_stack+0x1fefdc>
  339b8a:	1c39      	adds	r1, r7, #0
  339b8c:	1c06      	adds	r6, r0, #0
  339b8e:	1c38      	adds	r0, r7, #0
  339b90:	f745 eafc 	blx	27f18c <_stack+0x1ff18c>
  339b94:	1c01      	adds	r1, r0, #0
  339b96:	1c30      	adds	r0, r6, #0
  339b98:	f745 ea20 	blx	27efdc <_stack+0x1fefdc>
  339b9c:	25a1      	movs	r5, #161
  339b9e:	4680      	mov	r8, r0
  339ba0:	00ad      	lsls	r5, r5, #2
  339ba2:	5960      	ldr	r0, [r4, r5]
  339ba4:	4641      	mov	r1, r8
  339ba6:	f745 ea1a 	blx	27efdc <_stack+0x1fefdc>
  339baa:	2394      	movs	r3, #148
  339bac:	005b      	lsls	r3, r3, #1
  339bae:	58e1      	ldr	r1, [r4, r3]
  339bb0:	2396      	movs	r3, #150
  339bb2:	005b      	lsls	r3, r3, #1
  339bb4:	58e6      	ldr	r6, [r4, r3]
  339bb6:	2398      	movs	r3, #152
  339bb8:	005b      	lsls	r3, r3, #1
  339bba:	5160      	str	r0, [r4, r5]
  339bbc:	1c08      	adds	r0, r1, #0
  339bbe:	58e7      	ldr	r7, [r4, r3]
  339bc0:	f745 eae4 	blx	27f18c <_stack+0x1ff18c>
  339bc4:	1c31      	adds	r1, r6, #0
  339bc6:	4682      	mov	sl, r0
  339bc8:	1c30      	adds	r0, r6, #0
  339bca:	f745 eae0 	blx	27f18c <_stack+0x1ff18c>
  339bce:	1c01      	adds	r1, r0, #0
  339bd0:	4650      	mov	r0, sl
  339bd2:	f745 ea04 	blx	27efdc <_stack+0x1fefdc>
  339bd6:	1c39      	adds	r1, r7, #0
  339bd8:	1c06      	adds	r6, r0, #0
  339bda:	1c38      	adds	r0, r7, #0
  339bdc:	f745 ead6 	blx	27f18c <_stack+0x1ff18c>
  339be0:	1c01      	adds	r1, r0, #0
  339be2:	1c30      	adds	r0, r6, #0
  339be4:	f745 e9fa 	blx	27efdc <_stack+0x1fefdc>
  339be8:	1c01      	adds	r1, r0, #0
  339bea:	4640      	mov	r0, r8
  339bec:	f744 ee5a 	blx	27e8a4 <_stack+0x1fe8a4>
  339bf0:	25a2      	movs	r5, #162
  339bf2:	00ad      	lsls	r5, r5, #2
  339bf4:	1c01      	adds	r1, r0, #0
  339bf6:	5960      	ldr	r0, [r4, r5]
  339bf8:	f745 e9f0 	blx	27efdc <_stack+0x1fefdc>
  339bfc:	2300      	movs	r3, #0
  339bfe:	5160      	str	r0, [r4, r5]
  339c00:	ad23      	add	r5, sp, #140
  339c02:	9323      	str	r3, [sp, #140]
  339c04:	606b      	str	r3, [r5, #4]
  339c06:	60ab      	str	r3, [r5, #8]
  339c08:	2688      	movs	r6, #136
  339c0a:	59a2      	ldr	r2, [r4, r6]
  339c0c:	2390      	movs	r3, #144
  339c0e:	58d0      	ldr	r0, [r2, r3]
  339c10:	2398      	movs	r3, #152
  339c12:	6802      	ldr	r2, [r0, #0]
  339c14:	58d3      	ldr	r3, [r2, r3]
  339c16:	4798      	blx	r3
  339c18:	1c29      	adds	r1, r5, #0
  339c1a:	f76b ff69 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  339c1e:	9823      	ldr	r0, [sp, #140]
  339c20:	49cb      	ldr	r1, [pc, #812]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339c22:	f745 eab4 	blx	27f18c <_stack+0x1ff18c>
  339c26:	49ca      	ldr	r1, [pc, #808]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339c28:	9023      	str	r0, [sp, #140]
  339c2a:	6868      	ldr	r0, [r5, #4]
  339c2c:	f745 eaae 	blx	27f18c <_stack+0x1ff18c>
  339c30:	49c7      	ldr	r1, [pc, #796]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339c32:	6068      	str	r0, [r5, #4]
  339c34:	68a8      	ldr	r0, [r5, #8]
  339c36:	f745 eaaa 	blx	27f18c <_stack+0x1ff18c>
  339c3a:	60a8      	str	r0, [r5, #8]
  339c3c:	59a3      	ldr	r3, [r4, r6]
  339c3e:	3390      	adds	r3, #144
  339c40:	681f      	ldr	r7, [r3, #0]
  339c42:	4698      	mov	r8, r3
  339c44:	239c      	movs	r3, #156
  339c46:	683a      	ldr	r2, [r7, #0]
  339c48:	58d3      	ldr	r3, [r2, r3]
  339c4a:	9301      	str	r3, [sp, #4]
  339c4c:	6e63      	ldr	r3, [r4, #100]
  339c4e:	2b03      	cmp	r3, #3
  339c50:	d100      	bne.n	339c54 <_ZN3Car10spinWheelsEf+0x10c>
  339c52:	e204      	b.n	33a05e <_ZN3Car10spinWheelsEf+0x516>
  339c54:	4abf      	ldr	r2, [pc, #764]	(339f54 <_ZN3Car10spinWheelsEf+0x40c>)
  339c56:	4693      	mov	fp, r2
  339c58:	2394      	movs	r3, #148
  339c5a:	009b      	lsls	r3, r3, #2
  339c5c:	58e6      	ldr	r6, [r4, r3]
  339c5e:	4643      	mov	r3, r8
  339c60:	68d8      	ldr	r0, [r3, #12]
  339c62:	49bd      	ldr	r1, [pc, #756]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339c64:	f745 ea26 	blx	27f0b4 <_stack+0x1ff0b4>
  339c68:	4642      	mov	r2, r8
  339c6a:	4682      	mov	sl, r0
  339c6c:	49ba      	ldr	r1, [pc, #744]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339c6e:	6910      	ldr	r0, [r2, #16]
  339c70:	f745 ea20 	blx	27f0b4 <_stack+0x1ff0b4>
  339c74:	6cb3      	ldr	r3, [r6, #72]
  339c76:	6af1      	ldr	r1, [r6, #44]
  339c78:	4680      	mov	r8, r0
  339c7a:	4650      	mov	r0, sl
  339c7c:	4699      	mov	r9, r3
  339c7e:	f744 ee12 	blx	27e8a4 <_stack+0x1fe8a4>
  339c82:	6b31      	ldr	r1, [r6, #48]
  339c84:	4682      	mov	sl, r0
  339c86:	4640      	mov	r0, r8
  339c88:	f744 ee0c 	blx	27e8a4 <_stack+0x1fe8a4>
  339c8c:	2280      	movs	r2, #128
  339c8e:	0612      	lsls	r2, r2, #24
  339c90:	1c11      	adds	r1, r2, #0
  339c92:	4449      	add	r1, r9
  339c94:	f745 ea7a 	blx	27f18c <_stack+0x1ff18c>
  339c98:	4651      	mov	r1, sl
  339c9a:	4680      	mov	r8, r0
  339c9c:	4648      	mov	r0, r9
  339c9e:	f745 ea76 	blx	27f18c <_stack+0x1ff18c>
  339ca2:	6c31      	ldr	r1, [r6, #64]
  339ca4:	4682      	mov	sl, r0
  339ca6:	4640      	mov	r0, r8
  339ca8:	f745 e998 	blx	27efdc <_stack+0x1fefdc>
  339cac:	6c71      	ldr	r1, [r6, #68]
  339cae:	4680      	mov	r8, r0
  339cb0:	4650      	mov	r0, sl
  339cb2:	f745 e994 	blx	27efdc <_stack+0x1fefdc>
  339cb6:	4641      	mov	r1, r8
  339cb8:	1c06      	adds	r6, r0, #0
  339cba:	4640      	mov	r0, r8
  339cbc:	f745 ea66 	blx	27f18c <_stack+0x1ff18c>
  339cc0:	1c31      	adds	r1, r6, #0
  339cc2:	4680      	mov	r8, r0
  339cc4:	1c30      	adds	r0, r6, #0
  339cc6:	f745 ea62 	blx	27f18c <_stack+0x1ff18c>
  339cca:	1c01      	adds	r1, r0, #0
  339ccc:	4640      	mov	r0, r8
  339cce:	f745 e986 	blx	27efdc <_stack+0x1fefdc>
  339cd2:	f744 ecf2 	blx	27e6b8 <_stack+0x1fe6b8>
  339cd6:	1c01      	adds	r1, r0, #0
  339cd8:	4658      	mov	r0, fp
  339cda:	f745 ea58 	blx	27f18c <_stack+0x1ff18c>
  339cde:	499f      	ldr	r1, [pc, #636]	(339f5c <_ZN3Car10spinWheelsEf+0x414>)
  339ce0:	f745 e9e8 	blx	27f0b4 <_stack+0x1ff0b4>
  339ce4:	9903      	ldr	r1, [sp, #12]
  339ce6:	f745 ea52 	blx	27f18c <_stack+0x1ff18c>
  339cea:	499d      	ldr	r1, [pc, #628]	(339f60 <_ZN3Car10spinWheelsEf+0x418>)
  339cec:	f745 e9e2 	blx	27f0b4 <_stack+0x1ff0b4>
  339cf0:	9923      	ldr	r1, [sp, #140]
  339cf2:	f745 e974 	blx	27efdc <_stack+0x1fefdc>
  339cf6:	2100      	movs	r1, #0
  339cf8:	4680      	mov	r8, r0
  339cfa:	6868      	ldr	r0, [r5, #4]
  339cfc:	f745 e96e 	blx	27efdc <_stack+0x1fefdc>
  339d00:	2100      	movs	r1, #0
  339d02:	4682      	mov	sl, r0
  339d04:	68a8      	ldr	r0, [r5, #8]
  339d06:	f745 e96a 	blx	27efdc <_stack+0x1fefdc>
  339d0a:	ae19      	add	r6, sp, #100
  339d0c:	1c03      	adds	r3, r0, #0
  339d0e:	4641      	mov	r1, r8
  339d10:	4652      	mov	r2, sl
  339d12:	1c30      	adds	r0, r6, #0
  339d14:	f765 fe08 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  339d18:	1c31      	adds	r1, r6, #0
  339d1a:	1c38      	adds	r0, r7, #0
  339d1c:	9b01      	ldr	r3, [sp, #4]
  339d1e:	2688      	movs	r6, #136
  339d20:	4798      	blx	r3
  339d22:	59a2      	ldr	r2, [r4, r6]
  339d24:	23d8      	movs	r3, #216
  339d26:	58d0      	ldr	r0, [r2, r3]
  339d28:	2398      	movs	r3, #152
  339d2a:	6802      	ldr	r2, [r0, #0]
  339d2c:	58d3      	ldr	r3, [r2, r3]
  339d2e:	4798      	blx	r3
  339d30:	1c29      	adds	r1, r5, #0
  339d32:	f76b fedd 	bl	2a5af0 <_ZNK6glitch4core10quaternion13toEulerDegreeERNS0_8vector3dIfEE>
  339d36:	9823      	ldr	r0, [sp, #140]
  339d38:	4985      	ldr	r1, [pc, #532]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339d3a:	f745 ea28 	blx	27f18c <_stack+0x1ff18c>
  339d3e:	4984      	ldr	r1, [pc, #528]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339d40:	9023      	str	r0, [sp, #140]
  339d42:	6868      	ldr	r0, [r5, #4]
  339d44:	f745 ea22 	blx	27f18c <_stack+0x1ff18c>
  339d48:	4981      	ldr	r1, [pc, #516]	(339f50 <_ZN3Car10spinWheelsEf+0x408>)
  339d4a:	6068      	str	r0, [r5, #4]
  339d4c:	68a8      	ldr	r0, [r5, #8]
  339d4e:	f745 ea1e 	blx	27f18c <_stack+0x1ff18c>
  339d52:	60a8      	str	r0, [r5, #8]
  339d54:	59a3      	ldr	r3, [r4, r6]
  339d56:	33d8      	adds	r3, #216
  339d58:	681f      	ldr	r7, [r3, #0]
  339d5a:	4698      	mov	r8, r3
  339d5c:	239c      	movs	r3, #156
  339d5e:	683a      	ldr	r2, [r7, #0]
  339d60:	58d3      	ldr	r3, [r2, r3]
  339d62:	9301      	str	r3, [sp, #4]
  339d64:	6e63      	ldr	r3, [r4, #100]
  339d66:	2b03      	cmp	r3, #3
  339d68:	d100      	bne.n	339d6c <_ZN3Car10spinWheelsEf+0x224>
  339d6a:	e174      	b.n	33a056 <_ZN3Car10spinWheelsEf+0x50e>
  339d6c:	4b79      	ldr	r3, [pc, #484]	(339f54 <_ZN3Car10spinWheelsEf+0x40c>)
  339d6e:	469b      	mov	fp, r3
  339d70:	4642      	mov	r2, r8
  339d72:	2394      	movs	r3, #148
  339d74:	68d0      	ldr	r0, [r2, #12]
  339d76:	009b      	lsls	r3, r3, #2
  339d78:	4977      	ldr	r1, [pc, #476]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339d7a:	58e6      	ldr	r6, [r4, r3]
  339d7c:	f745 e99a 	blx	27f0b4 <_stack+0x1ff0b4>
  339d80:	4643      	mov	r3, r8
  339d82:	4682      	mov	sl, r0
  339d84:	4974      	ldr	r1, [pc, #464]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339d86:	6918      	ldr	r0, [r3, #16]
  339d88:	f745 e994 	blx	27f0b4 <_stack+0x1ff0b4>
  339d8c:	6cb2      	ldr	r2, [r6, #72]
  339d8e:	6af1      	ldr	r1, [r6, #44]
  339d90:	4680      	mov	r8, r0
  339d92:	4650      	mov	r0, sl
  339d94:	4691      	mov	r9, r2
  339d96:	f744 ed86 	blx	27e8a4 <_stack+0x1fe8a4>
  339d9a:	6b31      	ldr	r1, [r6, #48]
  339d9c:	4682      	mov	sl, r0
  339d9e:	4640      	mov	r0, r8
  339da0:	f744 ed80 	blx	27e8a4 <_stack+0x1fe8a4>
  339da4:	2380      	movs	r3, #128
  339da6:	061b      	lsls	r3, r3, #24
  339da8:	1c19      	adds	r1, r3, #0
  339daa:	4449      	add	r1, r9
  339dac:	f745 e9ee 	blx	27f18c <_stack+0x1ff18c>
  339db0:	4651      	mov	r1, sl
  339db2:	4680      	mov	r8, r0
  339db4:	4648      	mov	r0, r9
  339db6:	f745 e9ea 	blx	27f18c <_stack+0x1ff18c>
  339dba:	6c31      	ldr	r1, [r6, #64]
  339dbc:	4682      	mov	sl, r0
  339dbe:	4640      	mov	r0, r8
  339dc0:	f745 e90c 	blx	27efdc <_stack+0x1fefdc>
  339dc4:	6c71      	ldr	r1, [r6, #68]
  339dc6:	4680      	mov	r8, r0
  339dc8:	4650      	mov	r0, sl
  339dca:	f745 e908 	blx	27efdc <_stack+0x1fefdc>
  339dce:	4641      	mov	r1, r8
  339dd0:	1c06      	adds	r6, r0, #0
  339dd2:	4640      	mov	r0, r8
  339dd4:	f745 e9da 	blx	27f18c <_stack+0x1ff18c>
  339dd8:	1c31      	adds	r1, r6, #0
  339dda:	4680      	mov	r8, r0
  339ddc:	1c30      	adds	r0, r6, #0
  339dde:	f745 e9d6 	blx	27f18c <_stack+0x1ff18c>
  339de2:	1c01      	adds	r1, r0, #0
  339de4:	4640      	mov	r0, r8
  339de6:	f745 e8fa 	blx	27efdc <_stack+0x1fefdc>
  339dea:	f744 ec66 	blx	27e6b8 <_stack+0x1fe6b8>
  339dee:	1c01      	adds	r1, r0, #0
  339df0:	4658      	mov	r0, fp
  339df2:	f745 e9cc 	blx	27f18c <_stack+0x1ff18c>
  339df6:	4959      	ldr	r1, [pc, #356]	(339f5c <_ZN3Car10spinWheelsEf+0x414>)
  339df8:	f745 e95c 	blx	27f0b4 <_stack+0x1ff0b4>
  339dfc:	9903      	ldr	r1, [sp, #12]
  339dfe:	f745 e9c6 	blx	27f18c <_stack+0x1ff18c>
  339e02:	4957      	ldr	r1, [pc, #348]	(339f60 <_ZN3Car10spinWheelsEf+0x418>)
  339e04:	f745 e956 	blx	27f0b4 <_stack+0x1ff0b4>
  339e08:	9923      	ldr	r1, [sp, #140]
  339e0a:	f745 e8e8 	blx	27efdc <_stack+0x1fefdc>
  339e0e:	2100      	movs	r1, #0
  339e10:	4680      	mov	r8, r0
  339e12:	6868      	ldr	r0, [r5, #4]
  339e14:	f745 e8e2 	blx	27efdc <_stack+0x1fefdc>
  339e18:	2100      	movs	r1, #0
  339e1a:	4682      	mov	sl, r0
  339e1c:	68a8      	ldr	r0, [r5, #8]
  339e1e:	f745 e8de 	blx	27efdc <_stack+0x1fefdc>
  339e22:	ae15      	add	r6, sp, #84
  339e24:	1c03      	adds	r3, r0, #0
  339e26:	4641      	mov	r1, r8
  339e28:	4652      	mov	r2, sl
  339e2a:	1c30      	adds	r0, r6, #0
  339e2c:	f765 fd7c 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  339e30:	1c38      	adds	r0, r7, #0
  339e32:	1c31      	adds	r1, r6, #0
  339e34:	9a01      	ldr	r2, [sp, #4]
  339e36:	4790      	blx	r2
  339e38:	23f6      	movs	r3, #246
  339e3a:	009b      	lsls	r3, r3, #2
  339e3c:	58e3      	ldr	r3, [r4, r3]
  339e3e:	9301      	str	r3, [sp, #4]
  339e40:	6e63      	ldr	r3, [r4, #100]
  339e42:	2b03      	cmp	r3, #3
  339e44:	d100      	bne.n	339e48 <_ZN3Car10spinWheelsEf+0x300>
  339e46:	e102      	b.n	33a04e <_ZN3Car10spinWheelsEf+0x506>
  339e48:	4a42      	ldr	r2, [pc, #264]	(339f54 <_ZN3Car10spinWheelsEf+0x40c>)
  339e4a:	4691      	mov	r9, r2
  339e4c:	2394      	movs	r3, #148
  339e4e:	009b      	lsls	r3, r3, #2
  339e50:	58e5      	ldr	r5, [r4, r3]
  339e52:	2388      	movs	r3, #136
  339e54:	58e6      	ldr	r6, [r4, r3]
  339e56:	469b      	mov	fp, r3
  339e58:	1c37      	adds	r7, r6, #0
  339e5a:	3748      	adds	r7, #72
  339e5c:	68f9      	ldr	r1, [r7, #12]
  339e5e:	68f0      	ldr	r0, [r6, #12]
  339e60:	f745 e8bc 	blx	27efdc <_stack+0x1fefdc>
  339e64:	21fc      	movs	r1, #252
  339e66:	0589      	lsls	r1, r1, #22
  339e68:	f745 e990 	blx	27f18c <_stack+0x1ff18c>
  339e6c:	493a      	ldr	r1, [pc, #232]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339e6e:	f745 e922 	blx	27f0b4 <_stack+0x1ff0b4>
  339e72:	6939      	ldr	r1, [r7, #16]
  339e74:	4680      	mov	r8, r0
  339e76:	6930      	ldr	r0, [r6, #16]
  339e78:	f745 e8b0 	blx	27efdc <_stack+0x1fefdc>
  339e7c:	21fc      	movs	r1, #252
  339e7e:	0589      	lsls	r1, r1, #22
  339e80:	f745 e984 	blx	27f18c <_stack+0x1ff18c>
  339e84:	4934      	ldr	r1, [pc, #208]	(339f58 <_ZN3Car10spinWheelsEf+0x410>)
  339e86:	f745 e916 	blx	27f0b4 <_stack+0x1ff0b4>
  339e8a:	6caa      	ldr	r2, [r5, #72]
  339e8c:	6ae9      	ldr	r1, [r5, #44]
  339e8e:	1c06      	adds	r6, r0, #0
  339e90:	4640      	mov	r0, r8
  339e92:	4692      	mov	sl, r2
  339e94:	f744 ed06 	blx	27e8a4 <_stack+0x1fe8a4>
  339e98:	6b29      	ldr	r1, [r5, #48]
  339e9a:	1c07      	adds	r7, r0, #0
  339e9c:	1c30      	adds	r0, r6, #0
  339e9e:	f744 ed02 	blx	27e8a4 <_stack+0x1fe8a4>
  339ea2:	2380      	movs	r3, #128
  339ea4:	061b      	lsls	r3, r3, #24
  339ea6:	1c19      	adds	r1, r3, #0
  339ea8:	4451      	add	r1, sl
  339eaa:	f745 e970 	blx	27f18c <_stack+0x1ff18c>
  339eae:	1c39      	adds	r1, r7, #0
  339eb0:	1c06      	adds	r6, r0, #0
  339eb2:	4650      	mov	r0, sl
  339eb4:	f745 e96a 	blx	27f18c <_stack+0x1ff18c>
  339eb8:	6c29      	ldr	r1, [r5, #64]
  339eba:	1c07      	adds	r7, r0, #0
  339ebc:	1c30      	adds	r0, r6, #0
  339ebe:	f745 e88e 	blx	27efdc <_stack+0x1fefdc>
  339ec2:	6c69      	ldr	r1, [r5, #68]
  339ec4:	1c06      	adds	r6, r0, #0
  339ec6:	1c38      	adds	r0, r7, #0
  339ec8:	f745 e888 	blx	27efdc <_stack+0x1fefdc>
  339ecc:	1c31      	adds	r1, r6, #0
  339ece:	1c05      	adds	r5, r0, #0
  339ed0:	1c30      	adds	r0, r6, #0
  339ed2:	f745 e95c 	blx	27f18c <_stack+0x1ff18c>
  339ed6:	1c29      	adds	r1, r5, #0
  339ed8:	1c06      	adds	r6, r0, #0
  339eda:	1c28      	adds	r0, r5, #0
  339edc:	f745 e956 	blx	27f18c <_stack+0x1ff18c>
  339ee0:	1c01      	adds	r1, r0, #0
  339ee2:	1c30      	adds	r0, r6, #0
  339ee4:	f745 e87a 	blx	27efdc <_stack+0x1fefdc>
  339ee8:	f744 ebe6 	blx	27e6b8 <_stack+0x1fe6b8>
  339eec:	1c01      	adds	r1, r0, #0
  339eee:	4648      	mov	r0, r9
  339ef0:	f745 e94c 	blx	27f18c <_stack+0x1ff18c>
  339ef4:	4919      	ldr	r1, [pc, #100]	(339f5c <_ZN3Car10spinWheelsEf+0x414>)
  339ef6:	f745 e8de 	blx	27f0b4 <_stack+0x1ff0b4>
  339efa:	9903      	ldr	r1, [sp, #12]
  339efc:	f745 e946 	blx	27f18c <_stack+0x1ff18c>
  339f00:	4917      	ldr	r1, [pc, #92]	(339f60 <_ZN3Car10spinWheelsEf+0x418>)
  339f02:	f745 e8d8 	blx	27f0b4 <_stack+0x1ff0b4>
  339f06:	1c01      	adds	r1, r0, #0
  339f08:	9801      	ldr	r0, [sp, #4]
  339f0a:	f745 e868 	blx	27efdc <_stack+0x1fefdc>
  339f0e:	27f6      	movs	r7, #246
  339f10:	23fe      	movs	r3, #254
  339f12:	aa11      	add	r2, sp, #68
  339f14:	059b      	lsls	r3, r3, #22
  339f16:	ae0d      	add	r6, sp, #52
  339f18:	00bf      	lsls	r7, r7, #2
  339f1a:	51e0      	str	r0, [r4, r7]
  339f1c:	2500      	movs	r5, #0
  339f1e:	60f3      	str	r3, [r6, #12]
  339f20:	60d3      	str	r3, [r2, #12]
  339f22:	4698      	mov	r8, r3
  339f24:	239a      	movs	r3, #154
  339f26:	6055      	str	r5, [r2, #4]
  339f28:	6095      	str	r5, [r2, #8]
  339f2a:	6075      	str	r5, [r6, #4]
  339f2c:	60b5      	str	r5, [r6, #8]
  339f2e:	9511      	str	r5, [sp, #68]
  339f30:	950d      	str	r5, [sp, #52]
  339f32:	009b      	lsls	r3, r3, #2
  339f34:	58e1      	ldr	r1, [r4, r3]
  339f36:	4692      	mov	sl, r2
  339f38:	2280      	movs	r2, #128
  339f3a:	0612      	lsls	r2, r2, #24
  339f3c:	4643      	mov	r3, r8
  339f3e:	1889      	adds	r1, r1, r2
  339f40:	aa20      	add	r2, sp, #128
  339f42:	6093      	str	r3, [r2, #8]
  339f44:	6055      	str	r5, [r2, #4]
  339f46:	4650      	mov	r0, sl
  339f48:	9520      	str	r5, [sp, #128]
  339f4a:	e00b      	b.n	339f64 <_ZN3Car10spinWheelsEf+0x41c>
  339f4c:	0033a02a 	.word	0x0033a02a
  339f50:	3c8efa35 	.word	0x3c8efa35
  339f54:	bf800000 	.word	0xbf800000
  339f58:	42c80000 	.word	0x42c80000
  339f5c:	41c80000 	.word	0x41c80000
  339f60:	41855555 	.word	0x41855555
  339f64:	f76b f88e 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  339f68:	aa1d      	add	r2, sp, #116
  339f6a:	59e1      	ldr	r1, [r4, r7]
  339f6c:	4643      	mov	r3, r8
  339f6e:	6055      	str	r5, [r2, #4]
  339f70:	6095      	str	r5, [r2, #8]
  339f72:	1c30      	adds	r0, r6, #0
  339f74:	931d      	str	r3, [sp, #116]
  339f76:	f76b f885 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  339f7a:	239a      	movs	r3, #154
  339f7c:	005b      	lsls	r3, r3, #1
  339f7e:	58e1      	ldr	r1, [r4, r3]
  339f80:	239c      	movs	r3, #156
  339f82:	005b      	lsls	r3, r3, #1
  339f84:	58e7      	ldr	r7, [r4, r3]
  339f86:	239e      	movs	r3, #158
  339f88:	005b      	lsls	r3, r3, #1
  339f8a:	58e3      	ldr	r3, [r4, r3]
  339f8c:	1c08      	adds	r0, r1, #0
  339f8e:	4698      	mov	r8, r3
  339f90:	f745 e8fc 	blx	27f18c <_stack+0x1ff18c>
  339f94:	1c39      	adds	r1, r7, #0
  339f96:	4681      	mov	r9, r0
  339f98:	1c38      	adds	r0, r7, #0
  339f9a:	f745 e8f8 	blx	27f18c <_stack+0x1ff18c>
  339f9e:	1c01      	adds	r1, r0, #0
  339fa0:	4648      	mov	r0, r9
  339fa2:	f745 e81c 	blx	27efdc <_stack+0x1fefdc>
  339fa6:	4641      	mov	r1, r8
  339fa8:	1c07      	adds	r7, r0, #0
  339faa:	4640      	mov	r0, r8
  339fac:	f745 e8ee 	blx	27f18c <_stack+0x1ff18c>
  339fb0:	1c01      	adds	r1, r0, #0
  339fb2:	1c38      	adds	r0, r7, #0
  339fb4:	f745 e812 	blx	27efdc <_stack+0x1fefdc>
  339fb8:	1c29      	adds	r1, r5, #0
  339fba:	f744 ec3e 	blx	27e838 <_stack+0x1fe838>
  339fbe:	2800      	cmp	r0, #0
  339fc0:	d027      	beq.n	33a012 <_ZN3Car10spinWheelsEf+0x4ca>
  339fc2:	2388      	movs	r3, #136
  339fc4:	4698      	mov	r8, r3
  339fc6:	58e3      	ldr	r3, [r4, r3]
  339fc8:	229c      	movs	r2, #156
  339fca:	ad09      	add	r5, sp, #36
  339fcc:	681f      	ldr	r7, [r3, #0]
  339fce:	1c28      	adds	r0, r5, #0
  339fd0:	4691      	mov	r9, r2
  339fd2:	683b      	ldr	r3, [r7, #0]
  339fd4:	4651      	mov	r1, sl
  339fd6:	589b      	ldr	r3, [r3, r2]
  339fd8:	1c32      	adds	r2, r6, #0
  339fda:	469b      	mov	fp, r3
  339fdc:	f7d1 ff20 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  339fe0:	1c38      	adds	r0, r7, #0
  339fe2:	1c29      	adds	r1, r5, #0
  339fe4:	47d8      	blx	fp
  339fe6:	4642      	mov	r2, r8
  339fe8:	58a3      	ldr	r3, [r4, r2]
  339fea:	464a      	mov	r2, r9
  339fec:	ac05      	add	r4, sp, #20
  339fee:	6c9d      	ldr	r5, [r3, #72]
  339ff0:	1c20      	adds	r0, r4, #0
  339ff2:	4651      	mov	r1, sl
  339ff4:	682b      	ldr	r3, [r5, #0]
  339ff6:	589f      	ldr	r7, [r3, r2]
  339ff8:	1c32      	adds	r2, r6, #0
  339ffa:	f7d1 ff11 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  339ffe:	1c28      	adds	r0, r5, #0
  33a000:	1c21      	adds	r1, r4, #0
  33a002:	47b8      	blx	r7
  33a004:	b027      	add	sp, #156
  33a006:	bc3c      	pop	{r2, r3, r4, r5}
  33a008:	4690      	mov	r8, r2
  33a00a:	4699      	mov	r9, r3
  33a00c:	46a2      	mov	sl, r4
  33a00e:	46ab      	mov	fp, r5
  33a010:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a012:	23a0      	movs	r3, #160
  33a014:	009b      	lsls	r3, r3, #2
  33a016:	9a02      	ldr	r2, [sp, #8]
  33a018:	58e1      	ldr	r1, [r4, r3]
  33a01a:	4b13      	ldr	r3, [pc, #76]	(33a068 <_ZN3Car10spinWheelsEf+0x520>)
  33a01c:	58d3      	ldr	r3, [r2, r3]
  33a01e:	681a      	ldr	r2, [r3, #0]
  33a020:	1d13      	adds	r3, r2, #4
  33a022:	1e50      	subs	r0, r2, #1
  33a024:	4182      	sbcs	r2, r0
  33a026:	4252      	negs	r2, r2
  33a028:	4013      	ands	r3, r2
  33a02a:	428b      	cmp	r3, r1
  33a02c:	d0c9      	beq.n	339fc2 <_ZN3Car10spinWheelsEf+0x47a>
  33a02e:	465a      	mov	r2, fp
  33a030:	58a3      	ldr	r3, [r4, r2]
  33a032:	259c      	movs	r5, #156
  33a034:	1c31      	adds	r1, r6, #0
  33a036:	6818      	ldr	r0, [r3, #0]
  33a038:	6803      	ldr	r3, [r0, #0]
  33a03a:	595b      	ldr	r3, [r3, r5]
  33a03c:	4798      	blx	r3
  33a03e:	465a      	mov	r2, fp
  33a040:	58a3      	ldr	r3, [r4, r2]
  33a042:	1c31      	adds	r1, r6, #0
  33a044:	6c98      	ldr	r0, [r3, #72]
  33a046:	6803      	ldr	r3, [r0, #0]
  33a048:	595b      	ldr	r3, [r3, r5]
  33a04a:	4798      	blx	r3
  33a04c:	e7da      	b.n	33a004 <_ZN3Car10spinWheelsEf+0x4bc>
  33a04e:	23fe      	movs	r3, #254
  33a050:	059b      	lsls	r3, r3, #22
  33a052:	4699      	mov	r9, r3
  33a054:	e6fa      	b.n	339e4c <_ZN3Car10spinWheelsEf+0x304>
  33a056:	22fe      	movs	r2, #254
  33a058:	0592      	lsls	r2, r2, #22
  33a05a:	4693      	mov	fp, r2
  33a05c:	e688      	b.n	339d70 <_ZN3Car10spinWheelsEf+0x228>
  33a05e:	23fe      	movs	r3, #254
  33a060:	059b      	lsls	r3, r3, #22
  33a062:	469b      	mov	fp, r3
  33a064:	e5f8      	b.n	339c58 <_ZN3Car10spinWheelsEf+0x110>
  33a066:	46c0      	nop			(mov r8, r8)
  33a068:	00002844 	.word	0x00002844
