Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF391606A31A
	for <opensbi@archiver.kernel.org>; Wed,  2 Dec 2026 14:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kOec/9tM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=MFdH30AI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bbTY6vxrydDCZmqpplE4jPtHJxMpzVrbuSGpLZDcfKo=; b=kOec/9tMvDwm7iLHCwpo7QtG5/
	MET0bgs1FDffRKq/4j8xxPkpu54OT+qjxekYd4F5ZakpuZJoq5TMjYvE0rb2pnFhvbUaR7oClIN4X
	OgzEZx/h64VPLoL/WMkFg7oB2A/jibXzI1p9fMTUc/tWDNngYMny3Jw0rlt8s5CP/q9OsNsxFr/4W
	mPskFZwOzsKSJdEnlz51bwr0QNHY5qFcanUuy032ikKXJGixVQgpH2IYbKHgvw5o48aL+HsxcxM78
	1kiB/1TwPFF6RHG1pKX1xdSIiycfaxxbteiUtMqmxYmQIBPY3CttopLB+vwVjpliq+PemyLAnzaHZ
	P7sF3Uwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlOK-0000000BlUf-24kW;
	Wed, 02 Dec 2026 14:33:04 +0000
Received: from sender6-pp-o98.zoho.com ([165.173.180.98])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlOG-0000000BlSM-1NBp
	for opensbi@lists.infradead.org;
	Wed, 02 Dec 2026 14:33:02 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1796221974; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=gFa56UTvk5qshCtt2p9tsMiQBOeTaI0Sw2t2ctxk14Y8nnblipU9yBwAwCmGXKYSR6DY0N4K7v8zWRQYe/n6Fc3cPUVPRc5u3qpB8DFH4JW9C5X+zAcwU3Lde2HX4QRDQhpmBh+3xmdc4W9a3Ug8OJlEOCZmzBLn8PEBjz2RX2A=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796221974; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nTDdKODGwz+AMMf+chUjsdBcEvH4jEe4KzS9uzh0yRA=; 
	b=ivA9Ps5f8KUIxyo31iOVcaCcTaF1CDwg9bYt0c9HFdfSXmmDYdqs4jCxaKln7jfP6Qwv510kotrHOVmOWylko9srw4iv7LliC+/BiHyZVRGolQ0401w4J1HYXHl0qfJAJtFZ2XsDlrVWeMOmJxL5PENv3kTv1+NRSgg2ZHi0ITI=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=MFdH30AIYFhFtPVNIUCOAWMwXmUYeAnNtvJOtV9R72LmYSwwNTOovkrZVf5MjAfv11xNViP5wVWQHPazoXN3L4AmjicvoTTy3f2L7IKdFJytFmNZ0F6uOrWrjjE3uRykxrnWYI5TOPL8VN3dANxBkrRnBFB9e1Acg1k7xFvz8yU=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=nTDdKODGwz+AMMf+chUjsdBcEvH4jEe4KzS9uzh0yRA=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796221961402506.2574136431605;
	Wed, 2 Dec 2026 06:32:41 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Wed, 02 Dec 2026 22:30:36 +0800
Subject: [PATCH 4/4] platform: generic: anlogic: Add DR1V90
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-dr1v90-non-cacheable-wip-v1-4-f0b131e4a207@zohomail.com>
References: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
In-Reply-To: <20261202-dr1v90-non-cacheable-wip-v1-0-f0b131e4a207@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu080112270fe27783eb50ac0fa27a664a00005e1122c0a5cbecbfe3e803040952a5b817bef02346bee953f2:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_063300_439731_C7828895 
X-CRM114-Status: GOOD (  19.72  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add initial support for Anlogic DR1V90 SoC, including clock source
selection, cache initialization, and non-cacheable DMA PMA setup from
device tree /reserved-memory nodes. Also merge ACLINT M-mode region
and enable single firmware region to fit within 8 hardware PMP entries.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 platform/generic/Kconfig            |   4 +
 platform/generic/anlogic/dr1v90.c   | 402 ++++++++++++++++++++++++++++++++++++
 platform/generic/anlogic/objects.mk |   8 +
 platform/generic/configs/defconfig  |   1 +
 4 files changed, 415 insertions(+)

diff --git a/platform/generic/Kconfig b/platform/generic/Kconfig
index f7ae5f0e..02090f7a 100644
--- a/platform/generic/Kconfig
+++ b/platform/generic/Kconfig
@@ -47,6 +47,10 @@ config PLATFORM_ANDES_QILAI
 	select ANDES_SBI
 	default n
 
+config PLATFORM_ANLOGIC_DR1V90
+	bool "Anlogic DR1V90 support"
+	default n
+
 config PLATFORM_ESWIN_EIC770X
 	bool "ESWIN EIC770X support"
 	default n
diff --git a/platform/generic/anlogic/dr1v90.c b/platform/generic/anlogic/dr1v90.c
new file mode 100644
index 00000000..ee08a157
--- /dev/null
+++ b/platform/generic/anlogic/dr1v90.c
@@ -0,0 +1,402 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#include <libfdt.h>
+#include <nuclei/nuclei.h>
+#include <platform_override.h>
+#include <sbi/riscv_asm.h>
+#include <sbi/riscv_barrier.h>
+#include <sbi/riscv_io.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_csr_detect.h>
+#include <sbi/sbi_domain.h>
+#include <sbi/sbi_error.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+
+#define CCM_SUEN_ENABLE		(CCM_SUEN_UEN | CCM_SUEN_SEN |			\
+				 CCM_SUEN_UINVEN | CCM_SUEN_SINVEN |		\
+				 CCM_SUEN_UINVLEN | CCM_SUEN_SINVLEN |		\
+				 CCM_SUEN_UWBALLEN | CCM_SUEN_SWBALLEN)
+#define CSR_CACHE_ENABLE	(MCACHE_CTL_IC_EN | MCACHE_CTL_IC_PF_EN |	\
+				 MCACHE_CTL_IC_CANCEL_EN | MCACHE_CTL_DC_EN)
+
+/* Timer unit */
+#define TIMER_ADDR		0x68030000
+
+#define TIMER_MTIMECTL_OFFSET	0xff8
+#define TIMER_MTIMECTL_CLKSRC	BIT(2)
+
+#define TIMER_MMODE_SIZE	0xd000
+#define TIMER_MMODE_ALIGN	0x1000
+
+static inline bool not_napot(unsigned long addr, unsigned long size)
+{
+	return ((size & (size - 1)) || (addr & (size - 1)));
+}
+
+static unsigned long read_mattri_base(unsigned int entry_id, bool *implemented)
+{
+	struct sbi_trap_info trap = { 0 };
+	unsigned long val = 0;
+
+	switch (entry_id) {
+	case 0:
+		val = csr_read_allowed(CSR_MATTRI0_BASE, &trap);
+		break;
+	case 1:
+		val = csr_read_allowed(CSR_MATTRI1_BASE, &trap);
+		break;
+	case 2:
+		val = csr_read_allowed(CSR_MATTRI2_BASE, &trap);
+		break;
+	case 3:
+		val = csr_read_allowed(CSR_MATTRI3_BASE, &trap);
+		break;
+	case 4:
+		val = csr_read_allowed(CSR_MATTRI4_BASE, &trap);
+		break;
+	case 5:
+		val = csr_read_allowed(CSR_MATTRI5_BASE, &trap);
+		break;
+	case 6:
+		val = csr_read_allowed(CSR_MATTRI6_BASE, &trap);
+		break;
+	case 7:
+		val = csr_read_allowed(CSR_MATTRI7_BASE, &trap);
+		break;
+	default:
+		if (implemented)
+			*implemented = false;
+		return 0;
+	}
+
+	if (implemented)
+		*implemented = !trap.cause;
+
+	return trap.cause ? 0 : val;
+}
+
+static unsigned long read_mattri_mask(unsigned int entry_id, bool *implemented)
+{
+	struct sbi_trap_info trap = { 0 };
+	unsigned long val = 0;
+
+	switch (entry_id) {
+	case 0:
+		val = csr_read_allowed(CSR_MATTRI0_MASK, &trap);
+		break;
+	case 1:
+		val = csr_read_allowed(CSR_MATTRI1_MASK, &trap);
+		break;
+	case 2:
+		val = csr_read_allowed(CSR_MATTRI2_MASK, &trap);
+		break;
+	case 3:
+		val = csr_read_allowed(CSR_MATTRI3_MASK, &trap);
+		break;
+	case 4:
+		val = csr_read_allowed(CSR_MATTRI4_MASK, &trap);
+		break;
+	case 5:
+		val = csr_read_allowed(CSR_MATTRI5_MASK, &trap);
+		break;
+	case 6:
+		val = csr_read_allowed(CSR_MATTRI6_MASK, &trap);
+		break;
+	case 7:
+		val = csr_read_allowed(CSR_MATTRI7_MASK, &trap);
+		break;
+	default:
+		if (implemented)
+			*implemented = false;
+		return 0;
+	}
+
+	if (implemented)
+		*implemented = !trap.cause;
+
+	return trap.cause ? 0 : val;
+}
+
+static bool write_mattri_base(unsigned int entry_id, unsigned long val)
+{
+	struct sbi_trap_info trap = { 0 };
+
+	switch (entry_id) {
+	case 0:
+		csr_write_allowed(CSR_MATTRI0_BASE, &trap, val);
+		break;
+	case 1:
+		csr_write_allowed(CSR_MATTRI1_BASE, &trap, val);
+		break;
+	case 2:
+		csr_write_allowed(CSR_MATTRI2_BASE, &trap, val);
+		break;
+	case 3:
+		csr_write_allowed(CSR_MATTRI3_BASE, &trap, val);
+		break;
+	case 4:
+		csr_write_allowed(CSR_MATTRI4_BASE, &trap, val);
+		break;
+	case 5:
+		csr_write_allowed(CSR_MATTRI5_BASE, &trap, val);
+		break;
+	case 6:
+		csr_write_allowed(CSR_MATTRI6_BASE, &trap, val);
+		break;
+	case 7:
+		csr_write_allowed(CSR_MATTRI7_BASE, &trap, val);
+		break;
+	default:
+		return false;
+	}
+
+	return !trap.cause;
+}
+
+static bool write_mattri_mask(unsigned int entry_id, unsigned long val)
+{
+	struct sbi_trap_info trap = { 0 };
+
+	switch (entry_id) {
+	case 0:
+		csr_write_allowed(CSR_MATTRI0_MASK, &trap, val);
+		break;
+	case 1:
+		csr_write_allowed(CSR_MATTRI1_MASK, &trap, val);
+		break;
+	case 2:
+		csr_write_allowed(CSR_MATTRI2_MASK, &trap, val);
+		break;
+	case 3:
+		csr_write_allowed(CSR_MATTRI3_MASK, &trap, val);
+		break;
+	case 4:
+		csr_write_allowed(CSR_MATTRI4_MASK, &trap, val);
+		break;
+	case 5:
+		csr_write_allowed(CSR_MATTRI5_MASK, &trap, val);
+		break;
+	case 6:
+		csr_write_allowed(CSR_MATTRI6_MASK, &trap, val);
+		break;
+	case 7:
+		csr_write_allowed(CSR_MATTRI7_MASK, &trap, val);
+		break;
+	default:
+		return false;
+	}
+
+	return !trap.cause;
+}
+
+static inline bool is_pma_entry_implemented(unsigned int entry_id)
+{
+	bool implemented = false;
+
+	read_mattri_base(entry_id, &implemented);
+	return implemented;
+}
+
+static inline bool is_pma_entry_disable(unsigned int entry_id)
+{
+	return !(read_mattri_base(entry_id, NULL) & NUCLEI_PMA_ENA);
+}
+
+static void decode_pma_entry(unsigned int entry_id, unsigned long *start,
+			     unsigned long *size)
+{
+	unsigned long base_val, mask_val;
+
+	base_val = read_mattri_base(entry_id, NULL);
+	mask_val = read_mattri_mask(entry_id, NULL) & NUCLEI_PMA_ADDR_MASK;
+
+	*start = base_val & NUCLEI_PMA_ADDR_MASK;
+	*size = mask_val ? (mask_val & (~mask_val + 1)) : 0;
+}
+
+static bool has_pma_region_overlap(unsigned long start, unsigned long size)
+{
+	unsigned long _start, _size, _end, end;
+
+	end = start + size - 1;
+	for (unsigned int i = 0; i < NUCLEI_MAX_PMA_REGIONS; i++) {
+		if (!is_pma_entry_implemented(i) || is_pma_entry_disable(i))
+			continue;
+
+		decode_pma_entry(i, &_start, &_size);
+		if (!_size)
+			continue;
+		_end = _start + _size - 1;
+
+		if (MAX(start, _start) <= MIN(end, _end)) {
+			sbi_printf(
+				"ERROR %s(): %#lx ~ %#lx overlaps with PMA%u: %#lx ~ %#lx\n",
+				__func__, start, end, i, _start, _end);
+			return true;
+		}
+	}
+
+	return false;
+}
+
+static int dr1v90_pma_set(unsigned long addr, unsigned long size, u8 flags)
+{
+	unsigned long base_val, mask_val;
+	unsigned int entry_id;
+
+	if (size < NUCLEI_PMA_GRANULARITY || not_napot(addr, size) ||
+	    !(flags & NUCLEI_PMA_ENA))
+		return SBI_EINVAL;
+
+	if (has_pma_region_overlap(addr, size))
+		return SBI_EINVAL;
+
+	for (entry_id = 0; entry_id < NUCLEI_MAX_PMA_REGIONS; entry_id++) {
+		if (!is_pma_entry_implemented(entry_id))
+			continue;
+
+		if (is_pma_entry_disable(entry_id))
+			break;
+	}
+
+	if (entry_id == NUCLEI_MAX_PMA_REGIONS) {
+		sbi_printf("ERROR %s(): All PMA entries have run out\n",
+			   __func__);
+		return SBI_ENOSPC;
+	}
+
+	mask_val = ~(size - 1) & NUCLEI_PMA_ADDR_MASK;
+	base_val = (addr & NUCLEI_PMA_ADDR_MASK) |
+		   (flags & NUCLEI_PMA_FLAGS_MASK);
+
+	/* Nuclei PMA hardware requires writing MASK before BASE. */
+	if (!write_mattri_mask(entry_id, mask_val) ||
+	    !write_mattri_base(entry_id, base_val) ||
+	    read_mattri_base(entry_id, NULL) != base_val) {
+		sbi_printf("ERROR %s(): Failed to set MATTRI%u\n",
+			   __func__, entry_id);
+		return SBI_EINVAL;
+	}
+
+	return 0;
+}
+
+static int dr1v90_pma_setup_from_fdt(const void *fdt)
+{
+	int parent, subnode, index, rc;
+	uint64_t addr, size;
+
+	if (!fdt)
+		return SBI_EINVAL;
+
+	parent = fdt_path_offset(fdt, "/reserved-memory");
+	if (parent < 0)
+		return 0;
+
+	fdt_for_each_subnode(subnode, fdt, parent) {
+		if (!fdt_node_is_enabled(fdt, subnode))
+			continue;
+
+		if (fdt_node_check_compatible(fdt, subnode, "shared-dma-pool"))
+			continue;
+
+		if (!fdt_getprop(fdt, subnode, "no-map", NULL))
+			continue;
+
+		for (index = 0;
+		     fdt_get_node_addr_size(fdt, subnode, index,
+					    &addr, &size) == 0;
+		     index++) {
+			if (!size)
+				continue;
+
+			rc = dr1v90_pma_set((unsigned long)addr,
+					    (unsigned long)size,
+					    NUCLEI_PMA_ENA |
+					    NUCLEI_PMA_TYPE_NC);
+			if (rc)
+				return rc;
+		}
+	}
+
+	return 0;
+}
+
+static int dr1v90_early_init(bool cold_boot)
+{
+	int rc;
+
+	rc = generic_early_init(cold_boot);
+	if (rc)
+		return rc;
+
+	if (cold_boot) {
+		/* For the Timer m-mode region */
+		rc = sbi_domain_root_add_memrange(TIMER_ADDR, TIMER_MMODE_SIZE,
+						  TIMER_MMODE_ALIGN,
+						  (SBI_DOMAIN_MEMREGION_MMIO |
+						   SBI_DOMAIN_MEMREGION_M_READABLE |
+						   SBI_DOMAIN_MEMREGION_M_WRITABLE));
+		if (rc)
+			return rc;
+	}
+
+	return 0;
+}
+
+static int dr1v90_final_init(bool cold_boot)
+{
+	void *mtimectl = (void *)(TIMER_ADDR + TIMER_MTIMECTL_OFFSET);
+	u32 val;
+	int rc;
+
+	if (cold_boot) {
+		/* Configure non-cacheable DMA regions before enabling cache */
+		rc = dr1v90_pma_setup_from_fdt(fdt_get_address());
+		if (rc)
+			return rc;
+
+		/* Select core_aon_clk as clock source */
+		val = readl(mtimectl);
+		writel(val | TIMER_MTIMECTL_CLKSRC, mtimectl);
+
+		/* Enable cache */
+		mb();
+		csr_write(CSR_MCACHE_CTL, CSR_CACHE_ENABLE);
+		mb();
+
+		/* Enable CCM operations in S/U mode */
+		csr_write(CSR_CCM_SUEN, CCM_SUEN_ENABLE);
+	}
+
+	return generic_final_init(cold_boot);
+}
+
+static bool dr1v90_single_fw_region(void)
+{
+	return true;
+}
+
+static int dr1v90_platform_init(const void *fdt, int nodeoff,
+				const struct fdt_match *match)
+{
+	generic_platform_ops.early_init = dr1v90_early_init;
+	generic_platform_ops.final_init = dr1v90_final_init;
+	generic_platform_ops.single_fw_region = dr1v90_single_fw_region;
+
+	return 0;
+}
+
+static const struct fdt_match anlogic_dr1v90_match[] = {
+	{ .compatible = "anlogic,dr1v90" },
+	{ /* sentinel */ },
+};
+
+const struct fdt_driver anlogic_dr1v90 = {
+	.match_table	= anlogic_dr1v90_match,
+	.init		= dr1v90_platform_init,
+};
diff --git a/platform/generic/anlogic/objects.mk b/platform/generic/anlogic/objects.mk
new file mode 100644
index 00000000..23b5da84
--- /dev/null
+++ b/platform/generic/anlogic/objects.mk
@@ -0,0 +1,8 @@
+#
+# SPDX-License-Identifier: BSD-2-Clause
+#
+# Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+#
+
+carray-platform_override_modules-$(CONFIG_PLATFORM_ANLOGIC_DR1V90) += anlogic_dr1v90
+platform-objs-$(CONFIG_PLATFORM_ANLOGIC_DR1V90) += anlogic/dr1v90.o
diff --git a/platform/generic/configs/defconfig b/platform/generic/configs/defconfig
index 750ad5a9..d6e832e9 100644
--- a/platform/generic/configs/defconfig
+++ b/platform/generic/configs/defconfig
@@ -1,6 +1,7 @@
 CONFIG_PLATFORM_ALLWINNER_D1=y
 CONFIG_PLATFORM_ANDES_AE350=y
 CONFIG_PLATFORM_ANDES_QILAI=y
+CONFIG_PLATFORM_ANLOGIC_DR1V90=y
 CONFIG_PLATFORM_ESWIN_EIC770X=y
 CONFIG_PLATFORM_METANOIA_MT2824=y
 CONFIG_PLATFORM_OPENHWGROUP_ARIANE=y

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
