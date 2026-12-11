Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4552606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QQvtD/q3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cJXKl8zH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PzN8Cz/LBY8h8Vx1R8kZrrcXeHr9M+BDHWtJv4ydO2A=; b=QQvtD/q3ajk8AouRJtet7lEpqp
	JV1C7AF7hS4OEB3AhsXLkHcuj+Xx9rCCK2v93UMYDY/BEeP97kAPR5zIU/ARh09efvKxQei0+eYMb
	NZZBBbrfpJ+KeexFpiYTpJCU29CP+N/Xl9YwF5QXwUE63WaNXsOZ0iEvuj7xnRSNRlC41YJnwLP7+
	zRJ3hjQ551YGZvbRl0jB4VRVcVZS+5zxUM4MZna8SHtnQjzvm3heOc+/AMkUcgf7st8JIl1i671pI
	QYPsPrLvSvfcYFuUmjK3Bp6LW8brB+s6E41XOU5aTQLQIGYZ34MT1XLpbmErfsouahAWK18qLScBO
	GjMM4SzA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SJ-00000001JCA-0LxD;
	Fri, 11 Dec 2026 16:26:47 +0000
Received: from mail-qk1-x731.google.com ([2607:f8b0:4864:20::731])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SG-00000001J9a-0rFk
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:46 +0000
Received: by mail-qk1-x731.google.com with SMTP id af79cd13be357-93f269e335eso131765085a.3
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006403; x=1797611203; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IszhQGLLJxu7CtpvNDjQkJmDVojGuYmt5fZW+zW5Lgk=;
        b=cJXKl8zHacUiwVgzQOKqlr99lqJdWqIf4tLaiu8TzWnJZ141yYBdCtfkZAtoh08QLC
         xEoy4+CdPlrkMoqPOEumIlvMxn5u5AO6xZSFIV//6E1OqR/9CZdgHCsc1wriTcO+wkeG
         KOXr+EfckQeEB6jpyxWlyufu/9Cpz8Npbol153NI9i9L3Y1S0d4d1INWUT7ujSUaXcli
         TMT402mU4KS81YKCeFEY3EVxosAhI7sJa7K1ZrVGOYp7fdNOnQJzz6pq9rg4Y4mX1QHh
         YxU0+HQUDcI4eyUmjQ9Deij81lruAvLGCT6Ap6KA/PNrrw2kblseYZ2LULEqs6cqXD5h
         oVig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006403; x=1797611203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IszhQGLLJxu7CtpvNDjQkJmDVojGuYmt5fZW+zW5Lgk=;
        b=U+Sctxi+z0fFSMRssBQzwLQKEGxXaK79sVoHNxOlVmAw1zMEA0NB69SDo7oS0va4LR
         FS/hS/tq4p3ron50kqmq2d0UMk+86E26QPZLSQ9virK8Pl8ehkBJ4GLK7b75529BFE3Y
         6080mDe/afp/HbWTArxvnxth94XnC77f7UjErkBhADhT+4j+/IqHx+7VpNJ5Ve2ezHnt
         VbegKXFw18M7V5u6wXf5bvlgVmc/u2NHO6o1MHeSdljFmNWMN2LEzXTZ30H9uE/5YY47
         aFtOULDjMoIsiZhTjiWdLPL0lJRc3LP/hfRkftoAV2q+oTMQtm6hEDbFANFucWiLVtvc
         th5A==
X-Gm-Message-State: APuU4Z/byzxfZCflHjv0uC2oJfl7OAjJXRfphuU9iZUu0ZVxVdB0R4wI
	iJROTcfJxAZ+0recFisDPtyP9gkAQ9rqIFaVFaeLOpgRCiDlMiqaljsKFdI/NQ==
X-Gm-Gg: AZFdTZdvIErqLZIrGGLJszqp6UUlGe3ujvhOU6BNj2SgmzZXOCFNyD9h+UYaO3+S3ko
	uqmEQhs7kdyWQK4mS3alitoJK7J6QeRZi0GfCIcxLGjfCdMGhpUCsZhVZr/cqFU4zyQTUr5cb+c
	IPJdtfHSw+v7Qci8zE1cccCUcIWZeS4Twoz9XksyhQR1nsItz1Uoy2JWt9FZAD1lwdZtXzE5qFb
	QcNsuR3i6VXQUYCdrsqgYTKXkprs+ICF3y00uh12nHvVC7ud/1Sy776KnXMY6ASEdn+C8zLdRGp
	lh3AWOy4Eo2f1iNeh6xC+EJ5yJNFUlXyu9A1l1PMZkjhffLdY1FLu3updT6kginS0uxkGr1OvIn
	UfQb9bvWzKUC2PZVjOcR4Y/A3iuOhYcaTrOlf6siIKhQ+vbxJ8vCDvw/fk9QWPOF+vrrSrJpIYL
	LMtOsMy44ICaCL1NuLXLznPLb26PVMB7lQTK2/HvVOe8ukoIH/gRPo1GcB9Cmed7xwTT+JQtBCB
	skfV98mydunH++ZuruhLHmEeV1kA2xF4EvKjQhGKnFQrdwVOUKmoptpoWcQjPWViGMx4VnX5Omn
	cgSb9HkralzsdvqOFU4PEUIv9WN0CGEOzm5spPIrE8bMkgNjDWFXKA8jaY+VYHpiArygxpmmL21
	4pdm53LOwN12GAOu7qB2UJwFx7Dex1W8bqFerg5GGbvim4Wte7OKIbRud
X-Received: by 2002:a05:620a:3949:b0:93f:2c95:658c with SMTP id af79cd13be357-94ae6df5e8bmr522599385a.14.1797006402477;
        Fri, 11 Dec 2026 08:26:42 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:42 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 3/7] platform: generic: add WorldGuard checker support
Date: Fri, 11 Dec 2026 11:26:21 -0500
Message-Id: <20261211162625.47298-4-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082644_366722_2AD34BE6 
X-CRM114-Status: GOOD (  22.28  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raymond Mao <raymond.mao@riscstar.com>

Configure SiFive WorldGuard checkers during cold boot on QEMU virt.
Read regions, permissions and policy from the provider partitions.
Parse all checkers before programming any slots so a partition
conflict is reported before any checker is locked.

Build the slot layout before writing registers. Select NAPOT or TOR
and reuse TOR boundaries where possible. On a multi-slot checker,
use the fixed final slot only for a TOR rule ending at that boundary.
Check boot memory coverage before moving the DRAM reset bypass bound.

Read back the rules, apply the requested locks and print slot usage.
Handle the single-slot UART using the QEMU virt downstream topology.
Leave runtime WID switching to the Worlds hart protection backend.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 .../generic/include/qemu_virt_worldguard.h    |  13 +
 platform/generic/include/wgchecker.h          | 106 +++
 platform/generic/include/worldguard.h         |  16 +
 platform/generic/objects.mk                   |   3 +
 platform/generic/platform.c                   |  15 +-
 platform/generic/virt/qemu_virt_worldguard.c  |  30 +
 platform/generic/wgchecker.c                  | 855 ++++++++++++++++++
 platform/generic/worldguard.c                 |  24 +
 8 files changed, 1061 insertions(+), 1 deletion(-)
 create mode 100644 platform/generic/include/qemu_virt_worldguard.h
 create mode 100644 platform/generic/include/wgchecker.h
 create mode 100644 platform/generic/include/worldguard.h
 create mode 100644 platform/generic/virt/qemu_virt_worldguard.c
 create mode 100644 platform/generic/wgchecker.c
 create mode 100644 platform/generic/worldguard.c

diff --git a/platform/generic/include/qemu_virt_worldguard.h b/platform/generic/include/qemu_virt_worldguard.h
new file mode 100644
index 00000000..8db30a24
--- /dev/null
+++ b/platform/generic/include/qemu_virt_worldguard.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#ifndef __PLATFORM_GENERIC_QEMU_VIRT_WORLDGUARD_H__
+#define __PLATFORM_GENERIC_QEMU_VIRT_WORLDGUARD_H__
+
+int qemu_virt_worldguard_setup(const void *fdt);
+
+#endif
diff --git a/platform/generic/include/wgchecker.h b/platform/generic/include/wgchecker.h
new file mode 100644
index 00000000..fec31ba4
--- /dev/null
+++ b/platform/generic/include/wgchecker.h
@@ -0,0 +1,106 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#ifndef __PLATFORM_GENERIC_WGCHECKER_H__
+#define __PLATFORM_GENERIC_WGCHECKER_H__
+
+#include <sbi/sbi_types.h>
+
+#define WGCHECKER_COMPAT			"sifive,wgchecker2"
+#define WGCHECKER_QEMU_COMPAT			"qemu,wgchecker2"
+#define WGCHECKER_ADDRESS_CELLS			1
+#define WGCHECKER_SIZE_CELLS			0
+#define WGCHECKER_ACCESS_CONTROLLER_CELLS	1
+#define WGCHECKER_PARTITION_UNPROTECTED_ID	0xffffffffU
+#define WGCHECKER_PROP_WG_REGION		"sifive,wg-region"
+#define WGCHECKER_PROP_SLOT_PERMISSIONS	"sifive,slot-permissions"
+#define WGCHECKER_PROP_SLOT_CONFIG		"sifive,slot-config"
+
+/*
+ * The current wgchecker model uses a 64-bit permission register with
+ * 2 bits per world, so the current checker model tracks at most 32 WIDs.
+ */
+#define WGCHECKER_MAX_WIDS			32
+
+/* The current wgchecker model requires 4 KiB slot alignment. */
+#define WGCHECKER_MIN_ALIGN			0x1000ULL
+
+/* Current wgchecker MMIO register layout. */
+#define WGCHECKER_MMIO_NSLOTS			0x008
+#define WGCHECKER_MMIO_ERRCAUSE		0x010
+#define WGCHECKER_MMIO_ERRADDR			0x018
+#define WGCHECKER_MMIO_SLOT_BASE		0x020
+#define WGCHECKER_MMIO_SLOT_STRIDE		0x020
+#define WGCHECKER_MMIO_SLOT_ADDR		0x000
+#define WGCHECKER_MMIO_SLOT_PERM		0x008
+#define WGCHECKER_MMIO_SLOT_CFG		0x010
+
+/*
+ * DT-visible access failure policy bits in sifive,slot-config.
+ */
+#define WGCHECKER_CONFIG_ER			0x01U
+#define WGCHECKER_CONFIG_EW			0x02U
+#define WGCHECKER_CONFIG_IR			0x04U
+#define WGCHECKER_CONFIG_IW			0x08U
+#define WGCHECKER_CONFIG_L			0x10U
+#define WGCHECKER_CONFIG_MASK			0x1fU
+
+#define WGCHECKER_CONFIG_ERR_RW		\
+	(WGCHECKER_CONFIG_ER | WGCHECKER_CONFIG_EW)
+#define WGCHECKER_CONFIG_ERR_IRQ_RW		\
+	(WGCHECKER_CONFIG_ERR_RW | WGCHECKER_CONFIG_IR | \
+	 WGCHECKER_CONFIG_IW)
+
+/* Permission bitmap helpers: two bits per WID, read then write. */
+#define WGCHECKER_PERM_R(_wid)		(1ULL << (2U * (_wid)))
+#define WGCHECKER_PERM_W(_wid)		(1ULL << (2U * (_wid) + 1U))
+
+static inline u64 wgchecker_perm_rw(u32 wid)
+{
+	return WGCHECKER_PERM_R(wid) | WGCHECKER_PERM_W(wid);
+}
+
+/* Current wgchecker MMIO slot cfg.A[1:0] encoding. */
+#define WGCHECKER_SLOT_CFG_A_MASK		0x3
+#define WGCHECKER_SLOT_CFG_A_OFF		0x0
+#define WGCHECKER_SLOT_CFG_A_TOR		0x1
+#define WGCHECKER_SLOT_CFG_A_NAPOT		0x3
+#define WGCHECKER_SLOT_CFG_ER			(1U << 8)
+#define WGCHECKER_SLOT_CFG_EW			(1U << 9)
+#define WGCHECKER_SLOT_CFG_IR			(1U << 10)
+#define WGCHECKER_SLOT_CFG_IW			(1U << 11)
+#define WGCHECKER_SLOT_CFG_LOCK		(1U << 31)
+
+struct wgchecker_range {
+	u32 id;
+	u64 base;
+	u64 size;
+	u64 perm;
+	u32 cfg;
+};
+
+struct wgchecker_slot_plan {
+	u64 addr;
+	u64 perm;
+	u32 cfg;
+	bool lock;
+};
+
+/*
+ * Ranges must be validated, sorted and non-overlapping; plan has slot_count + 1
+ * zeroed entries. The last entry can only describe a fixed-end TOR rule.
+ */
+int wgchecker_plan_slots(const struct wgchecker_range *ranges, u32 count,
+			 u64 initial_boundary, u64 final_boundary, u32 slot_count,
+			 struct wgchecker_slot_plan *plan, u32 *next_slot);
+
+u32 wgchecker_count_platform_checkers(void *fdt);
+int wgchecker_init(void *fdt);
+void wgchecker_cleanup(void);
+u32 wgchecker_checker_count(void);
+
+#endif
diff --git a/platform/generic/include/worldguard.h b/platform/generic/include/worldguard.h
new file mode 100644
index 00000000..4356ceb2
--- /dev/null
+++ b/platform/generic/include/worldguard.h
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#ifndef __PLATFORM_GENERIC_WORLDGUARD_H__
+#define __PLATFORM_GENERIC_WORLDGUARD_H__
+
+#include <sbi/sbi_types.h>
+
+int worldguard_setup(const void *fdt);
+bool worldguard_is_enabled(void);
+
+#endif
diff --git a/platform/generic/objects.mk b/platform/generic/objects.mk
index ca7fb8b7..0e400809 100644
--- a/platform/generic/objects.mk
+++ b/platform/generic/objects.mk
@@ -20,6 +20,9 @@ platform-runcmd = qemu-system-riscv$(PLATFORM_RISCV_XLEN) -M virt -m 256M \
 # Objects to build
 platform-objs-y += platform.o
 platform-objs-y += platform_override_modules.carray.o
+platform-objs-y += worldguard.o
+platform-objs-y += wgchecker.o
+platform-objs-y += virt/qemu_virt_worldguard.o
 
 # Blobs to build
 FW_DYNAMIC=y
diff --git a/platform/generic/platform.c b/platform/generic/platform.c
index 1df0280d..ed56ab0b 100644
--- a/platform/generic/platform.c
+++ b/platform/generic/platform.c
@@ -11,6 +11,8 @@
 #include <platform_override.h>
 #include <sbi/riscv_asm.h>
 #include <sbi/sbi_bitops.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_error.h>
 #include <sbi/sbi_hartmask.h>
 #include <sbi/sbi_heap.h>
 #include <sbi/sbi_platform.h>
@@ -29,6 +31,7 @@
 #include <sbi_utils/serial/fdt_serial.h>
 #include <sbi_utils/serial/semihosting.h>
 #include <sbi_utils/timer/fdt_timer.h>
+#include <qemu_virt_worldguard.h>
 
 /* List of platform override modules generated at compile time */
 extern const struct fdt_driver *const platform_override_modules[];
@@ -267,9 +270,19 @@ int generic_domains_init(void)
 	const void *fdt = fdt_get_address();
 	int offset, ret;
 
+	ret = qemu_virt_worldguard_setup(fdt);
+	if (ret < 0) {
+		sbi_printf("%s: qemu_virt_worldguard_setup failed (error %d)\n",
+			   __func__, ret);
+		return ret;
+	}
+
 	ret = fdt_domains_populate(fdt);
-	if (ret < 0)
+	if (ret < 0) {
+		sbi_printf("%s: fdt_domains_populate failed (error %d)\n",
+			   __func__, ret);
 		return ret;
+	}
 
 	offset = fdt_path_offset(fdt, "/chosen");
 
diff --git a/platform/generic/virt/qemu_virt_worldguard.c b/platform/generic/virt/qemu_virt_worldguard.c
new file mode 100644
index 00000000..912a65ec
--- /dev/null
+++ b/platform/generic/virt/qemu_virt_worldguard.c
@@ -0,0 +1,30 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * QEMU virt WorldGuard registration shim
+ *
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#include <libfdt.h>
+#include <qemu_virt_worldguard.h>
+#include <worldguard.h>
+
+int qemu_virt_worldguard_setup(const void *fdt)
+{
+	int rc;
+
+	if (!fdt)
+		return 0;
+
+	if (fdt_node_check_compatible(fdt, 0, "riscv-virtio") &&
+	    fdt_node_check_compatible(fdt, 0, "qemu,virt"))
+		return 0;
+
+	rc = worldguard_setup(fdt);
+	if (rc)
+		return rc;
+
+	return 0;
+}
diff --git a/platform/generic/wgchecker.c b/platform/generic/wgchecker.c
new file mode 100644
index 00000000..6712e6ed
--- /dev/null
+++ b/platform/generic/wgchecker.c
@@ -0,0 +1,855 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * wgchecker model support
+ *
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#include <libfdt.h>
+#include <sbi/riscv_encoding.h>
+#include <sbi/riscv_io.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_heap.h>
+#include <sbi/sbi_scratch.h>
+#include <sbi/sbi_string.h>
+#include <wgchecker.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+
+struct wgchecker_checker {
+	char name[32];
+	u64 mmio_base;
+	u64 mmio_size;
+	u32 slot_count;
+	u32 range_count;
+	bool qemu_virt_uart;
+	bool qemu_virt_dram;
+	struct wgchecker_range *ranges;
+};
+
+struct wgchecker_platform_ctx {
+	u32 checker_count;
+	struct wgchecker_checker *checkers;
+};
+
+static struct wgchecker_platform_ctx *wgchecker_platform;
+
+static void wgchecker_free_platform_ctx(struct wgchecker_platform_ctx *platform)
+{
+	u32 i;
+
+	if (!platform)
+		return;
+
+	for (i = 0; i < platform->checker_count; i++)
+		sbi_free(platform->checkers[i].ranges);
+
+	sbi_free(platform->checkers);
+	sbi_free(platform);
+}
+
+static void wgchecker_write64(u64 addr, u64 val)
+{
+#if __riscv_xlen != 32
+	writeq(val, (void *)(unsigned long)addr);
+#else
+	writel((u32)val, (void *)(unsigned long)addr);
+	writel((u32)(val >> 32), (void *)(unsigned long)(addr + 4));
+#endif
+}
+
+static void wgchecker_write32(u64 addr, u32 val)
+{
+	writel(val, (void *)(unsigned long)addr);
+}
+
+static u64 wgchecker_read64(u64 addr)
+{
+#if __riscv_xlen != 32
+	return readq((void *)(unsigned long)addr);
+#else
+	return (u64)readl((void *)(unsigned long)addr) |
+	       ((u64)readl((void *)(unsigned long)(addr + 4)) << 32);
+#endif
+}
+
+static u32 wgchecker_encode_slot_cfg(u32 policy, u32 a_field)
+{
+	u32 cfg = a_field & WGCHECKER_SLOT_CFG_A_MASK;
+
+	if (policy & WGCHECKER_CONFIG_ER)
+		cfg |= WGCHECKER_SLOT_CFG_ER;
+	if (policy & WGCHECKER_CONFIG_EW)
+		cfg |= WGCHECKER_SLOT_CFG_EW;
+	if (policy & WGCHECKER_CONFIG_IR)
+		cfg |= WGCHECKER_SLOT_CFG_IR;
+	if (policy & WGCHECKER_CONFIG_IW)
+		cfg |= WGCHECKER_SLOT_CFG_IW;
+	if (policy & WGCHECKER_CONFIG_L)
+		cfg |= WGCHECKER_SLOT_CFG_LOCK;
+
+	return cfg;
+}
+
+static u64 wgchecker_slot_addr_encode(u64 addr)
+{
+	return addr >> 2;
+}
+
+static bool wgchecker_range_is_aligned(u64 base, u64 size)
+{
+	if (!size)
+		return false;
+
+	if (base & (WGCHECKER_MIN_ALIGN - 1))
+		return false;
+	if (size & (WGCHECKER_MIN_ALIGN - 1))
+		return false;
+
+	return true;
+}
+
+static void wgchecker_sort_ranges(struct wgchecker_checker *checker)
+{
+	struct wgchecker_range tmp;
+	u32 i, j;
+
+	for (i = 1; i < checker->range_count; i++) {
+		tmp = checker->ranges[i];
+		j = i;
+		while (j > 0 && checker->ranges[j - 1].base > tmp.base) {
+			checker->ranges[j] = checker->ranges[j - 1];
+			j--;
+		}
+		checker->ranges[j] = tmp;
+	}
+}
+
+static int wgchecker_compact_ranges(struct wgchecker_checker *checker)
+{
+	struct wgchecker_range *prev, *cur;
+	u64 prev_end, cur_end;
+	u32 i, out = 0;
+
+	if (!checker->range_count)
+		return 0;
+
+	wgchecker_sort_ranges(checker);
+
+	for (i = 0; i < checker->range_count; i++) {
+		cur = &checker->ranges[i];
+		cur_end = cur->base + cur->size;
+		if (cur_end <= cur->base)
+			return SBI_EINVAL;
+
+		if (!out) {
+			checker->ranges[out++] = *cur;
+			continue;
+		}
+
+		prev = &checker->ranges[out - 1];
+		prev_end = prev->base + prev->size;
+		if (cur->base < prev_end) {
+			sbi_printf("[WG] %s: partition %u overlaps at 0x%llx\n",
+				   checker->name, cur->id, (unsigned long long)cur->base);
+			return SBI_EINVAL;
+		}
+
+		if (cur->base == prev_end && cur->perm == prev->perm &&
+		    cur->cfg == prev->cfg) {
+			prev->size += cur->size;
+			continue;
+		}
+
+		checker->ranges[out++] = *cur;
+	}
+
+	checker->range_count = out;
+	return 0;
+}
+
+static bool
+wgchecker_access_rule_is_full_checker(const struct wgchecker_checker *checker)
+{
+	return checker->slot_count == 1 && checker->range_count == 1;
+}
+
+static int wgchecker_get_slot_count(const struct wgchecker_checker *checker)
+{
+	return readl((void *)(unsigned long)(checker->mmio_base +
+					     WGCHECKER_MMIO_NSLOTS));
+}
+
+static bool wgchecker_node_is_compatible(const void *fdt, int nodeoff)
+{
+	return !fdt_node_check_compatible(fdt, nodeoff, WGCHECKER_COMPAT) ||
+	       !fdt_node_check_compatible(fdt, nodeoff, WGCHECKER_QEMU_COMPAT);
+}
+
+static bool wgchecker_is_partition_node(const void *fdt, int nodeoff)
+{
+	const char *name = fdt_get_name(fdt, nodeoff, NULL);
+
+	return name && !sbi_strncmp(name, "partition@", 10);
+}
+
+static int wgchecker_parse_partition_region(const void *fdt, int nodeoff,
+					     u64 *base, u64 *size)
+{
+	const fdt32_t *prop;
+	int len;
+
+	if (!base || !size)
+		return SBI_EINVAL;
+
+	prop = fdt_getprop(fdt, nodeoff, WGCHECKER_PROP_WG_REGION, &len);
+	if (!prop)
+		return SBI_ENOENT;
+	if (len != (int)(4 * sizeof(fdt32_t)))
+		return SBI_EINVAL;
+
+	*base = ((u64)fdt32_to_cpu(prop[0]) << 32) | fdt32_to_cpu(prop[1]);
+	*size = ((u64)fdt32_to_cpu(prop[2]) << 32) | fdt32_to_cpu(prop[3]);
+	return 0;
+}
+
+static int wgchecker_parse_partition(const void *fdt, int checker_node,
+				      int part_node,
+				      struct wgchecker_range *range)
+{
+	u32 part_id, cfg;
+	u64 perm;
+	int rc;
+
+	rc = fdt_parse_u32(fdt, part_node, "reg", &part_id);
+	if (rc)
+		return rc;
+	if (part_id == WGCHECKER_PARTITION_UNPROTECTED_ID) {
+		sbi_printf("[WG] checker %s uses reserved partition id 0x%x\n",
+			   fdt_get_name(fdt, checker_node, NULL), part_id);
+		return SBI_EINVAL;
+	}
+	range->id = part_id;
+
+	rc = wgchecker_parse_partition_region(fdt, part_node, &range->base,
+						 &range->size);
+	if (rc)
+		return rc;
+
+	rc = fdt_parse_u64(fdt, part_node, WGCHECKER_PROP_SLOT_PERMISSIONS,
+			   &perm);
+	if (rc)
+		return rc;
+	range->perm = perm;
+
+	rc = fdt_parse_u32(fdt, part_node, WGCHECKER_PROP_SLOT_CONFIG, &cfg);
+	if (rc)
+		return rc;
+	if (cfg & ~WGCHECKER_CONFIG_MASK) {
+		sbi_printf("[WG] checker %s invalid config=0x%x\n",
+			   fdt_get_name(fdt, checker_node, NULL), cfg);
+		return SBI_EINVAL;
+	}
+	range->cfg = cfg;
+
+	if (!wgchecker_range_is_aligned(range->base, range->size)) {
+		sbi_printf("[WG] checker %s unaligned base=0x%llx size=0x%llx\n",
+			   fdt_get_name(fdt, checker_node, NULL),
+			   (unsigned long long)range->base,
+			   (unsigned long long)range->size);
+		return SBI_EINVAL;
+	}
+
+	return 0;
+}
+
+static int wgchecker_validate_cell_property(const void *fdt, int nodeoff,
+					    const char *property, u32 expected)
+{
+	const fdt32_t *val;
+	int len;
+
+	val = fdt_getprop(fdt, nodeoff, property, &len);
+	if (!val || len != (int)sizeof(*val)) {
+		sbi_printf("[WG] checker %s missing or malformed %s\n",
+			   fdt_get_name(fdt, nodeoff, NULL), property);
+		return SBI_EINVAL;
+	}
+
+	if (fdt32_to_cpu(val[0]) != expected) {
+		sbi_printf("[WG] checker %s invalid %s=%u\n",
+			   fdt_get_name(fdt, nodeoff, NULL), property,
+			   fdt32_to_cpu(val[0]));
+		return SBI_EINVAL;
+	}
+
+	return 0;
+}
+
+static int wgchecker_parse_checker(void *fdt, int checker_node,
+				    struct wgchecker_checker *checker)
+{
+	u64 base = 0, size = 0;
+	u32 nranges = 0;
+	int part_node, rc;
+	u32 i;
+
+	rc = wgchecker_validate_cell_property(fdt, checker_node,
+					     "#address-cells",
+					     WGCHECKER_ADDRESS_CELLS);
+	if (rc)
+		return rc;
+
+	rc = wgchecker_validate_cell_property(fdt, checker_node,
+					     "#size-cells",
+					     WGCHECKER_SIZE_CELLS);
+	if (rc)
+		return rc;
+
+	rc = wgchecker_validate_cell_property(fdt, checker_node,
+					     "#access-controller-cells",
+					     WGCHECKER_ACCESS_CONTROLLER_CELLS);
+	if (rc)
+		return rc;
+
+	rc = fdt_get_node_addr_size(fdt, checker_node, 0, &base, &size);
+	if (rc)
+		return rc;
+	if (size < WGCHECKER_MMIO_SLOT_BASE)
+		return SBI_EINVAL;
+
+	checker->mmio_base = base;
+	checker->mmio_size = size;
+	checker->qemu_virt_uart =
+		!fdt_node_check_compatible(fdt, 0, "riscv-virtio") &&
+		!fdt_node_check_compatible(fdt, checker_node, WGCHECKER_QEMU_COMPAT) &&
+		checker_node == fdt_path_offset(fdt, "/soc/wgchecker@6002000");
+	checker->qemu_virt_dram =
+		!fdt_node_check_compatible(fdt, 0, "riscv-virtio") &&
+		!fdt_node_check_compatible(fdt, checker_node, WGCHECKER_QEMU_COMPAT) &&
+		checker_node == fdt_path_offset(fdt, "/soc/wgchecker@6000000");
+	checker->slot_count = wgchecker_get_slot_count(checker);
+	if (!checker->slot_count || size < WGCHECKER_MMIO_SLOT_BASE ||
+	    (u64)checker->slot_count + 1 >
+		(size - WGCHECKER_MMIO_SLOT_BASE) / WGCHECKER_MMIO_SLOT_STRIDE) {
+		sbi_printf("[WG] checker %s has invalid slot count or MMIO size\n",
+			   fdt_get_name(fdt, checker_node, NULL));
+		return SBI_EINVAL;
+	}
+	sbi_snprintf(checker->name, sizeof(checker->name), "%s",
+		     fdt_get_name(fdt, checker_node, NULL));
+
+	fdt_for_each_subnode(part_node, fdt, checker_node) {
+		if (!fdt_node_is_enabled(fdt, part_node) ||
+		    !wgchecker_is_partition_node(fdt, part_node))
+			continue;
+		nranges++;
+	}
+
+	if (!nranges)
+		return 0;
+
+	checker->ranges = sbi_calloc(sizeof(*checker->ranges), nranges);
+	if (!checker->ranges)
+		return SBI_ENOMEM;
+
+	checker->range_count = 0;
+	fdt_for_each_subnode(part_node, fdt, checker_node) {
+		if (!fdt_node_is_enabled(fdt, part_node) ||
+		    !wgchecker_is_partition_node(fdt, part_node))
+			continue;
+		rc = wgchecker_parse_partition(fdt, checker_node, part_node,
+						&checker->ranges[checker->range_count]);
+		if (rc)
+			return rc;
+		for (i = 0; i < checker->range_count; i++) {
+			if (checker->ranges[i].id ==
+			    checker->ranges[checker->range_count].id) {
+				sbi_printf("[WG] checker %s duplicate partition id %u\n",
+					   checker->name, checker->ranges[i].id);
+				return SBI_EINVAL;
+			}
+		}
+		checker->range_count++;
+	}
+
+	return wgchecker_compact_ranges(checker);
+}
+
+static int wgchecker_program_clear_slots_from(const struct wgchecker_checker *checker,
+					       u32 first_slot)
+{
+	u32 slot;
+
+	if (first_slot >= checker->slot_count)
+		return 0;
+
+	for (slot = first_slot; slot < checker->slot_count; slot++) {
+		wgchecker_write64(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				   slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				   WGCHECKER_MMIO_SLOT_ADDR, 0);
+		wgchecker_write64(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				   slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				   WGCHECKER_MMIO_SLOT_PERM, 0);
+		wgchecker_write32(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				   slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				   WGCHECKER_MMIO_SLOT_CFG, 0);
+		if (wgchecker_read64(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				     slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				     WGCHECKER_MMIO_SLOT_PERM) ||
+		    readl((void *)(unsigned long)(checker->mmio_base +
+			  WGCHECKER_MMIO_SLOT_BASE + slot * WGCHECKER_MMIO_SLOT_STRIDE +
+			  WGCHECKER_MMIO_SLOT_CFG)))
+			return SBI_EIO;
+	}
+	return 0;
+}
+
+static bool wgchecker_range_is_napot(const struct wgchecker_range *range)
+{
+	return !(range->size & (range->size - 1)) &&
+	       !(range->base & (range->size - 1));
+}
+
+static int wgchecker_verify_slot(const struct wgchecker_checker *checker,
+				 u32 slot, u64 addr, u64 perm, u32 cfg,
+				 bool verify_addr)
+{
+	u64 reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+		  (u64)slot * WGCHECKER_MMIO_SLOT_STRIDE;
+
+	if ((verify_addr && wgchecker_read64(reg + WGCHECKER_MMIO_SLOT_ADDR) != addr) ||
+	    wgchecker_read64(reg + WGCHECKER_MMIO_SLOT_PERM) != perm ||
+	    readl((void *)(unsigned long)(reg + WGCHECKER_MMIO_SLOT_CFG)) != cfg)
+		return SBI_EIO;
+	return 0;
+}
+
+static int wgchecker_lock_slot(const struct wgchecker_checker *checker, u32 slot)
+{
+	u64 reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+		  (u64)slot * WGCHECKER_MMIO_SLOT_STRIDE + WGCHECKER_MMIO_SLOT_CFG;
+	u32 cfg = readl((void *)(unsigned long)reg);
+
+	wgchecker_write32(reg, cfg | WGCHECKER_SLOT_CFG_LOCK);
+	if (!(readl((void *)(unsigned long)reg) & WGCHECKER_SLOT_CFG_LOCK))
+		return SBI_EIO;
+	return 0;
+}
+
+static int wgchecker_enable_default_errors(const struct wgchecker_checker *checker)
+{
+	u64 reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+		  WGCHECKER_MMIO_SLOT_CFG;
+	u32 cfg = WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+		  WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW;
+
+	wgchecker_write32(reg, cfg);
+	return readl((void *)(unsigned long)reg) == cfg ? 0 : SBI_EIO;
+}
+
+static bool wgchecker_address_is_permitted(const struct wgchecker_checker *checker,
+					   u64 address, u64 size, u32 wid)
+{
+	u32 i;
+
+	if (!size || address + size < address)
+		return false;
+	for (i = 0; i < checker->range_count; i++) {
+		const struct wgchecker_range *range = &checker->ranges[i];
+
+		if (address >= range->base && address + size <= range->base + range->size &&
+		    (range->perm & wgchecker_perm_rw(wid)) == wgchecker_perm_rw(wid))
+			return true;
+	}
+	return false;
+}
+
+static int wgchecker_validate_boot_access(const struct wgchecker_checker *checker)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	u32 wid, i;
+
+	if (!checker->range_count)
+		return 0;
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMWID))
+		return SBI_ENOTSUPP;
+	wid = csr_read(CSR_MWID) & ~MWID_LOCK;
+	if (wid >= WGCHECKER_MAX_WIDS)
+		return SBI_EINVAL;
+	for (i = 0; i < checker->range_count; i++) {
+		if ((checker->ranges[i].perm & wgchecker_perm_rw(wid)) !=
+		    wgchecker_perm_rw(wid))
+			return SBI_EINVAL;
+	}
+	if (checker->qemu_virt_dram &&
+	    (!wgchecker_address_is_permitted(checker, scratch->fw_start,
+					     scratch->fw_size, wid) ||
+	     !wgchecker_address_is_permitted(checker, (unsigned long)scratch,
+					     sizeof(*scratch), wid) ||
+	     !wgchecker_address_is_permitted(checker, (unsigned long)fdt_get_address(),
+					     fdt_totalsize(fdt_get_address()), wid)))
+		return SBI_EINVAL;
+	return 0;
+}
+
+static void wgchecker_dump(const struct wgchecker_checker *checker)
+{
+	u64 addr, perm, reg, start, end, lower = 0;
+	u32 slot, cfg, used = 0, prev_cfg = 0;
+
+	sbi_printf("wgChecker Base       : 0x%llx\n",
+		   (unsigned long long)checker->mmio_base);
+	for (slot = 0; slot <= checker->slot_count; slot++) {
+		reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+		      (u64)slot * WGCHECKER_MMIO_SLOT_STRIDE;
+		addr = wgchecker_read64(reg + WGCHECKER_MMIO_SLOT_ADDR);
+		perm = wgchecker_read64(reg + WGCHECKER_MMIO_SLOT_PERM);
+		cfg = readl((void *)(unsigned long)(reg + WGCHECKER_MMIO_SLOT_CFG));
+		if (slot && (cfg & WGCHECKER_SLOT_CFG_A_MASK))
+			used++;
+		if (slot > 1 && (cfg & WGCHECKER_SLOT_CFG_A_MASK) ==
+		    WGCHECKER_SLOT_CFG_A_TOR &&
+		    !(prev_cfg & WGCHECKER_SLOT_CFG_A_MASK))
+			used++;
+		start = lower;
+		end = addr << 2;
+		if ((cfg & WGCHECKER_SLOT_CFG_A_MASK) ==
+		    WGCHECKER_SLOT_CFG_A_NAPOT) {
+			u64 encoded = (addr << 2) | 3;
+
+			start = encoded & (encoded + 1);
+			end = (encoded | (encoded + 1)) + 1;
+		} else if ((cfg & WGCHECKER_SLOT_CFG_A_MASK) ==
+			   WGCHECKER_SLOT_CFG_A_OFF) {
+			start = end;
+		}
+		sbi_printf("wgChecker Slot%02u     : 0x%016llx-0x%016llx perm=0x%llx ", slot,
+			   (unsigned long long)start, (unsigned long long)end,
+			   (unsigned long long)perm);
+		sbi_printf("A=%u ER=%u EW=%u IR=%u IW=%u L=%u\n",
+			   cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			   !!(cfg & WGCHECKER_SLOT_CFG_ER),
+			   !!(cfg & WGCHECKER_SLOT_CFG_EW),
+			   !!(cfg & WGCHECKER_SLOT_CFG_IR),
+			   !!(cfg & WGCHECKER_SLOT_CFG_IW),
+			   !!(cfg & WGCHECKER_SLOT_CFG_LOCK));
+		prev_cfg = cfg;
+		lower = end;
+	}
+	sbi_printf("wgChecker Slot Usage : %u (total), %u (used), %u (free)\n",
+		   checker->slot_count, used, checker->slot_count - used);
+}
+
+int wgchecker_plan_slots(const struct wgchecker_range *ranges, u32 count,
+			 u64 initial_boundary, u64 final_boundary, u32 slot_count,
+			 struct wgchecker_slot_plan *plan, u32 *next_slot)
+{
+	u64 prev_end = initial_boundary;
+	u32 i, slot = 1;
+
+	if ((!ranges && count) || !slot_count || !plan || !next_slot)
+		return SBI_EINVAL;
+
+	for (i = 0; i < count; i++) {
+		const struct wgchecker_range *range = &ranges[i];
+		bool napot = wgchecker_range_is_napot(range);
+		bool fixed_end = i == count - 1 &&
+				 range->base + range->size == final_boundary;
+
+		if (fixed_end && slot == slot_count)
+			napot = false;
+
+		if (!napot && range->base != prev_end) {
+			if (slot >= slot_count)
+				return SBI_EINVAL;
+			plan[slot++].addr = wgchecker_slot_addr_encode(range->base);
+		}
+		if (slot > slot_count || (slot == slot_count && (!fixed_end || napot)))
+			return SBI_EINVAL;
+		if (napot) {
+			plan[slot].addr = (range->base >> 2) | ((range->size >> 3) - 1);
+			plan[slot].cfg = wgchecker_encode_slot_cfg(range->cfg & ~WGCHECKER_CONFIG_L,
+							      WGCHECKER_SLOT_CFG_A_NAPOT);
+		} else {
+			plan[slot].addr = wgchecker_slot_addr_encode(range->base + range->size);
+			plan[slot].cfg = wgchecker_encode_slot_cfg(range->cfg & ~WGCHECKER_CONFIG_L,
+							      WGCHECKER_SLOT_CFG_A_TOR);
+		}
+		plan[slot].perm = range->perm;
+		if (range->cfg & WGCHECKER_CONFIG_L) {
+			plan[slot].lock = true;
+			if (!napot && slot > 1)
+				plan[slot - 1].lock = true;
+		}
+		prev_end = range->base + range->size;
+		slot++;
+	}
+	*next_slot = slot;
+	return 0;
+}
+
+static bool wgchecker_range_overlaps(const struct wgchecker_range *range,
+				     u64 addr, u64 size)
+{
+	return size && addr + size >= addr && addr < range->base + range->size &&
+	       range->base < addr + size;
+}
+
+static bool wgchecker_final_ranges_have_boot_memory(const struct wgchecker_checker *checker,
+						   u32 count)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	const void *fdt = fdt_get_address();
+	u32 i = checker->range_count > count ? checker->range_count - count : 0;
+
+	for (; i < checker->range_count; i++) {
+		const struct wgchecker_range *range = &checker->ranges[i];
+
+		if (wgchecker_range_overlaps(range, scratch->fw_start, scratch->fw_size) ||
+		    wgchecker_range_overlaps(range, (unsigned long)scratch, sizeof(*scratch)) ||
+		    wgchecker_range_overlaps(range, (unsigned long)fdt, fdt_totalsize(fdt)))
+			return true;
+	}
+	return false;
+}
+
+static int wgchecker_program_checker(const struct wgchecker_checker *checker)
+{
+	struct wgchecker_slot_plan *plan;
+	u64 initial_boundary, final_boundary;
+	u32 slot, next_slot, i;
+	u32 cfg;
+	int rc;
+
+	if (!checker->range_count)
+		return 0;
+	rc = wgchecker_validate_boot_access(checker);
+	if (rc) {
+		sbi_printf("[WG] checker %s does not preserve M-mode boot access\n",
+			   checker->name);
+		return rc;
+	}
+	for (i = 0; i <= checker->slot_count; i++) {
+		u64 reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+			  (u64)i * WGCHECKER_MMIO_SLOT_STRIDE + WGCHECKER_MMIO_SLOT_CFG;
+
+		if (readl((void *)(unsigned long)reg) & WGCHECKER_SLOT_CFG_LOCK)
+			return SBI_EINVAL;
+	}
+
+	wgchecker_write64(checker->mmio_base + WGCHECKER_MMIO_ERRCAUSE, 0);
+	wgchecker_write64(checker->mmio_base + WGCHECKER_MMIO_ERRADDR, 0);
+
+	if (wgchecker_access_rule_is_full_checker(checker)) {
+		u64 start, end;
+
+		start = wgchecker_read64(checker->mmio_base +
+					 WGCHECKER_MMIO_SLOT_BASE +
+					 WGCHECKER_MMIO_SLOT_ADDR) << 2;
+		end = wgchecker_read64(checker->mmio_base +
+				       WGCHECKER_MMIO_SLOT_BASE +
+				       checker->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+				       WGCHECKER_MMIO_SLOT_ADDR) << 2;
+		if ((checker->ranges[0].base != start ||
+		     checker->ranges[0].base + checker->ranges[0].size != end) &&
+		    !(checker->qemu_virt_uart &&
+		      checker->ranges[0].base == 0x10000000ULL &&
+		      checker->ranges[0].size == 0x1000ULL)) {
+			sbi_printf("[WG] checker %s cannot represent single-slot region\n",
+				   checker->name);
+			return SBI_EINVAL;
+		}
+
+		rc = wgchecker_enable_default_errors(checker);
+		if (rc)
+			return rc;
+		wgchecker_write64(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				   checker->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+				   WGCHECKER_MMIO_SLOT_PERM,
+				   checker->ranges[0].perm);
+		wgchecker_write32(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+				   checker->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+				   WGCHECKER_MMIO_SLOT_CFG,
+				   wgchecker_encode_slot_cfg(checker->ranges[0].cfg &
+							      ~WGCHECKER_CONFIG_L,
+							      WGCHECKER_SLOT_CFG_A_TOR));
+		cfg = wgchecker_encode_slot_cfg(checker->ranges[0].cfg &
+					       ~WGCHECKER_CONFIG_L,
+					       WGCHECKER_SLOT_CFG_A_TOR);
+		rc = wgchecker_verify_slot(checker, checker->slot_count, 0,
+					   checker->ranges[0].perm, cfg, false);
+		if (rc)
+			return rc;
+		if (checker->ranges[0].cfg & WGCHECKER_CONFIG_L)
+			return wgchecker_lock_slot(checker, checker->slot_count);
+		return 0;
+	}
+
+	initial_boundary = wgchecker_read64(checker->mmio_base +
+					    WGCHECKER_MMIO_SLOT_BASE +
+					    WGCHECKER_MMIO_SLOT_ADDR) << 2;
+	final_boundary = wgchecker_read64(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+					  (u64)checker->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+					  WGCHECKER_MMIO_SLOT_ADDR) << 2;
+	plan = sbi_calloc((size_t)checker->slot_count + 1, sizeof(*plan));
+	if (!plan)
+		return SBI_ENOMEM;
+	rc = wgchecker_plan_slots(checker->ranges, checker->range_count,
+				  initial_boundary, final_boundary, checker->slot_count,
+				  plan, &next_slot);
+	if (rc)
+		goto out;
+	/* The last mutable slot is also the reset TOR bypass lower bound. */
+	if (checker->qemu_virt_dram && next_slot >= checker->slot_count &&
+	    wgchecker_final_ranges_have_boot_memory(checker,
+					       next_slot > checker->slot_count ? 2 : 1)) {
+		sbi_printf("[WG] checker %s cannot safely replace boot bypass\n",
+			   checker->name);
+		rc = SBI_EINVAL;
+		goto out;
+	}
+	rc = wgchecker_enable_default_errors(checker);
+	if (rc)
+		goto out;
+
+	for (slot = 1; slot < next_slot; slot++) {
+		u64 reg = checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+			  (u64)slot * WGCHECKER_MMIO_SLOT_STRIDE;
+
+		if (slot != checker->slot_count)
+			wgchecker_write64(reg + WGCHECKER_MMIO_SLOT_ADDR, plan[slot].addr);
+		wgchecker_write64(reg + WGCHECKER_MMIO_SLOT_PERM, plan[slot].perm);
+		wgchecker_write32(reg + WGCHECKER_MMIO_SLOT_CFG, plan[slot].cfg);
+		rc = wgchecker_verify_slot(checker, slot, plan[slot].addr,
+					   plan[slot].perm, plan[slot].cfg, true);
+		if (rc)
+			goto out;
+	}
+
+	/*
+	 * The last slot starts as a trusted-WID TOR rule on QEMU virt.
+	 * Disable it after programming unless the layout uses it as a rule.
+	 */
+	rc = wgchecker_program_clear_slots_from(checker, next_slot);
+	if (rc)
+		goto out;
+	if (next_slot <= checker->slot_count) {
+		wgchecker_write32(checker->mmio_base + WGCHECKER_MMIO_SLOT_BASE +
+			  checker->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+			  WGCHECKER_MMIO_SLOT_CFG, WGCHECKER_SLOT_CFG_A_OFF);
+		if (readl((void *)(unsigned long)(checker->mmio_base +
+		 WGCHECKER_MMIO_SLOT_BASE + checker->slot_count *
+		 WGCHECKER_MMIO_SLOT_STRIDE + WGCHECKER_MMIO_SLOT_CFG)) !=
+	    WGCHECKER_SLOT_CFG_A_OFF) {
+			rc = SBI_EIO;
+			goto out;
+		}
+	}
+
+	for (slot = 1; slot < next_slot; slot++) {
+		if (!plan[slot].lock)
+			continue;
+		rc = wgchecker_lock_slot(checker, slot);
+		if (rc)
+			goto out;
+	}
+out:
+	sbi_free(plan);
+	return rc;
+}
+
+u32 wgchecker_count_platform_checkers(void *fdt)
+{
+	int checker_node;
+	u32 count = 0;
+
+	if (!fdt)
+		return 0;
+
+	for (checker_node = 0; checker_node >= 0;
+	     checker_node = fdt_next_node(fdt, checker_node, NULL)) {
+		if (!wgchecker_node_is_compatible(fdt, checker_node) ||
+		    !fdt_node_is_enabled(fdt, checker_node))
+			continue;
+		count++;
+	}
+
+	return count;
+}
+
+int wgchecker_init(void *fdt)
+{
+	struct wgchecker_platform_ctx *platform;
+	int checker_node, rc;
+	u32 count, idx = 0;
+
+	wgchecker_cleanup();
+
+	if (!fdt)
+		return 0;
+
+	count = wgchecker_count_platform_checkers(fdt);
+	if (!count)
+		return 0;
+
+	platform = sbi_zalloc(sizeof(*platform));
+	if (!platform)
+		return SBI_ENOMEM;
+
+	platform->checker_count = count;
+	platform->checkers = sbi_calloc(sizeof(*platform->checkers), count);
+	if (!platform->checkers) {
+		sbi_free(platform);
+		return SBI_ENOMEM;
+	}
+
+	for (checker_node = 0; checker_node >= 0;
+	     checker_node = fdt_next_node(fdt, checker_node, NULL)) {
+		if (!wgchecker_node_is_compatible(fdt, checker_node) ||
+		    !fdt_node_is_enabled(fdt, checker_node))
+			continue;
+		rc = wgchecker_parse_checker(fdt, checker_node,
+					      &platform->checkers[idx]);
+		if (rc) {
+			sbi_printf("[WG] failed to parse checker %s err=%d\n",
+				   fdt_get_name(fdt, checker_node, NULL), rc);
+			wgchecker_free_platform_ctx(platform);
+			return rc;
+		}
+
+		idx++;
+	}
+
+	/* Reject conflicting DT policies before programming or locking any checker. */
+	for (idx = 0; idx < count; idx++) {
+		rc = wgchecker_program_checker(&platform->checkers[idx]);
+		if (rc) {
+			sbi_printf("[WG] failed to program checker %s err=%d\n",
+				   platform->checkers[idx].name, rc);
+			wgchecker_free_platform_ctx(platform);
+			return rc;
+		}
+		wgchecker_dump(&platform->checkers[idx]);
+	}
+
+	wgchecker_platform = platform;
+	return 0;
+}
+
+void wgchecker_cleanup(void)
+{
+	if (!wgchecker_platform)
+		return;
+
+	wgchecker_free_platform_ctx(wgchecker_platform);
+	wgchecker_platform = NULL;
+}
+
+u32 wgchecker_checker_count(void)
+{
+	return wgchecker_platform ? wgchecker_platform->checker_count : 0;
+}
diff --git a/platform/generic/worldguard.c b/platform/generic/worldguard.c
new file mode 100644
index 00000000..56005894
--- /dev/null
+++ b/platform/generic/worldguard.c
@@ -0,0 +1,24 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Generic WorldGuard checker setup
+ *
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#include <wgchecker.h>
+#include <worldguard.h>
+
+int worldguard_setup(const void *fdt)
+{
+	if (!fdt)
+		return 0;
+
+	return wgchecker_init((void *)fdt);
+}
+
+bool worldguard_is_enabled(void)
+{
+	return wgchecker_checker_count() != 0;
+}
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
