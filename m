Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2125606A325
	for <opensbi@archiver.kernel.org>; Mon, 30 Nov 2026 10:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YUMRF0uE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=qS9VU/Q3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=cP9oBoS9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pd494ZFZ/90JaB9CbnIv8tIu3/pkg8sokO4RiJ3IheM=; b=YUMRF0uEdW30b4II15eR4Y/NXE
	XMO87UjNwOc2IsUA5becMoV5JdZxChnz/D+5CyYNMfAoy+6yLx5SijJQ830XsP+4e7KMTl7cgK9Ps
	6M88Fj5tcDnjdKtF8JsABXpp6+QI6yPVzlgCLfguaMKPLLnMvfzbmsgJOhaC9xpPwgl2JBpWl8U4o
	AXnAs3CXoERf/MaDFN+689NBRxZbMv4yIaBSPACWclGcOnPuyGEvWbfZdZBxTHd+j2iL6+hGZz/KT
	BC5AL9zAfcw+lahOrGKeNnHnQxOt42I0vR7Y6zAkSUacbaYWS22yNnRXAoP9CvQ+FHgiajaH5pS9u
	EpSiIhuA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNV-000000045OY-2W8q;
	Mon, 30 Nov 2026 10:12:57 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNN-000000045Gx-448a
	for opensbi@bombadil.infradead.org;
	Mon, 30 Nov 2026 10:12:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=h4lpfDQvHmNTRHGUaBXxn1SkCa/KPDm5pxisieT7WaY=; b=qS9VU/Q3lPfzAeZ+CVfAFYsqfK
	p6IMVUXZxWeuKrJCUBlchgkMnLi1AMGy5fs9sbtrAuoMmuN/U0Ei7OnQ0MuBq9JCTBrRGG/0FjCcH
	7Zr5ZvmHvVVqfos9FJ9dpEme/W4SnGaB2aY6qAGb0VVm9d3TThtE8V7O/MRuK/ZOlPjkqVMAWsRaI
	XYL7I7rwUSsyf69i/QnYRcgw0HGlK5QvgoOfbFniybTYRRFK9j4pS2AMLzBVdkZUrP1kKmgMB1AS+
	XTmnVbCOs1e1875FOTL60ssUESM05MF9ClvBvpsUf2aKZcphEDQapHJD9P1mlFeqd+fEddX5IXx61
	3XCu0HCg==;
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXyNI-00000009kvb-2Hzl
	for opensbi@lists.infradead.org;
	Mon, 30 Nov 2026 10:12:48 +0000
Received: by mail-pf1-x429.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so4950163b3a.2
        for <opensbi@lists.infradead.org>; Mon, 30 Nov 2026 02:12:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796033562; x=1796638362; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h4lpfDQvHmNTRHGUaBXxn1SkCa/KPDm5pxisieT7WaY=;
        b=cP9oBoS9mI0m+WNT2IWlux0qJlilPqFNnaV4appN/nd+vNdG9yMLMM0nXiPfGv93/t
         T8+ummc7ZD2ombmlXAoxPooOu+8E35pyMhbVsFDbA89lT0J/udDaDek44P0QlsI3IL6u
         1vfs3f2I7vtSrMCiWwx8GT1/6OAS3kbbawVKOdU9MKa1i3e2neikOrHRNZwI6jJ7a7oz
         WiC1pbicsPFxQW5aoOJb8JmCgUN/s79xm2K10I0yrXcYtF0aaE5f1/SQkwD6CV+nQskc
         dtvkM6mKBLIpoyVjVzFtbzo24lQmQc5WKf/SH41CdPEyhLSyigo0/fFcbtDhUf/pMLu2
         w8Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796033562; x=1796638362;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h4lpfDQvHmNTRHGUaBXxn1SkCa/KPDm5pxisieT7WaY=;
        b=l66lCvMN4s7L91di+bqzNad2CCxxUsvsqB5OVyIniFhHxCpjDo/LUtNw31Q21I6wDE
         b69MTwwgfde4dWo4JarwvQrKeUA20xkLsCFFPzUeyh7M3ToANPAjJq4NqCOG0AGJV/et
         6eYWcBQigpYedk8XAlxipehoZc4AWY5sD2n99+b+pd9h1j+feS5JX7xzAppFmzWWHhsn
         ERuqpLiY3LI5yhnuKgZP8xdYn1x1i5S56wmJQBMGmeqYVAluI/FlE7qFAW6q10y6UCS/
         vzplZwGG+jaujD0dl4oprOvgTk+2tuIvJbQWsfjh1IfXOH9Wmd2C3RysEoyhY/DEZA8k
         Mtvw==
X-Gm-Message-State: APuU4Z/jNpbjknf3Y+vK7S9wLUhblc3rxXYFZ84tfsHnaM6o8Do6aJWA
	QS/gLpfpuxJxmkZ5ZnUQteO4iijv9koQ5T3aMlPdyL993s/vOAK1ecqmq2AcArZ6XS7UJGUgFzZ
	MBGB3qBrt2FJHNRXjbZszWb+XyChmQIX+9LymimttHGYIndICm9MY8nUrFYZsZHYWxeTVjUZwnC
	FtL5oEqi6GmSgwdfuV3Rfc6/28fMrfN66kOWbH3V5zSLRnIErT/gPPgA==
X-Gm-Gg: AZFdTZf+lYBACkzR8DTzwjRwQu/QV/ej8rvz6NGVYVGspQZczCe9mPRAPP4QIBNgXZY
	gQtuYLBAv0TC4jaU5TR82hhc4zxiJKt5rqwffLhgbCoDLKgOPy9ci6kxo8hrQ5vJ9udcgksyZdR
	Hc2EC9chRVMVLFKGutHhz+BOZqXfBvCcGxKhJoJ+OEy3j2gsl/S4aSL1kJiZLcs4xg3gWC/Exsf
	vIQOQi2Ofj3FjgydVnfWwgp0a55yFcnX/uOn4+YJ1fy9Wm/rgMkczlnFYC4lEssmoi3510maaRB
	5B3hikbGP8K8zqS9QiZmPMOvo4pnK3xF1N/si0eeArdbcfSCr/0c2Cz8ruS8TKL28GGtVbfbo+I
	/yuEgi2TbvDzz+1LRgFHF986web8GJDg8zxBdXD+SPGyDIVhJCRCjCDXWj5KdDW/34TeQEscd70
	t+23LFgDVkIqRM14BjdpC7jCZT8BA+FuCYSoBvkKNeOrOBWSMv2kWPawQBdxoxi6Uc7XVqEmPBP
	RlnlFEmgy/0Z5DvkxbX5IlWJN0Wym0RG2Kteu+5pdKKQv5eFxmb3sAyg/Z8zVlqw2x+zEHNjspm
	GutH6Q7sD/z+ElXIXN4bJgb1U/o=
X-Received: by 2002:a05:6a00:23c9:b0:886:458a:42e9 with SMTP id d2e1a72fcca58-8c87d51df82mr29714638b3a.49.1796033561948;
        Mon, 30 Nov 2026 02:12:41 -0800 (PST)
Received: from localhost ([136.226.240.199])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm17534300b3a.33.2026.11.30.02.12.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:12:41 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: opensbi@lists.infradead.org,
	anup@brainfault.org
Cc: ganboing@gmail.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	Yu-Chien Peter Lin <peter.lin@sifive.com>
Subject: [RFC PATCH 18/23] platform: generic: sifive: parse static PMP regions from DT
Date: Mon, 30 Nov 2026 18:11:42 +0800
Message-Id: <20261130101147.3270879-19-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130101147.3270879-1-peter.lin@sifive.com>
References: <20261130101147.3270879-1-peter.lin@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_101244_681602_16281634 
X-CRM114-Status: GOOD (  26.61  )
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

Add sifive_pmp_init() and call it from the existing SiFive early-init
hook after generic initialization succeeds.

On cold boot, parse the root riscv,physical-memory-regions [1]
property and collect PMA_UNSAFE ranges. Reject malformed properties
and zero-sized or overflowing unsafe ranges that cannot be represented
by unsigned long. Sort and merge overlapping or adjacent ranges.

Prepare NAPOT or TOR entry counts and report the required total. This
commit records the layout but does not program PMP entries.

Signed-off-by: Yu-Chien Peter Lin <peter.lin@sifive.com>
[1] https://lore.kernel.org/linux-riscv/20251113014656.2605447-20-samuel.holland@sifive.com/
---
 platform/generic/sifive/objects.mk            |   1 +
 platform/generic/sifive/sifive_dev_platform.c |   8 +-
 platform/generic/sifive/sifive_pmp.c          | 179 ++++++++++++++++++
 3 files changed, 187 insertions(+), 1 deletion(-)
 create mode 100644 platform/generic/sifive/sifive_pmp.c

diff --git a/platform/generic/sifive/objects.mk b/platform/generic/sifive/objects.mk
index d32e1273..f7d8c5f8 100644
--- a/platform/generic/sifive/objects.mk
+++ b/platform/generic/sifive/objects.mk
@@ -4,6 +4,7 @@
 
 carray-platform_override_modules-$(CONFIG_PLATFORM_SIFIVE_DEV) += sifive_dev_platform
 platform-objs-$(CONFIG_PLATFORM_SIFIVE_DEV) += sifive/sifive_dev_platform.o
+platform-objs-$(CONFIG_PLATFORM_SIFIVE_DEV) += sifive/sifive_pmp.o
 
 carray-platform_override_modules-$(CONFIG_PLATFORM_SIFIVE_FU540) += sifive_fu540
 platform-objs-$(CONFIG_PLATFORM_SIFIVE_FU540) += sifive/fu540.o
diff --git a/platform/generic/sifive/sifive_dev_platform.c b/platform/generic/sifive/sifive_dev_platform.c
index 579d4651..6a1b5ed3 100644
--- a/platform/generic/sifive/sifive_dev_platform.c
+++ b/platform/generic/sifive/sifive_dev_platform.c
@@ -8,6 +8,8 @@
 #include <sbi/sbi_hart.h>
 #include <sbi/sbi_scratch.h>
 
+int sifive_pmp_init(bool cold_boot);
+
 /*
  * Instead of allocating individual PMP entries for each M-mode
  * MMIO driver, configure SMEPMP regions to grant R/W permission
@@ -51,7 +53,11 @@ static int sifive_early_init(bool cold_boot)
 			return rc;
 	}
 
-	return generic_early_init(cold_boot);
+	rc = generic_early_init(cold_boot);
+	if (rc)
+		return rc;
+
+	return sifive_pmp_init(cold_boot);
 }
 
 static int sifive_platform_init(const void *fdt, int nodeoff,
diff --git a/platform/generic/sifive/sifive_pmp.c b/platform/generic/sifive/sifive_pmp.c
new file mode 100644
index 00000000..8300c4f9
--- /dev/null
+++ b/platform/generic/sifive/sifive_pmp.c
@@ -0,0 +1,179 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 SiFive Inc.
+ */
+
+#include <libfdt.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_heap.h>
+#include <sbi/sbi_math.h>
+#include <sbi/sbi_pmp.h>
+#include <sbi/sbi_string.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+
+#define SIFIVE_PHYMEM_PMA_UNSAFE BIT(15)
+
+struct sifive_pmp_unsafe_region {
+	/* RV32 cannot represent ranges above ULONG_MAX. */
+	unsigned long base;
+	unsigned long end;
+	unsigned long order;
+	unsigned int entries;
+	bool napot;
+};
+
+static struct sifive_pmp_unsafe_region unsafe_regions[PMP_COUNT];
+static unsigned int unsafe_region_count;
+static unsigned int unsafe_region_entries;
+
+static int sifive_pmp_set_regions(const struct sifive_pmp_unsafe_region *list,
+				  unsigned long count)
+{
+	unsigned long i;
+
+	unsafe_region_count = 0;
+	unsafe_region_entries = 0;
+	for (i = 0; i < count; i++) {
+		struct sifive_pmp_unsafe_region *region;
+		unsigned long size;
+
+		if (unsafe_region_count == PMP_COUNT) {
+			sbi_printf("sifive_pmp: too many regions, range "
+				   "%#lx-%#lx\n",
+				   list[i].base, list[i].end - 1);
+			return SBI_EFAIL;
+		}
+		region = &unsafe_regions[unsafe_region_count];
+		*region = list[i];
+		size = region->end - region->base;
+		region->napot = size >= 8 && !(size & (size - 1)) &&
+				!(region->base & (size - 1));
+		region->order = log2roundup(size);
+		/*
+		 * A NAPOT range or a range starting at zero uses one entry.
+		 * Other TOR ranges need a lower-bound entry and an upper-bound
+		 * entry.
+		 */
+		region->entries = (region->napot || !region->base) ? 1 : 2;
+		unsafe_region_entries += region->entries;
+		unsafe_region_count++;
+	}
+
+	return 0;
+}
+
+static int sifive_pmp_parse_regions(const void *fdt)
+{
+	const fdt32_t *prop;
+	struct sifive_pmp_unsafe_region *parsed;
+	unsigned long addr_cells, size_cells, entry_cells;
+	unsigned long unsafe_count = 0, merged_count = 0;
+	unsigned long i, j;
+	int len, rc = 0;
+
+	prop = fdt_getprop(fdt, 0, "riscv,physical-memory-regions", &len);
+	if (!prop) {
+		if (len == -FDT_ERR_NOTFOUND)
+			return sifive_pmp_set_regions(NULL, 0);
+		goto malformed;
+	}
+
+	addr_cells = fdt_address_cells(fdt, 0);
+	size_cells = fdt_size_cells(fdt, 0);
+	if (!addr_cells || !size_cells || addr_cells > 2 || size_cells > 2)
+		goto malformed;
+
+	entry_cells = addr_cells + size_cells + 2;
+	if (len < 0 || (len % (entry_cells * sizeof(fdt32_t))))
+		goto malformed;
+
+	parsed = sbi_malloc((len / (entry_cells * sizeof(fdt32_t))) *
+			    sizeof(*parsed));
+	if (!parsed && len)
+		return SBI_ENOMEM;
+
+	for (i = 0; i < len / (entry_cells * sizeof(fdt32_t)); i++) {
+		const fdt32_t *entry = prop + i * entry_cells;
+		uint64_t base = 0, size = 0;
+		unsigned long k;
+
+		for (k = 0; k < addr_cells; k++)
+			base = (base << 32) | fdt32_to_cpu(entry[k]);
+		for (k = 0; k < size_cells; k++)
+			size = (size << 32) |
+			       fdt32_to_cpu(entry[addr_cells + k]);
+
+		if (!(fdt32_to_cpu(entry[addr_cells + size_cells]) &
+		      SIFIVE_PHYMEM_PMA_UNSAFE))
+			continue;
+
+		if (!size || base > ~0UL || size > ~0UL ||
+		    size > ~0UL - (unsigned long)base) {
+			sbi_printf("sifive_pmp: invalid region range "
+				   "%#llx+%#llx\n",
+				   (unsigned long long)base,
+				   (unsigned long long)size);
+			rc = SBI_EFAIL;
+			goto out;
+		}
+
+		parsed[unsafe_count].base = (unsigned long)base;
+		parsed[unsafe_count].end = (unsigned long)(base + size);
+		unsafe_count++;
+	}
+
+	/* Insertion sort the unsafe ranges by ascending base. */
+	for (i = 1; i < unsafe_count; i++) {
+		struct sifive_pmp_unsafe_region item = parsed[i];
+
+		for (j = i; j && parsed[j - 1].base > item.base; j--)
+			parsed[j] = parsed[j - 1];
+		parsed[j] = item;
+	}
+
+	/*
+	 * Merge overlapping or adjacent ranges in place. Since the ranges
+	 * are sorted, only the last merged range needs to be checked.
+	 */
+	for (i = 0; i < unsafe_count; i++) {
+		struct sifive_pmp_unsafe_region *last =
+			merged_count ? &parsed[merged_count - 1] : NULL;
+
+		if (last && parsed[i].base <= last->end) {
+			/* Overlaps or touches the previous range: extend it. */
+			if (parsed[i].end > last->end)
+				last->end = parsed[i].end;
+		} else {
+			parsed[merged_count++] = parsed[i];
+		}
+	}
+
+	rc = sifive_pmp_set_regions(parsed, merged_count);
+
+out:
+	sbi_free(parsed);
+	return rc;
+
+malformed:
+	sbi_printf("sifive_pmp: malformed riscv,physical-memory-regions\n");
+	return SBI_EFAIL;
+}
+
+int sifive_pmp_init(bool cold_boot)
+{
+	int rc;
+
+	if (!cold_boot)
+		return 0;
+
+	rc = sifive_pmp_parse_regions(fdt_get_address());
+	if (rc)
+		return rc;
+
+	sbi_printf("SiFive static PMP : %u PMP entries needed\n",
+		   unsafe_region_entries);
+
+	return 0;
+}
-- 
2.43.7


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
