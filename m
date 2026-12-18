Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59A0A606A31D
	for <opensbi@archiver.kernel.org>; Fri, 18 Dec 2026 05:07:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j9f6B6uv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oQorQQ3l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=h6yoO+0rdHcMa9pANDoU0RpHOgSj9pJheR1G1WxEWZs=; b=j9f6B6uv9b+azD5ssl85ByN/KS
	R93cspjdrZF3mn1eaDoDjCSv618tBBDDhr06RuXgDl6MzqNLwvv3f9n5UOne4iBKkQ48DqmjrUrDa
	cAvhMh8lO4ETdAbcXh/nxLKlEnFyEUPetqXKaCjqguAZuh+gugPJquIPYqKUlwXiKWjZMH1ZjGiFs
	yOfpQihEsPjzpKidCo3x39rJz3aTzjnN6GyF2JtL3E0KfrTnjUhyhEXvkFK8MgxNWNbx8/CkKBsnx
	ohOurteoMQqyxMzMgBJFq77Q2cqoD868O+S5jFufysuVV7XoaQBIyaex/35wkkHv1hiv4C2pUNEXG
	KEmJK5qg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQBg-00000001DWG-1t1s;
	Fri, 18 Dec 2026 05:07:24 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeQBb-00000001DVb-3BSI
	for opensbi@lists.infradead.org;
	Fri, 18 Dec 2026 05:07:21 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386ab9ab619so2592030eec.1
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 21:07:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797570437; x=1798175237; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uJN5h0HQbZBsuwkgwT6BBuX/q0tjzohv0xg1VR57QqM=;
        b=oQorQQ3ldOKUsQ+HE2TxsweX30J0SBSERxzXJyryhqOsZPMUFPM0vihK5rLP53J4m1
         gV2wg7yurs5NkC30laLZyUY5tMZNSzRmADMrXmqk69K0g9Dnu+ls/BRR/G9/1H3hOwA5
         pbtmBdKaGlqdJuvbN/KCGtJ8bMkcTtXT1JwnwU8RCexEe5T7q1K9YJVea7GTUx1EFCHd
         QW1kfMUYYAVHI+byDIj2jy2RwyL2OMfH/KtHiwzSmhIVmHGppFPHmSl8ocGXkiBKCptU
         iP/XSPXA9i6+B77BDUweO03Or601i08vGzbCBbJeWpt9VaHQah0CtVrUMuktk/DfMAtq
         ObcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570437; x=1798175237;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uJN5h0HQbZBsuwkgwT6BBuX/q0tjzohv0xg1VR57QqM=;
        b=GZG7gohfHMsxCPPvklHukHM1ulIufaUCvPRFxqZcQzfYPqoUAWi2ydo+e0vU0vBmuI
         98m51L7a8stL4pPY0Q+z6ZzU/COTQ9TRVc6RFVOn0/1U1MHgeJ4lqwhcvtgH7NMtOimI
         SebtE9yVEcLENYCY5egmK98Rrp6MG373JE7r6T0M+ARe2MYYVoou0V2uAmA/qLEnb3ev
         /B7/DXof50oDGiHpvgvqa6L0CVoThiR/fCSlQAqsiPlXskRbzfTw15e/MLIhsxgN9c2n
         CEsCWAzvigB4ov5dIVFhzIFVrURXcjISZU2aLw27JukOPPONsz9dCKf6I9bzCzZ6/zCD
         JMFg==
X-Gm-Message-State: AB4q+uHggSSuGrDXsn1DwyVeybdUGK2WBaJuQaPmNbuuMNLO5WUF6tSM
	3K8mG3oW2FoddmOKNP9m5lhfyKGQAJ6WGbjTM9BXu97UC5SwMLeJ3GnKE5oIR0gm
X-Gm-Gg: AZFdTZdMjSqUOptj0+0DKKV4jOYARhYyrsPZjJQ4cNDdOThPRR5cuPDbUcMBhq9VuEG
	itTlvMKlRlEwVIWsrfU2DakC9McRaEO34N1fV4OckMNp/MixM9GgnelnWzsL8AEGtdyTWXBgiUu
	bVq+WFngw5AFOdcyU1KznRsYUvfjDJlfcEjz/tD3IQcgTABfm13NYeJbL/8vS6wCCVNi1hEd0rc
	3aeMHh02uhjVkXRkypSBXV2GWmNwqM1TaOkVRFbK5wViC/p91bi1NVVU5EfA/XgkJu4jnrluacH
	IZuWHEx+3jz/B5gtesZSkflFS1anVWNCcOFr+30Etd07bYVDQiJNhKcAJCEZCB3T8UA6EEdcIZZ
	TI+NvPIASNQwH3Ml59BBIrzjrBJhYFw+9zRqHihUqDxhFPGP42nEuqAriBoGFhRWYLg0l4h1J5r
	DazejPhihZk9i5LXu2PDN+IyW6VbuqpyRStekTWbP/q2dCpWnBFfaAMhO/dYVbMT8DIH8ocG/A7
	50Lr1SoAJVh8iXqoTBvS9ZGWpXDKQIQPwperfa9Qu3zt6iJ6ViLl98KO2P9wwcgtYsaYK/1QXBH
	W3XlGCD9EufQrerXkwi9bY4O+cIbajJnxdYWrdfqFpjLADc8mGX5d+3QLoTUFXK8mBGulzW2hqr
	10dQbP3uhLojlLJkZblk2d9gP6jzs+AJ6ciUhuT7l0HvlREODZUch
X-Received: by 2002:a05:7301:e22:b0:386:b070:6f1c with SMTP id 5a478bee46e88-38a72670a66mr5593374eec.21.1797570437087;
        Thu, 17 Dec 2026 21:07:17 -0800 (PST)
Received: from aster-MS-7D31.tail5febd7.ts.net (209-147-138-26.nat.asu.edu. [209.147.138.26])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm27405752eec.1.2026.12.17.21.07.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:07:16 -0800 (PST)
From: Theodorus Wensan Februanto <theodoruswensanfebruanto025@gmail.com>
To: opensbi@lists.infradead.org
Cc: samuel.holland@sifive.com,
	anup@brainfault.org
Subject: [RFC PATCH v5] lib: sbi: Preserve supervisor CTR records across domain switches
Date: Thu, 17 Dec 2026 22:07:12 -0700
Message-ID: <20261218050712.51627-1-theodoruswensanfebruanto025@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_210719_809155_F1E1E299 
X-CRM114-Status: GOOD (  26.03  )
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Switching domains can leave a supervisor reading control transfer
records written by another domain on the same hart.

On RV64 harts with Ssctr and Sscsrind, freeze recording and save the
supervisor CTR state before switching domains. Save vsctrctl when H
is present. Clear the hardware records and restore the write pointer
before restoring logical entries. Preserve siselect across the
indirect accesses.

Allocate storage in blocks of 16 entries on the first nonzero record
in each block. If allocation fails, restore the selector and status
and return before changing the domain assignment or caller chain.

Link: https://github.com/riscv-software-src/opensbi/issues/433
Signed-off-by: Theodorus Wensan Februanto <theodoruswensanfebruanto025@gmail.com>
---

Changes since v4:
- Submit patch 4/5 separately on top of 426a7e2c.
- Move CTR handling into sbi_ctr.c and sbi_ctr.h. Build sbi_ctr.o
  only on RV64 and provide inline stubs on RV32.
- Define constants for the selectors, depth, freeze bit and SCTRCLR.
- Allocate record storage in blocks instead of reserving the full
  configured depth for each domain.

Validation:
- Built the generic platform for RV32 and RV64.
- Ran seven RV64 test cases on QEMU 11.0.50 with a domain switch
  test hook. All seven passed with both 37 KiB and 96 KiB heaps.
  The unpatched base passed five of seven with each heap size.

Allocated blocks are reused. A fully populated buffer can still
require more heap than the default configuration provides.

 include/sbi/sbi_ctr.h        |  28 ++++++
 include/sbi/sbi_hart.h       |   2 +
 lib/sbi/objects.mk           |   3 +
 lib/sbi/sbi_ctr.c            | 168 +++++++++++++++++++++++++++++++++++
 lib/sbi/sbi_domain_context.c |  22 ++++-
 lib/sbi/sbi_hart.c           |   3 +
 6 files changed, 224 insertions(+), 2 deletions(-)
 create mode 100644 include/sbi/sbi_ctr.h
 create mode 100644 lib/sbi/sbi_ctr.c

diff --git a/include/sbi/sbi_ctr.h b/include/sbi/sbi_ctr.h
new file mode 100644
index 00000000..4871cc42
--- /dev/null
+++ b/include/sbi/sbi_ctr.h
@@ -0,0 +1,28 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+
+#ifndef __SBI_CTR_H__
+#define __SBI_CTR_H__
+
+struct sbi_scratch;
+struct sbi_ctr_context;
+
+#if __riscv_xlen == 64
+void sbi_ctr_init(struct sbi_scratch *scratch);
+int sbi_ctr_save(struct sbi_ctr_context **ctx);
+void sbi_ctr_restore(const struct sbi_ctr_context *ctx);
+#else
+static inline void sbi_ctr_init(struct sbi_scratch *scratch)
+{
+}
+
+static inline int sbi_ctr_save(struct sbi_ctr_context **ctx)
+{
+	return 0;
+}
+
+static inline void sbi_ctr_restore(const struct sbi_ctr_context *ctx)
+{
+}
+#endif
+
+#endif /* __SBI_CTR_H__ */
diff --git a/include/sbi/sbi_hart.h b/include/sbi/sbi_hart.h
index 629e3f64..38253006 100644
--- a/include/sbi/sbi_hart.h
+++ b/include/sbi/sbi_hart.h
@@ -143,6 +143,8 @@ struct sbi_hart_features {
 	u64 pmlwidlist;
 	bool has_pmwid;
 	bool has_pmlwidlist;
+	bool ctr_available;
+	unsigned long ctr_depth;
 };
 
 extern unsigned long hart_features_offset;
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index 355ae6e9..b29a5a6d 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -67,6 +67,9 @@ libsbi-objs-$(CONFIG_SBI_ECALL_MPXY) += sbi_ecall_mpxy.o
 libsbi-objs-y += sbi_bitmap.o
 libsbi-objs-y += sbi_bitops.o
 libsbi-objs-y += sbi_console.o
+ifeq ($(PLATFORM_RISCV_XLEN), 64)
+libsbi-objs-y += sbi_ctr.o
+endif
 libsbi-objs-y += sbi_domain_context.o
 libsbi-objs-y += sbi_domain_state.o
 libsbi-objs-y += sbi_domain.o
diff --git a/lib/sbi/sbi_ctr.c b/lib/sbi/sbi_ctr.c
new file mode 100644
index 00000000..2641eff6
--- /dev/null
+++ b/lib/sbi/sbi_ctr.c
@@ -0,0 +1,168 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+
+#include <sbi/riscv_asm.h>
+#include <sbi/riscv_encoding.h>
+#include <sbi/sbi_csr_detect.h>
+#include <sbi/sbi_ctr.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_heap.h>
+#include <sbi/sbi_trap.h>
+
+#define CTR_FIRST_SELECTOR	0x200
+#define CTR_DEPTH_MASK		0x7UL
+#define CTR_DEPTH_MAX		4U
+#define CTR_MIN_ENTRIES		16U
+#define CTR_MAX_BLOCKS		(1U << CTR_DEPTH_MAX)
+#define CTR_STATUS_FROZEN	(1UL << 31)
+#define INSN_MATCH_SCTRCLR	0x10400073
+
+struct sbi_ctr_entry {
+	unsigned long source;
+	unsigned long target;
+	unsigned long data;
+};
+
+struct sbi_ctr_context {
+	unsigned long ctl;
+	unsigned long depth;
+	unsigned long status;
+	unsigned long vsctl;
+	struct sbi_ctr_entry *blocks[CTR_MAX_BLOCKS];
+};
+
+void sbi_ctr_init(struct sbi_scratch *scratch)
+{
+	struct sbi_hart_features *features = sbi_hart_features_ptr(scratch);
+	struct sbi_trap_info trap = { 0 };
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCTR) ||
+	    !sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCSRIND))
+		return;
+
+	/* New domains start with the hart's boot depth. */
+	features->ctr_depth = csr_read_allowed(CSR_SCTRDEPTH, &trap);
+	features->ctr_available = !trap.cause;
+}
+
+/* Save in groups of 16 records, the smallest supported CTR depth. */
+static int ctr_save_block(struct sbi_ctr_entry **block, unsigned int base)
+{
+	struct sbi_ctr_entry entry;
+	unsigned int i;
+
+	for (i = 0; i < CTR_MIN_ENTRIES; i++) {
+		csr_write(CSR_SISELECT, CTR_FIRST_SELECTOR + base + i);
+		entry.source = csr_read(CSR_SIREG);
+		entry.target = csr_read(CSR_SIREG2);
+		entry.data = csr_read(CSR_SIREG3);
+
+		if (!*block) {
+			if (!(entry.source | entry.target | entry.data))
+				continue;
+
+			*block = sbi_zalloc(CTR_MIN_ENTRIES * sizeof(entry));
+			if (!*block)
+				return SBI_ENOMEM;
+		}
+		(*block)[i] = entry;
+	}
+
+	return 0;
+}
+
+/* Complete all allocations before changing the caller or domain assignment. */
+int sbi_ctr_save(struct sbi_ctr_context **out)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	struct sbi_hart_features *features = sbi_hart_features_ptr(scratch);
+	struct sbi_ctr_context *ctx = *out;
+	unsigned long depth, encoding, selector;
+	unsigned int i;
+	int rc = 0;
+
+	if (!features->ctr_available)
+		return 0;
+
+	depth = csr_read(CSR_SCTRDEPTH);
+	encoding = depth & CTR_DEPTH_MASK;
+	if (encoding > CTR_DEPTH_MAX)
+		return SBI_EINVAL;
+
+	if (!ctx) {
+		ctx = sbi_zalloc(sizeof(*ctx));
+		if (!ctx)
+			return SBI_ENOMEM;
+	}
+
+	selector = csr_read(CSR_SISELECT);
+	ctx->status = csr_read_set(CSR_SCTRSTATUS, CTR_STATUS_FROZEN);
+	ctx->depth = depth;
+	ctx->ctl = csr_read(CSR_SCTRCTL);
+	if (misa_extension('H'))
+		ctx->vsctl = csr_read(CSR_VSCTRCTL);
+
+	for (i = 0; i < (1U << encoding); i++) {
+		rc = ctr_save_block(&ctx->blocks[i], i * CTR_MIN_ENTRIES);
+		if (rc)
+			break;
+	}
+	csr_write(CSR_SISELECT, selector);
+
+	if (rc) {
+		/* The outgoing state is still live in hardware. */
+		for (i = 0; i < CTR_MAX_BLOCKS; i++) {
+			if (ctx->blocks[i])
+				sbi_free(ctx->blocks[i]);
+		}
+		csr_write(CSR_SCTRSTATUS, ctx->status);
+		sbi_free(ctx);
+		*out = NULL;
+		return rc;
+	}
+
+	*out = ctx;
+	return 0;
+}
+
+static void ctr_restore_block(const struct sbi_ctr_entry *block,
+			      unsigned int base)
+{
+	unsigned int i;
+
+	for (i = 0; i < CTR_MIN_ENTRIES; i++) {
+		csr_write(CSR_SISELECT, CTR_FIRST_SELECTOR + base + i);
+		csr_write(CSR_SIREG2, block[i].target);
+		csr_write(CSR_SIREG3, block[i].data);
+		csr_write(CSR_SIREG, block[i].source);
+	}
+}
+
+void sbi_ctr_restore(const struct sbi_ctr_context *ctx)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	struct sbi_hart_features *features = sbi_hart_features_ptr(scratch);
+	unsigned int i, count;
+
+	csr_write(CSR_SCTRCTL, 0);
+	csr_write(CSR_SCTRDEPTH, ctx ? ctx->depth : features->ctr_depth);
+
+	/* SCTRCLR also clears inactive entries and blocks without storage. */
+	asm volatile(".4byte %0" : : "i" (INSN_MATCH_SCTRCLR) : "memory");
+
+	/* Logical record indices depend on WRPTR, which depth writes may change. */
+	csr_write(CSR_SCTRSTATUS, CTR_STATUS_FROZEN | (ctx ? ctx->status : 0));
+	if (ctx) {
+		count = 1U << (ctx->depth & CTR_DEPTH_MASK);
+		for (i = 0; i < count; i++) {
+			if (ctx->blocks[i])
+				ctr_restore_block(ctx->blocks[i],
+						  i * CTR_MIN_ENTRIES);
+		}
+	}
+
+	if (misa_extension('H'))
+		csr_write(CSR_VSCTRCTL, ctx ? ctx->vsctl : 0);
+	csr_write(CSR_SCTRCTL, ctx ? ctx->ctl : 0);
+	csr_write(CSR_SCTRSTATUS, ctx ? ctx->status : 0);
+}
diff --git a/lib/sbi/sbi_domain_context.c b/lib/sbi/sbi_domain_context.c
index 22689a2a..cdfcbe27 100644
--- a/lib/sbi/sbi_domain_context.c
+++ b/lib/sbi/sbi_domain_context.c
@@ -8,6 +8,7 @@
 #include <sbi/riscv_locks.h>
 #include <sbi/riscv_asm.h>
 #include <sbi/sbi_console.h>
+#include <sbi/sbi_ctr.h>
 #include <sbi/sbi_hsm.h>
 #include <sbi/sbi_hart.h>
 #include <sbi/sbi_hart_protection.h>
@@ -105,6 +106,8 @@ struct hart_context {
 	struct sbi_fp_context fp_ctx;
 	/** Vector context state */
 	struct sbi_vector_context *vec_ctx;
+	/** Supervisor control transfer records */
+	struct sbi_ctr_context *ctr_ctx;
 
 	/** Reference to the owning domain */
 	struct sbi_domain *dom;
@@ -206,8 +209,14 @@ static int switch_to_next_domain_context(struct hart_context *ctx,
 	}
 
 	/* Save and restore Smaia/Sscsrind supervisor indirect CSR selector */
-	if (sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCSRIND) || has_smaia)
+	if (ctx->ctr_ctx) {
+		ctx->siselect = csr_read(CSR_SISELECT);
+		sbi_ctr_restore(dom_ctx->ctr_ctx);
+		csr_write(CSR_SISELECT, dom_ctx->siselect);
+	} else if (sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCSRIND) ||
+		   has_smaia) {
 		ctx->siselect = csr_swap(CSR_SISELECT, dom_ctx->siselect);
+	}
 
 	/* Save and restore Smcdeleg/Ssccfg supervisor counter inhibit register */
 	if (sbi_hart_has_extension(scratch, SBI_HART_EXT_SSCCFG) &&
@@ -438,6 +447,10 @@ int sbi_domain_context_enter(struct sbi_domain *dom)
 	if (!dom_ctx)
 		return SBI_EINVAL;
 
+	rc = sbi_ctr_save(&ctx->ctr_ctx);
+	if (rc)
+		return rc;
+
 	/* Update target context's previous context to indicate the caller */
 	dom_ctx->prev_ctx = ctx;
 
@@ -468,7 +481,6 @@ int sbi_domain_context_exit(void)
 	}
 
 	dom_ctx = ctx->prev_ctx;
-	ctx->prev_ctx = NULL;
 
 	/* If no previous caller context */
 	if (!dom_ctx) {
@@ -492,6 +504,12 @@ int sbi_domain_context_exit(void)
 	if (!dom_ctx)
 		return SBI_ENOENT;
 
+	rc = sbi_ctr_save(&ctx->ctr_ctx);
+	if (rc)
+		return rc;
+
+	ctx->prev_ctx = NULL;
+
 	return switch_to_next_domain_context(ctx, dom_ctx);
 }
 
diff --git a/lib/sbi/sbi_hart.c b/lib/sbi/sbi_hart.c
index ae24720e..8b298345 100644
--- a/lib/sbi/sbi_hart.c
+++ b/lib/sbi/sbi_hart.c
@@ -14,6 +14,7 @@
 #include <sbi/sbi_bitops.h>
 #include <sbi/sbi_console.h>
 #include <sbi/sbi_csr_detect.h>
+#include <sbi/sbi_ctr.h>
 #include <sbi/sbi_error.h>
 #include <sbi/sbi_hart.h>
 #include <sbi/sbi_hart_pmp.h>
@@ -727,6 +728,8 @@ __pmp_skip:
 		__sbi_hart_update_extension(hfeatures,
 					SBI_HART_EXT_ZIHPM, true);
 
+	sbi_ctr_init(scratch);
+
 	/* Mark hart feature detection done */
 	hfeatures->detected = true;
 
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
