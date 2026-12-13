Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF8B5606A31D
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 06:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=23R9hFtf;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=zohomail.com header.i=@zohomail.com header.a=rsa-sha256 header.s=zm2022 header.b=EUUiv02T
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=kWb/k8aMv3uB7mJVgiX4v+gdvqMknoubcln74OdFeeg=; b=23R9hFtfJ8LqdzpGOgavEHM1Yr
	Zn1oVuAwKeaWIEGBwtJPKMO+vRWzPnonm6YyDcl7JPUE6CiDc4bd+VdsdtmJ2NLZcgJMe9VUPtqHJ
	4NwvWlvATLPIo+OOkL2zU7Wn6g4SSYd6iIw0t5Wcg3LcUh7Htp/5qsWRb3t2lYoFsLvLmkw59tsbg
	4LkwpRq+8Qv1jxDGyDpobFXsF1GUhJW7VD1QEYhLkoRn/9mGhZCV6WHlOgd1E2l603mnOO3NOPWz6
	DxWdTXGlTew6He7klWM/icGxPRoQguSoRaXENa4Sny7vrVjxMi/3rBB9UPMo/xAehAa9XyCtoJyac
	OB2/VxNQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFU-000000041UD-2qFL;
	Sun, 13 Dec 2026 06:39:56 +0000
Received: from sender5-pp-o94.zoho.com ([165.173.182.94])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcdFS-000000041Sh-0D0X
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 06:39:55 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797143981; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=G+0y1KlVl97yvfs6WWORwG0qWhzJJGcrDEXXhfh+PwV37PxWxs88+SxyOoKyhfgoFe4Et47TZVhAPH7rvvI2fY875rHBdCpG1i1sJnfxZi309He0ZA/IVj8S2yerIhUOdcXpElD4OBd0IRGTlkWozCRaUdvLqkirW3JlBVjc9Ps=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797143981; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=rzOCZ3nRRQWfU6fcohQe077qA/wnKD5LgvIgItF1OZw=; 
	b=MGVCqeQErdtGwaDsPtWw9vox53+im2TdbLCIrAr9raHo+TGrx3C5GcdHSuhb99xKbDt//pYYvDCCSGZHZzJcrtlfA/FBZuH8fXZhEA9UchbZBzkZzO2L5dPLVMR7bR+YBzQ0aj0IajYjWDiVRQ4NwDBmxX8WllyvHTZaM3VZ8zU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=zohomail.com;
	spf=pass  smtp.mailfrom=zhuxu_ran@zohomail.com;
	dmarc=pass header.from=<zhuxu_ran@zohomail.com>
DKIM-Signature: a=rsa-sha256; b=EUUiv02T9aaurjiak4vyYXYiDnbfyiMj/jqLKK6Us4ZAk8PRhVI/69N1NE4SFlVLQT0EBm0gFdaWNFnMrvfX6V0drIOuGt+iaHwa0X9CljTQin+fsPdayVs9WVVdBGDO4Esk2GexGuJrM2DuUdgWn9LIMolI6O+vYFIj09rY95g=; c=relaxed/relaxed; s=zm2022; d=zohomail.com; v=1; bh=rzOCZ3nRRQWfU6fcohQe077qA/wnKD5LgvIgItF1OZw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797143978616145.40851688348846;
	Sat, 12 Dec 2026 22:39:38 -0800 (PST)
From: Zhuxu Ran <zhuxu_ran@zohomail.com>
Date: Sun, 13 Dec 2026 14:38:59 +0800
Subject: [PATCH v2 4/5] platform: generic: nuclei: Add MATTRI PMA support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261213-dr1v90-non-cacheable-wip-v2-4-76fa0bb1b4b7@zohomail.com>
References: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
In-Reply-To: <20261213-dr1v90-non-cacheable-wip-v2-0-76fa0bb1b4b7@zohomail.com>
To: opensbi@lists.infradead.org
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, 
 Zhuxu Ran <zhuxu_ran@zohomail.com>
X-Mailer: b4 0.15.2
Feedback-ID: zu08011227d0a06d6d528bcf9727c9759e00007ea7b2322c8419b57e98b43a7b52b6577feb538864ceb30379:ZohoMail
X-Zoho-CM-AccountID: 475a6e82b6074d1cdb8624e432e1257a5f0812bb6089f487c4846d9f660201e2
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_223954_455382_93A53E9B 
X-CRM114-Status: GOOD (  15.94  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nuclei Memory Attribute Tag Registers (MATTRI) let M-mode firmware
configure physical memory attributes for address ranges. Marking
reserved DMA pools as non-cacheable keeps CPU accesses to those
buffers out of the cache on platforms without hardware DMA
coherency.

Use MATTRI to configure non-cacheable DMA pools described in
the boot device tree.

Signed-off-by: Zhuxu Ran <zhuxu_ran@zohomail.com>
---
 platform/generic/Kconfig                     |   1 +
 platform/generic/include/nuclei/nuclei_pma.h |  11 +++
 platform/generic/nuclei/Kconfig              |   9 +++
 platform/generic/nuclei/nuclei_pma.c         | 107 +++++++++++++++++++++++++++
 platform/generic/nuclei/objects.mk           |   7 ++
 5 files changed, 135 insertions(+)

diff --git a/platform/generic/Kconfig b/platform/generic/Kconfig
index f7ae5f0e..6f040034 100644
--- a/platform/generic/Kconfig
+++ b/platform/generic/Kconfig
@@ -137,6 +137,7 @@ config PLATFORM_MIPS_P8700_BOSTON
 
 source "$(OPENSBI_SRC_DIR)/platform/generic/andes/Kconfig"
 source "$(OPENSBI_SRC_DIR)/platform/generic/eswin/Kconfig"
+source "$(OPENSBI_SRC_DIR)/platform/generic/nuclei/Kconfig"
 source "$(OPENSBI_SRC_DIR)/platform/generic/tenstorrent/Kconfig"
 source "$(OPENSBI_SRC_DIR)/platform/generic/thead/Kconfig"
 
diff --git a/platform/generic/include/nuclei/nuclei_pma.h b/platform/generic/include/nuclei/nuclei_pma.h
new file mode 100644
index 00000000..58750fef
--- /dev/null
+++ b/platform/generic/include/nuclei/nuclei_pma.h
@@ -0,0 +1,11 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#ifndef __RISCV_NUCLEI_PMA_H__
+#define __RISCV_NUCLEI_PMA_H__
+
+int nuclei_pma_setup_dma_from_fdt(const void *fdt, unsigned int max_entries);
+
+#endif /* __RISCV_NUCLEI_PMA_H__ */
diff --git a/platform/generic/nuclei/Kconfig b/platform/generic/nuclei/Kconfig
new file mode 100644
index 00000000..560c2c90
--- /dev/null
+++ b/platform/generic/nuclei/Kconfig
@@ -0,0 +1,9 @@
+# SPDX-License-Identifier: BSD-2-Clause
+
+config NUCLEI_PMA
+	bool "Nuclei PMA support"
+	default n
+	help
+	  Nuclei processors provide Memory Attribute Tag Registers (MATTRI)
+	  to configure physical memory attributes (such as non-cacheable
+	  regions for coherent DMA) in M-mode.
diff --git a/platform/generic/nuclei/nuclei_pma.c b/platform/generic/nuclei/nuclei_pma.c
new file mode 100644
index 00000000..09e7b1e7
--- /dev/null
+++ b/platform/generic/nuclei/nuclei_pma.c
@@ -0,0 +1,107 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+ */
+
+#include <libfdt.h>
+#include <nuclei/nuclei.h>
+#include <nuclei/nuclei_pma.h>
+#include <sbi/riscv_asm.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_error.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+
+#define MATTRI_MAX_REGIONS	8
+#define MATTRI_MIN_REGION_SIZE	0x1000UL
+
+static const int mattri_base_csrs[MATTRI_MAX_REGIONS] = {
+	CSR_MATTRI0_BASE, CSR_MATTRI1_BASE, CSR_MATTRI2_BASE, CSR_MATTRI3_BASE,
+	CSR_MATTRI4_BASE, CSR_MATTRI5_BASE, CSR_MATTRI6_BASE, CSR_MATTRI7_BASE,
+};
+
+static const int mattri_mask_csrs[MATTRI_MAX_REGIONS] = {
+	CSR_MATTRI0_MASK, CSR_MATTRI1_MASK, CSR_MATTRI2_MASK, CSR_MATTRI3_MASK,
+	CSR_MATTRI4_MASK, CSR_MATTRI5_MASK, CSR_MATTRI6_MASK, CSR_MATTRI7_MASK,
+};
+
+static bool not_napot(unsigned long addr, unsigned long size)
+{
+	return ((size & (size - 1)) || (addr & (size - 1)));
+}
+
+static bool pma_entry_is_enabled(unsigned int entry_id)
+{
+	return csr_read_num(mattri_base_csrs[entry_id]) & MATTRI_BASE_ENA;
+}
+
+static int nuclei_pma_set(unsigned long addr, unsigned long size, u8 flags,
+			  unsigned int max_entries)
+{
+	unsigned long base_val, mask_val;
+	unsigned int entry_id;
+
+	if (size < MATTRI_MIN_REGION_SIZE || not_napot(addr, size))
+		return SBI_EINVAL;
+
+	for (entry_id = 0; entry_id < max_entries; entry_id++) {
+		if (!pma_entry_is_enabled(entry_id))
+			break;
+	}
+
+	if (entry_id == max_entries) {
+		sbi_printf("%s: all MATTRI entries have run out\n", __func__);
+		return SBI_ENOSPC;
+	}
+
+	mask_val = ~(size - 1) & MATTRI_ADDR_MASK;
+	base_val = (addr & MATTRI_ADDR_MASK) |
+		   (flags & MATTRI_BASE_FLAGS_MASK) | MATTRI_BASE_ENA;
+
+	csr_write_num(mattri_mask_csrs[entry_id], mask_val);
+	csr_write_num(mattri_base_csrs[entry_id], base_val);
+
+	return 0;
+}
+
+int nuclei_pma_setup_dma_from_fdt(const void *fdt, unsigned int max_entries)
+{
+	int parent, subnode, rc;
+	uint64_t addr, size;
+
+	if (!fdt || !max_entries || max_entries > MATTRI_MAX_REGIONS)
+		return SBI_EINVAL;
+
+	parent = fdt_path_offset(fdt, "/reserved-memory");
+	if (parent == -FDT_ERR_NOTFOUND)
+		return 0;
+	if (parent < 0)
+		return SBI_EINVAL;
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
+		rc = fdt_get_node_addr_size(fdt, subnode, 0, &addr, &size);
+		if (rc) {
+			sbi_printf("%s: invalid DMA pool reg in %s\n", __func__,
+				   fdt_get_name(fdt, subnode, NULL));
+			return SBI_EINVAL;
+		}
+
+		rc = nuclei_pma_set(addr, size, MATTRI_BASE_NOC, max_entries);
+		if (rc) {
+			sbi_printf("%s: failed to configure PMA for %s (%d)\n",
+				   __func__, fdt_get_name(fdt, subnode, NULL), rc);
+			return rc;
+		}
+	}
+
+	return subnode == -FDT_ERR_NOTFOUND ? 0 : SBI_EINVAL;
+}
diff --git a/platform/generic/nuclei/objects.mk b/platform/generic/nuclei/objects.mk
new file mode 100644
index 00000000..9efca52a
--- /dev/null
+++ b/platform/generic/nuclei/objects.mk
@@ -0,0 +1,7 @@
+#
+# SPDX-License-Identifier: BSD-2-Clause
+#
+# Copyright (c) 2026 Zhuxu Ran <zhuxu_ran@zohomail.com>
+#
+
+platform-objs-$(CONFIG_NUCLEI_PMA) += nuclei/nuclei_pma.o

-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
