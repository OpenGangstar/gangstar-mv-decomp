/* _ZN16AnimationManager16isSynchronizableEii
 * AnimationManager::isSynchronizable(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58906
 * Address: 0x0032fd21  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimationManager
 * Source file candidate: AnimationManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58906
 * Status: analysis listing
 */

0032fd20 <_ZN16AnimationManager16isSynchronizableEii>:
  32fd20:	29a9      	cmp	r1, #169
  32fd22:	d00c      	beq.n	32fd3e <_ZN16AnimationManager16isSynchronizableEii+0x1e>
  32fd24:	297d      	cmp	r1, #125
  32fd26:	d00e      	beq.n	32fd46 <_ZN16AnimationManager16isSynchronizableEii+0x26>
  32fd28:	2906      	cmp	r1, #6
  32fd2a:	d010      	beq.n	32fd4e <_ZN16AnimationManager16isSynchronizableEii+0x2e>
  32fd2c:	3904      	subs	r1, #4
  32fd2e:	424b      	negs	r3, r1
  32fd30:	4159      	adcs	r1, r3
  32fd32:	3803      	subs	r0, #3
  32fd34:	4243      	negs	r3, r0
  32fd36:	4143      	adcs	r3, r0
  32fd38:	1c08      	adds	r0, r1, #0
  32fd3a:	4018      	ands	r0, r3
  32fd3c:	4770      	bx	lr
  32fd3e:	28a4      	cmp	r0, #164
  32fd40:	d1f4      	bne.n	32fd2c <_ZN16AnimationManager16isSynchronizableEii+0xc>
  32fd42:	2001      	movs	r0, #1
  32fd44:	e7fa      	b.n	32fd3c <_ZN16AnimationManager16isSynchronizableEii+0x1c>
  32fd46:	287b      	cmp	r0, #123
  32fd48:	d1f0      	bne.n	32fd2c <_ZN16AnimationManager16isSynchronizableEii+0xc>
  32fd4a:	2001      	movs	r0, #1
  32fd4c:	e7f6      	b.n	32fd3c <_ZN16AnimationManager16isSynchronizableEii+0x1c>
  32fd4e:	2805      	cmp	r0, #5
  32fd50:	d1ec      	bne.n	32fd2c <_ZN16AnimationManager16isSynchronizableEii+0xc>
  32fd52:	2001      	movs	r0, #1
  32fd54:	e7f2      	b.n	32fd3c <_ZN16AnimationManager16isSynchronizableEii+0x1c>
