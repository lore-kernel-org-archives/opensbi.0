Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A360606A333
	for <opensbi@archiver.kernel.org>; Mon, 21 Dec 2026 02:06:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f9UuvgC0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:To
	:From:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=Tc3BzQHscdIbvEarHOZJTpjthdBrNNbyInsqf86Wya8=; b=f9UuvgC0EawhZQoQ8VHQzcTgnc
	gXfsZ8c8UIR/E8HagkV4AI/K76C3/DEYwcnLPr7/DkR/ZANF3UNnx7LmIQEMB+FaqHulXRP9dvJLt
	Eze4dzkolf+JIzii7eBUTc6YSzwAYyWi+Wu4mybTR79w1kjNsDmY4Uzv9EoJhyzQNvV6YBs/6W121
	AIpSqpzz79Daux5thzT+adxQW3XR3OPQyPkWE1klJvnjeYG++39I8RqM6hq0/suWchqZnpc6QZZaD
	1jhEFCMAY69LWD91HAAUUEvts7o6+5hXFHb8VFQ4Ya0y51Bq7tFNYmCGUeW/czEJ6tGhla2Vw24Nx
	KTbtLmkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSnI-000000073pt-2aHZ;
	Mon, 21 Dec 2026 02:06:32 +0000
Received: from smtp21.cstnet.cn ([159.226.251.21] helo=cstnet.cn)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfSnD-000000073pY-440d
	for opensbi@lists.infradead.org;
	Mon, 21 Dec 2026 02:06:30 +0000
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-01 (Coremail) with SMTP id qwCowAAHzeyZiShr4Y14AA--.209S2;
	Mon, 21 Dec 2026 10:06:17 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: opensbi@lists.infradead.org
Subject: [PATCH] lib/sbi: enforce full barrier after
 __sync_val_compare_and_swap in atomic_cmpxchg
Date: Mon, 21 Dec 2026 02:06:17 -0000
Message-ID: <179781877768.3536156.3888907406907297942@otcaix.iscas.ac.cn>
X-Mailer: git-send-email
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: qwCowAAHzeyZiShr4Y14AA--.209S2
X-Coremail-Antispam: 1UD129KBjvJXoW7uw48Jw18GryDuF4xCr17ZFb_yoW8CFy8pF
	429aykGr40vFy8C3srJ3WxtF95GFWFkayrCFZrCr98Zan0yF43uF18GFsIqrn0kFyrXrWj
	9FWjya4fCFy5XrDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r126r1DMc
	Ij6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41l
	c2xSY4AK67AK6r4UMxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I
	0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWU
	JVWUXwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcV
	CY1x0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAF
	wI0_Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvj
	xUyxwsUUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_180628_413871_D0A2FF59 
X-CRM114-Status: UNSURE (   3.33  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.2 (----)
X-BeenThere: opensbi@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <opensbi.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/opensbi/>
List-Post: <mailto:opensbi@lists.infradead.org>
List-Help: <mailto:opensbi-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/opensbi>,
 <mailto:opensbi-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Summary

atomic_cmpxchg in lib/sbi/riscv_atomic.c calls __sync_val_compare_and_swap, which GCC 13.3 and Clang 18 compile to lr.d.aqrl + sc.d.rl without a trailing fence. Under RVWMO, sc.d.rl does not order the CAS write before subsequent loads, violating the barrier contract expected by callers such as hsm_start_ticket_acquire (lib/sbi/sbi_hsm.c:91-98).

Changes

- lib/sbi/riscv_atomic.c:144-149: capture the return value of __sync_val_compare_and_swap and call smp_mb() (fence rw,rw) before returning.

Testing

- Verified with riscv64-linux-gnu-gcc 13.3.0 -O2 -march=rv64imac -mabi=lp64 -S that fence rw,rw is emitted after the lr.d.aqrl/sc.d.rl loop.
- Verified in herd7 7.58 (RISCV model) that lr.d.aqrl + sc.d.rl -> ld allows the Store-Buffering outcome (Sometimes 3 9), while adding fence rw,rw forbids it (Never 0 9), see repro.litmus.
- Verified git apply --check against commit e5b92d32a4c27ffa608353134e29a30291128218 (unchanged at c1f992f2c088b6bab9d490a3b43475a9bee245a9).

RISC-V hardware and full OpenSBI firmware boot tests were not run.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---

Notes (reproducer):

--- repro.litmus ---
RISCV OpenSBI-SyncCAS-SB
{
0:x5=x; 0:x6=y;
1:x5=x; 1:x6=y;
}
 P0                       | P1                  ;
 ori x7,x0,1              | ori x7,x0,1         ;
L1:                       | sw x7,0(x6)         ;
 lr.d.aqrl x8,0(x5)       | fence rw,rw         ;
 bne x8,x0,L2             | ld x8,0(x5)         ;
 sc.d.rl x9,x7,0(x5)      |                     ;
 bne x9,x0,L1               |                     ;
L2:                       |                     ;
 ld x10,0(x6)             |                     ;
exists (0:x8=0 /\ 0:x10=0 /\ 1:x8=0)


--- a/lib/sbi/riscv_atomic.c
+++ b/lib/sbi/riscv_atomic.c
@@ -143,7 +143,9 @@
 
 long atomic_cmpxchg(atomic_t *atom, long oldval, long newval)
 {
-	return __sync_val_compare_and_swap(&atom->counter, oldval, newval);
+	long ret = __sync_val_compare_and_swap(&atom->counter, oldval, newval);
+	smp_mb();
+	return ret;
 }
 
 long atomic_xchg(atomic_t *atom, long newval)


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
