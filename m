Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C3B606A31C
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wziYqGKl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=GqX9olt0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=OReffj6d
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nUC+YWMccmUIPnUOovTJveC/UDZAMnLdU8s937jA+vk=; b=wziYqGKlP+2f11CbTjieVwXnNV
	oh+dPqOcIB3BegptmhffiLKnvBnXA5KPUizoQAMWmE3Te7sPMvl4KqB23yqtLNXjUB6mXh8MnnK3q
	yVUA3tus8Fa8QoQWr8BpZY1yWWmiWF9ONZYm6WACaiy7Bjdu0W2HiUBhABjruK76wAvo4gAOTUpHg
	OAC2NQTy3R936VSY/SCL7bt1/av1Cq4ScxrSAdeZFUH+bbuXMNR/agshYTw7ZLcE13atQdL8BLQ9l
	0Giu3YFU7/9MatDScNigyRVy0uewJ6tNSVAW668h0gNAxMKs1s5CL1PY9msF84j146x02sk9HO++p
	0i1uF5WQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNV-000000045PC-3Oti;
	Mon, 30 Nov 2026 10:12:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNQ-000000045IC-3xDy
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:12:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=5ekzM1u/PtVammAlxksy7RE4p2lvVKOF4Wo3RRZzQUY=; b=GqX9olt0G1iOQKmZlMzSveEUro
	LJKSyIRRgRYTfFtN6c57UXm6hC+8nHKG9Fw39GiM/GjKFU4zU7/m2E8GMRdcsWnub+g5fz40w93yo
	SHSuGfY4LCPqUaIESZM5gxxE7PUHvgGe6utqW90pGdZU8NazdhoJMJt1IRvttsS2k7FZiyM+JgL3O
	7r7GtG7Q5i0Fw1nXniokprE6GRgNMm9XSR1O/Vq2lvUDxVsxaEGYXmZQ//lTuLdWNl6nRh47eOOEG
	T16UI6FGxNYev6TjYyAMzh2RB+q3B06ZuHGpRR0E+3uwX9o93iw63kMKVc0hf3hVlzRqKHAUYg6Dj
	f2Vka8rw==;
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNO-00000009kye-0kTD
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:51 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8b32bc605d9so4862955b3a.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033568; x=1796638368; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ekzM1u/PtVammAlxksy7RE4p2lvVKOF4Wo3RRZzQUY=;
        b=OReffj6dUiF0wz2YU2ICMsrF96TGNyd4BtoUhV3T9re0sgfBXWoU/Yzcjlu4x3LAJe
         qs4emDGSsn3k5OSPsmWzxv1fUGJnuRQx0rvmHjE+WgQ/ePJijZbVA2BTYEcZG7gPYUi4
         NLAawxGrO747AittmemHERKQXtZpSTvMnPaB8/Ts4USJlPOR3re8fu+yhAcKwUzf/jO/
         m7B4aI0WJhce5NF6brDOgiEFD7Ma6EZW6VCQdz0yMZGvBt5lmDDb0Z4l/TWvEoDOpaRH
         iqDXN1kA640+xwxma4KHCyKJGomwv2wqrKObU3uzNbBuj07lKLzxYNB+zY3M3l91vfZN
         o+EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033568; x=1796638368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ekzM1u/PtVammAlxksy7RE4p2lvVKOF4Wo3RRZzQUY=;
        b=O+JnN9GjpuXX5FBHnMw+LP7LxufE2X9vQF+WcwlyOzYqOryDtTMAtIUbTTeHrnbpOK
         yAKt5YhQw3TpqdwgKKTQvCx6o507PQBJytZb/FQY/ak5dNrfnGy8B/itQRJyKezGbiud
         fmI9VOcufbrMylogUm7b32dD3QjZ57yxrYSs2CCZgew1mW9qtK54lktC9QfvFLcWajbu
         2RFcYRP3uomrFmvwa1FZ8+/53FuN31NO28YiCBsAJyB8EpeBOcTKcU14uMnB5PE49+Zd
         z7/DNm7NoXIej/iyMFUaiYrliLTSoa2vIkGDFHwZLZbiasc4Pi8n2UYyL94XUVL7WEM3
         38gQ==
X-Gm-Message-State: APuU4Z9H3VcM0tYL21UA0AT3Lvy0g2TcNZj3S1wnNhcm9BTjaPulXb6A
	1bvGPKXVisKtOVIV17cQqBUGF6x/x0DnSwu21UFLNLNOXWzOxCJvKaGQPZLntz1kFpPohUh/1Hs
	KhKoqsTbIFfXewMw89GldtaeLcNKG0B1x5BwgisIJZ32ZCVhMI+FE6cT8eqER4Q3QOCwfo/4n1N
	FhSrQft5RTQSnGII2sYV7/cnaAvf9JHp5GQUY2dhGQDSvcXqr0RkxEsg==
X-Gm-Gg: AZFdTZdLVSrtZ3ENkkbfIoQazywkDIkQW41Cu4bcacs6eNbkOvq4zGn3hBDGJiQ/5uc
	pMS52rv90vNXumj3+028UZZV8/MEWM43fhBxLf+BkwDpXcOwRpjrT7BQjCDnG/D2bAFrtwgDjW+
	kJOkiqbPdS71/L33xWlQZzCq5k/qceCpUYpKeTaJSfgA5hql1sU1yw9TDQxy+lgGD9cvRfCWPCh
	tLUZ4WI1NP8AB1Me1CiW6nUAvnBhWTtTemerZJE0LdvBkTTmx3BDu0K9pUTT8elup0j6QJsn8Yf
	PUjFX4+zfCzaeRZwq2m8Mo+tM0qOpZmF8MH3vkLEEPKqLgj5V0pggMjwmaMZnlUtPGQVg32fZ0W
	MAel2z13RDvGipmUEvjevwZZx8l38N9pfe6jA8Xfw/tTN11Yw1d/6l/Kjac+mAkn6xcvCaqEIXM
	bKPExZYF3XxP8rHAon0NywPrHXfmD9Ymk30bJlikD6VE+aNTDNSH0IS0ge5+q4hem8yi7kYeM8s
	e5fjW/jPGGDJOJc5en/LA5VVjY7O/qvFvZVSpgBSEBTzzQPzY7xs1SUC85tjq2+ldjH6R6aPqWZ
	EQSVTFKZrwuF+4VLir9NZamdqszWYadJSjD7/GTcwdFFmaGz
X-Received: by 2002:a17:90b:4c4c:b0:3b3:ab74:cc9a with SMTP id 98e67ed59e1d1-3b41c55a3f1mr32485186a91.0.1796033567503;
        Mon, 30 Nov 2026 02:12:47 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde9bb05981sm12026275a12.26.2026.11.30.02.12.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:47 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 20/23] platform: generic: sifive: enforce static PMP regions
Date: Mon, 30 Nov 2026 18:11:44 +0800
Message-Id: <20261130101147.3270879-21-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101250_222608_E0C2D71A 
X-CRM114-Status: GOOD (  20.64  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Program PMA_UNSAFE ranges into the lowest PMP entries using locked
NAPOT or TOR encodings without R/W/X permissions. Place domain and
temporary mappings after these entries so static matches take priority.

Check that the static entries fit in the implemented PMP entries, and
check grain alignment and address representability, before any PMP
write so that no PMP CSR beyond the implemented count is touched.
Reject conflicting locked entries in the reserved slots, skip matching
entries, verify new writes.

On Smepmp, enable and verify mseccfg.RLB before programming. RLB remains
enabled for dynamic PMP updates, so the lock bits do not prevent later
rewrites.

Enforce static entries on cold and warm initialization. Register the
highest-rated sifive_pmp provider on cold boot only after enforcement
succeeds. Its callbacks preserve the reserved prefix and delegate
domain and temporary mappings to the start-aware PMP APIs.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
---
 platform/generic/sifive/sifive_pmp.c | 258 ++++++++++++++++++++++++++-
 1 file changed, 254 insertions(+), 4 deletions(-)

diff --git a/platform/generic/sifive/sifive_pmp.c b/platform/generic/sifive/sifive_pmp.c
index 8300c4f9..1717b471 100644
--- a/platform/generic/sifive/sifive_pmp.c
+++ b/platform/generic/sifive/sifive_pmp.c
@@ -5,11 +5,18 @@
  */
 
 #include <libfdt.h>
+#include <sbi/riscv_asm.h>
+#include <sbi/riscv_encoding.h>
 #include <sbi/sbi_console.h>
+#include <sbi/sbi_domain.h>
 #include <sbi/sbi_error.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_hart_pmp.h>
+#include <sbi/sbi_hart_protection.h>
 #include <sbi/sbi_heap.h>
 #include <sbi/sbi_math.h>
 #include <sbi/sbi_pmp.h>
+#include <sbi/sbi_scratch.h>
 #include <sbi/sbi_string.h>
 #include <sbi_utils/fdt/fdt_helper.h>
 
@@ -161,19 +168,262 @@ malformed:
 	return SBI_EFAIL;
 }
 
+/*
+ * Encode the PMP entries of @region into @pmp and return their count.
+ * A NAPOT region takes one entry. A TOR region takes one entry when it
+ * starts at address zero, otherwise a lower-bound entry (A=OFF) followed
+ * by the upper-bound TOR entry.
+ */
+static int
+sifive_pmp_encode_region(const struct sifive_pmp_unsafe_region *region,
+			 pmp_t pmp[2])
+{
+	pmp_t *upper = pmp;
+	int rc;
+
+	if (region->napot) {
+		rc = sbi_pmp_encode(pmp, PMP_L, region->base, region->order);
+		return rc ? rc : 1;
+	}
+
+	if (region->base) {
+		pmp[0].cfg = PMP_L;
+		pmp[0].addr = region->base >> PMP_SHIFT;
+		upper = &pmp[1];
+	}
+	upper->cfg = PMP_L | PMP_A_TOR;
+	upper->addr = region->end >> PMP_SHIFT;
+
+	return region->entries;
+}
+
+/* Return true if PMP entry @idx already holds @expected. */
+static bool sifive_pmp_entry_matches(struct sbi_scratch *scratch,
+				     unsigned int idx, const pmp_t *expected)
+{
+	pmp_t actual;
+	unsigned long addr_mask = sbi_hart_pmp_addr_mask(scratch);
+
+	if (sbi_hart_pmp_read(&actual, idx))
+		return false;
+	if (actual.cfg != expected->cfg ||
+	    !sbi_pmp_addr_matches(actual.addr, expected->addr, addr_mask))
+		return false;
+
+	return true;
+}
+
+/*
+ * Check that every region can be encoded for this hart and that no
+ * locked PMP entry conflicts with it. Read-only: no CSR is written.
+ */
+static int sifive_pmp_check_regions(struct sbi_scratch *scratch)
+{
+	unsigned int grain_log2, i, idx = 0;
+	unsigned long addr_mask, grain;
+	pmp_t pmp[2], actual;
+	int j, n;
+
+	grain_log2 = sbi_hart_pmp_log2gran(scratch);
+	addr_mask = sbi_hart_pmp_addr_mask(scratch);
+	if (grain_log2 >= BITS_PER_LONG) {
+		sbi_printf("sifive_pmp: unsupported PMP grain 2^%u\n",
+			   grain_log2);
+		return SBI_EFAIL;
+	}
+	grain = 1UL << grain_log2;
+
+	for (i = 0; i < unsafe_region_count; i++) {
+		struct sifive_pmp_unsafe_region *region = &unsafe_regions[i];
+		unsigned long size = region->end - region->base;
+
+		if ((region->base & (grain - 1)) || (size & (grain - 1))) {
+			sbi_printf("sifive_pmp: region %#lx-%#lx is not "
+				   "PMP-grain aligned\n",
+				   region->base, region->end - 1);
+			return SBI_EFAIL;
+		}
+
+		n = sifive_pmp_encode_region(region, pmp);
+		if (n < 0)
+			goto fail;
+		for (j = 0; j < n; j++)
+			if (!sbi_pmp_addr_fits(pmp[j].addr, addr_mask))
+				goto fail;
+		if (region->napot &&
+		    !sbi_pmp_range_matches(&pmp[0], addr_mask, region->base,
+					   region->order))
+			goto fail;
+
+		/* Reject conflicting locked entries before any write. */
+		for (j = 0; j < n; j++, idx++) {
+			if (sbi_hart_pmp_read(&actual, idx) ||
+			    ((actual.cfg & PMP_L) &&
+			     (actual.cfg != pmp[j].cfg ||
+			      !sbi_pmp_addr_matches(actual.addr, pmp[j].addr,
+						    addr_mask))))
+				goto locked_entry;
+		}
+	}
+
+	return 0;
+
+fail:
+	sbi_printf("sifive_pmp: region %#lx-%#lx cannot be encoded as PMP\n",
+		   unsafe_regions[i].base, unsafe_regions[i].end - 1);
+	return SBI_EFAIL;
+
+locked_entry:
+	sbi_printf("sifive_pmp: locked PMP entry %u conflicts "
+		   "with region %#lx-%#lx\n",
+		   idx, unsafe_regions[i].base, unsafe_regions[i].end - 1);
+	return SBI_EFAIL;
+}
+
+static int static_pmp_enforce(struct sbi_scratch *scratch)
+{
+	unsigned int pmp_count;
+	bool smepmp;
+	unsigned int i, idx;
+	pmp_t pmp[2];
+	int rc, j, n;
+
+	if (!unsafe_region_entries)
+		return 0;
+
+	pmp_count = sbi_hart_pmp_count(scratch);
+	smepmp = sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP);
+
+	if (unsafe_region_entries > pmp_count) {
+		sbi_printf("sifive_pmp: %u PMP entries available, %u required "
+			   "for static regions\n",
+			   pmp_count, unsafe_region_entries);
+		return SBI_EFAIL;
+	}
+
+	if (smepmp) {
+		csr_set(CSR_MSECCFG, MSECCFG_RLB);
+		if (!(csr_read(CSR_MSECCFG) & MSECCFG_RLB)) {
+			sbi_printf("sifive_pmp: cannot set "
+				   "mseccfg.RLB\n");
+			return SBI_EFAIL;
+		}
+	}
+
+	rc = sifive_pmp_check_regions(scratch);
+	if (rc)
+		return rc;
+
+	for (i = 0, idx = 0; i < unsafe_region_count; i++) {
+		struct sifive_pmp_unsafe_region *region = &unsafe_regions[i];
+
+		n = sifive_pmp_encode_region(region, pmp);
+		if (n < 0)
+			return n;
+
+		for (j = 0; j < n; j++, idx++) {
+			if (sifive_pmp_entry_matches(scratch, idx, &pmp[j]))
+				continue;
+
+			rc = sbi_hart_pmp_write_verified(idx, &pmp[j]);
+			if (rc) {
+				sbi_printf("sifive_pmp: write failed "
+					   "%#lx-%#lx\n",
+					   region->base, region->end - 1);
+				return rc;
+			}
+		}
+	}
+
+	sbi_hart_pmp_fence();
+
+	return 0;
+}
+
+static int sifive_pmp_configure(struct sbi_scratch *scratch,
+				struct sbi_domain *dom)
+{
+	bool smepmp = sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP);
+	int rc;
+
+	rc = static_pmp_enforce(scratch);
+	if (rc) {
+		if (smepmp) {
+			sbi_printf("sifive_pmp: Smepmp region "
+				   "synchronization failed for domain %s\n",
+				   dom->name);
+			sbi_hart_hang();
+		}
+		return rc;
+	}
+
+	return smepmp ? sbi_hart_smepmp_configure(scratch, dom,
+						  unsafe_region_entries) :
+			sbi_hart_oldpmp_configure(scratch, dom,
+						  unsafe_region_entries);
+}
+
+static void sifive_pmp_unconfigure(struct sbi_scratch *scratch,
+				   struct sbi_domain *dom)
+{
+	sbi_hart_pmp_unconfigure(scratch, dom, unsafe_region_entries);
+}
+
+static int sifive_pmp_temp_map_range(struct sbi_scratch *scratch,
+				     unsigned long addr, unsigned long size)
+{
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP))
+		return 0;
+
+	return sbi_hart_smepmp_temp_map_range(scratch, addr, size,
+					      unsafe_region_entries);
+}
+
+static int sifive_pmp_temp_unmap_range(struct sbi_scratch *scratch,
+				       unsigned long addr, unsigned long size)
+{
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMEPMP))
+		return 0;
+
+	return sbi_hart_smepmp_temp_unmap_range(scratch, addr, size,
+						unsafe_region_entries);
+}
+
+static struct sbi_hart_protection sifive_pmp_protection = {
+	.name = "sifive_pmp",
+	.rating = -1UL,
+	.type = SBI_HART_PROTECTION_TYPE_MEMORY,
+	.configure = sifive_pmp_configure,
+	.unconfigure = sifive_pmp_unconfigure,
+	.temp_map_range = sifive_pmp_temp_map_range,
+	.temp_unmap_range = sifive_pmp_temp_unmap_range,
+};
+
 int sifive_pmp_init(bool cold_boot)
 {
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
 	int rc;
 
-	if (!cold_boot)
+	if (cold_boot) {
+		rc = sifive_pmp_parse_regions(fdt_get_address());
+		if (rc || !unsafe_region_entries)
+			return rc;
+	} else if (!unsafe_region_entries) {
 		return 0;
+	}
 
-	rc = sifive_pmp_parse_regions(fdt_get_address());
+	rc = static_pmp_enforce(scratch);
 	if (rc)
 		return rc;
 
-	sbi_printf("SiFive static PMP : %u PMP entries needed\n",
-		   unsafe_region_entries);
+	if (cold_boot) {
+		rc = sbi_hart_protection_register(&sifive_pmp_protection);
+		if (rc)
+			return rc;
+		sbi_printf("SiFive static PMP : %u PMP entries locked at "
+			   "PMP[0..%u]\n",
+			   unsafe_region_entries, unsafe_region_entries - 1);
+	}
 
 	return 0;
 }
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
