/* _ZN6Script8finalizeEv
 * Script::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57362
 * Address: 0x002e7d45  Size: 0x62
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57362
 * Status: analysis listing
 */

002e7d44 <_ZN6Script8finalizeEv>:
  2e7d44:	b510      	push	{r4, lr}
  2e7d46:	2101      	movs	r1, #1
  2e7d48:	b082      	sub	sp, #8
  2e7d4a:	4249      	negs	r1, r1
  2e7d4c:	1c04      	adds	r4, r0, #0
  2e7d4e:	f7ff feb7 	bl	2e7ac0 <_ZN6Script6rewindEi>
  2e7d52:	2201      	movs	r2, #1
  2e7d54:	1c20      	adds	r0, r4, #0
  2e7d56:	2100      	movs	r1, #0
  2e7d58:	4252      	negs	r2, r2
  2e7d5a:	f7ff fed1 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7d5e:	1c20      	adds	r0, r4, #0
  2e7d60:	f7ff ff48 	bl	2e7bf4 <_ZNK6Script9getParentEv>
  2e7d64:	2800      	cmp	r0, #0
  2e7d66:	d004      	beq.n	2e7d72 <_ZN6Script8finalizeEv+0x2e>
  2e7d68:	2201      	movs	r2, #1
  2e7d6a:	2102      	movs	r1, #2
  2e7d6c:	4252      	negs	r2, r2
  2e7d6e:	f7ff fec7 	bl	2e7b00 <_ZN6Script8setStateENS_6eStateEN6Player8eContextE>
  2e7d72:	f021 f809 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e7d76:	f01f f875 	bl	306e64 <_ZNK13ScriptManager18getSaveOnScriptEndEv>
  2e7d7a:	4284      	cmp	r4, r0
  2e7d7c:	d001      	beq.n	2e7d82 <_ZN6Script8finalizeEv+0x3e>
  2e7d7e:	b002      	add	sp, #8
  2e7d80:	bd10      	pop	{r4, pc}
  2e7d82:	f021 f801 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e7d86:	2100      	movs	r1, #0
  2e7d88:	f01f f870 	bl	306e6c <_ZN13ScriptManager18setSaveOnScriptEndEPK6Script>
  2e7d8c:	4668      	mov	r0, sp
  2e7d8e:	f7e4 f85b 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2e7d92:	f7e3 fa33 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2e7d96:	1c01      	adds	r1, r0, #0
  2e7d98:	4668      	mov	r0, sp
  2e7d9a:	f7e3 fcc3 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  2e7d9e:	4668      	mov	r0, sp
  2e7da0:	f7e4 f828 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2e7da4:	e7eb      	b.n	2e7d7e <_ZN6Script8finalizeEv+0x3a>
