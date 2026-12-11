Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D5E7606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HA6U1nAW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SFXbg6pK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mDvE5olGdwmx3AakCQ/Yt8ELVtnR2hHPALyvdT/GQNc=; b=HA6U1nAWtu+lQ5qUPwIX4zYle6
	sCsKQ6mwerKXHleWn3rHBJX0uWYSSXiE6RswiuZFEnDCfWNPXK6Qx5A+GWz27KsKzZFsGtuRejo23
	YVSVrjvMfBsCTgSi4GelUbj/sUokB0JDwqec1JREDPbsyshFBlw3Uoll09MFsps73f6xo1v3cKmNo
	MZmONSh2anEFNKGWTlHKuwy+VVuLECQrMkhmCNlDSR5YS34BddwO7i3dZArswsfqLmp5CrZWzAEC+
	h4/uQwBn9UZJW1rH+ee/ewxO17pabRTy/Ga/UlQKIM7VbHpyOsEM0xceoUbKe3wuJ96eX6ttLT9TT
	v92ud1Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SR-00000001JL7-0f47;
	Fri, 11 Dec 2026 16:26:55 +0000
Received: from mail-qk1-x72d.google.com ([2607:f8b0:4864:20::72d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SO-00000001JH1-14Km
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:54 +0000
Received: by mail-qk1-x72d.google.com with SMTP id af79cd13be357-94a7badcc59so80471485a.2
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006411; x=1797611211; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ButmXOU9Qg2eTMFm1HsKXX8pdLlxBoaihgzqhrjMGis=;
        b=SFXbg6pKOF+YELrjDIq68ypP64JdapHj8qcZz2n5fAn9cAorQ7Ho3yLmfYsfzd2lvk
         j4dSnq5GMY9DtcAb6QmS++65JSZob/C9MNu8w34KNMfxmRhG3XLhsJYq3SJp/xLvTIOi
         wHIdO/Tv9Lw/LHrmd8e/F9nQzo4Q5luDVzoErmZaxgXv3XPQRt2fEivUERB79JoNV2jy
         W7qgmPLGHuM8q/j4m9zeTpPDE6BnFihuv/r7GRgvyfdfFUfMIFSzsLLlD8aezz1PS2Ou
         zvRH2SR71D+yMJqx96TF5Bq0EFQ+uHJT7keDHqjRZ6YOSt8gXjVrZoJbWvyMBLwHyKW3
         F7HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006411; x=1797611211;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ButmXOU9Qg2eTMFm1HsKXX8pdLlxBoaihgzqhrjMGis=;
        b=y/05k+VP0ZXRVG6vOZ2uHwiW+W3GxPg8d8BjoLJzEwApruAIieVhIjSkO8ADB+fojb
         89mv3xhdMP2ckxeCIrlx7oFGMoyRbVLmjMn1TjBKQj38qx806yGAZv6o679RSkq243MN
         5z77FUcIC0wJ4DKb6d7fCzDWO+5M23CaAFpUClr3QLF+0HJ6JYg4D4c1U+sxVILTIIE1
         hd9LVc0A8qtsIiQefTkdtNS9h4ivRXMoKm5691NnldGeAPj4idaDf6T13ehxqQwC4SSt
         G9WnJl6CXSBuHMP26xNas4ZUPCnxNEL5AdOb6a/gDrxS+8hiqjLNNrX9vh4SqpNGq+uM
         T6Ew==
X-Gm-Message-State: APuU4Z++OuBRG8RhFI5zHIua8Ha44SuM7m6/cN1H/g1ggUpx+xWVbDbH
	HIqluQ2Rvlsd9san0ST4dw2QZUEeD9BWA6I6kUy7CIifUZ12TE6XPzec6fEtcQ==
X-Gm-Gg: AZFdTZeg6PKKw55HPfn5aRAqBcBnJnSCkrv0NKqDGPZxopvJ3viq7s/Nn9hEZHq5Au9
	+pAQCJitRwIuzaq38iuCoAK1JepHnrLzCatQHUtbbXJDrO2daPY68NfUE0DnbeGH/0wez3Gqiti
	ASm76ZDZx+3pSey9rgjR41TDI133Dt3qT4XvgkMwzfzTghOPCYKxrDaulB8mEGs0Edfr2s2EKL4
	M5n4usdjiH5n6wc33zvAQSzgxtEUQKi2B8WSELNpx3C76nbhKqz4F90+8f2L0Ibj8tK0E686uHf
	1qP9pSMD68WRO9GfFGXMFP0clGobWurkA2Njra0xEEYDpaPO4UdpdtaHqssDBTDBXgG0MXK2xm7
	174WKU4PkIECemuZOhLzfWCK7uWYnrdWqfFA0SrCm0roWfaO9Pg5uq3+OoxpCDeQwl5seFm/POQ
	1adk0TAUMgabQZZQzciIqt5gB+utc152CuaMJ/aGEfjQpFJvIXjKCbyurP0u89ftEIYbuRxf2ad
	CALDP2UrT+w/eu1bh0ZbvYV73YhGoL+ZkTeCPuGnHSX2LBQPDbZfMD8kMV35t4QxsQ4GGjzs0Ws
	27gIVXzIDJmBx5DneVOo6X4LGU5eyY0t8sTBOHs0DV4oxXhinUMPd4Y4JERdwGmYg4782jAO1d/
	5FX03ZlSOEblvX6eYERY9vwYa/tBStXIQwQhLSiTPcdiFur6JCNBWsS66
X-Received: by 2002:a05:620a:1a1b:b0:949:7497:7c1c with SMTP id af79cd13be357-94ae6dd2873mr458502685a.60.1797006410716;
        Fri, 11 Dec 2026 08:26:50 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:50 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 7/7] platform: virt: add WorldGuard SBIUNIT tests
Date: Fri, 11 Dec 2026 11:26:25 -0500
Message-Id: <20261211162625.47298-8-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082652_381889_A685B125 
X-CRM114-Status: GOOD (  18.23  )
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

Register QEMU virt WorldGuard callbacks with the generic hart
protection test suite when enabled by the device tree.

Check the programmed checker slots and domain WID state, verify that
a denied DRAM store raises an access fault, and exercise protection
state across domain transitions. For locked slots, attempt a config
register write and verify that the value remains unchanged.

Exercise fixed TOR boundaries, shared bounds and capacity rejection in
the planner. Verify slot0 boundary reuse with a synthetic flash policy.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 .../generic/include/qemu_virt_worldguard.h    |   6 +
 platform/generic/objects.mk                   |   1 +
 .../generic/virt/qemu_virt_wgchecker_test.c   | 533 ++++++++++++++++++
 platform/generic/virt/qemu_virt_worldguard.c  |  16 +
 4 files changed, 556 insertions(+)
 create mode 100644 platform/generic/virt/qemu_virt_wgchecker_test.c

diff --git a/platform/generic/include/qemu_virt_worldguard.h b/platform/generic/include/qemu_virt_worldguard.h
index 8db30a24..8dcb24e4 100644
--- a/platform/generic/include/qemu_virt_worldguard.h
+++ b/platform/generic/include/qemu_virt_worldguard.h
@@ -10,4 +10,10 @@
 
 int qemu_virt_worldguard_setup(const void *fdt);
 
+#ifdef CONFIG_SBIUNIT
+#include <sbi/sbi_hart_protection_test.h>
+
+extern const struct sbi_hart_protection_test_ops qemu_virt_worldguard_test_ops;
+#endif
+
 #endif
diff --git a/platform/generic/objects.mk b/platform/generic/objects.mk
index 0e400809..6b9a00c1 100644
--- a/platform/generic/objects.mk
+++ b/platform/generic/objects.mk
@@ -23,6 +23,7 @@ platform-objs-y += platform_override_modules.carray.o
 platform-objs-y += worldguard.o
 platform-objs-y += wgchecker.o
 platform-objs-y += virt/qemu_virt_worldguard.o
+platform-objs-$(CONFIG_SBIUNIT) += virt/qemu_virt_wgchecker_test.o
 
 # Blobs to build
 FW_DYNAMIC=y
diff --git a/platform/generic/virt/qemu_virt_wgchecker_test.c b/platform/generic/virt/qemu_virt_wgchecker_test.c
new file mode 100644
index 00000000..9c7109d7
--- /dev/null
+++ b/platform/generic/virt/qemu_virt_wgchecker_test.c
@@ -0,0 +1,533 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+#include <libfdt.h>
+#include <sbi/riscv_encoding.h>
+#include <sbi/riscv_io.h>
+#include <sbi/sbi_console.h>
+#include <sbi/sbi_domain.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_hart_protection.h>
+#include <sbi/sbi_hart_protection_test.h>
+#include <sbi/sbi_scratch.h>
+#include <sbi/sbi_trap.h>
+#include <sbi/sbi_string.h>
+#include <sbi/sbi_unit_test.h>
+#include <sbi/sbi_unpriv.h>
+#include <sbi_utils/fdt/fdt_helper.h>
+#include <wgchecker.h>
+#include <worldguard.h>
+
+struct qemu_virt_wg_slot_expect {
+	bool check_addr;
+	u64 addr;
+	u64 perm;
+	u32 cfg;
+};
+
+struct qemu_virt_wg_checker_expect {
+	const char *path;
+	u32 slot_count;
+	struct qemu_virt_wg_slot_expect *slots;
+	struct qemu_virt_wg_slot_expect last_slot;
+};
+
+struct qemu_virt_wg_expect {
+	u32 wid;
+	u64 mlwidlist_mask;
+	u64 widlist_mask;
+	bool check_slwid;
+	u32 slwid;
+};
+
+#define QEMU_VIRT_WG_DENIED_STORE_ADDR		0xc0001000UL
+#define QEMU_VIRT_WG_FLASH_BASE			0x08000000ULL
+#define QEMU_VIRT_WG_FLASH_END			0x09000000ULL
+#define QEMU_VIRT_WG_DRAM_BASE_GAP_END		0x20000000ULL
+#define QEMU_VIRT_WG_DRAM_OPEN_BASE		0x30000000ULL
+#define QEMU_VIRT_WG_DRAM_ENCLAVE_BASE		0x30400000ULL
+#define QEMU_VIRT_WG_DRAM_END			0x40000000ULL
+
+#define QEMU_VIRT_WG_PERM_WID0_RW		\
+	(WGCHECKER_PERM_R(0) | WGCHECKER_PERM_W(0))
+#define QEMU_VIRT_WG_PERM_WID1_RW		\
+	(WGCHECKER_PERM_R(1) | WGCHECKER_PERM_W(1))
+#define QEMU_VIRT_WG_PERM_WID3_RW		\
+	(WGCHECKER_PERM_R(3) | WGCHECKER_PERM_W(3))
+#define QEMU_VIRT_WG_PERM_WID01_3_RW		\
+	(QEMU_VIRT_WG_PERM_WID0_RW | QEMU_VIRT_WG_PERM_WID1_RW | \
+	 QEMU_VIRT_WG_PERM_WID3_RW)
+#define QEMU_VIRT_WG_PERM_WID1_3_RW		\
+	(QEMU_VIRT_WG_PERM_WID1_RW | QEMU_VIRT_WG_PERM_WID3_RW)
+#define QEMU_VIRT_WG_PERM_WID0_3_RW		\
+	(QEMU_VIRT_WG_PERM_WID0_RW | QEMU_VIRT_WG_PERM_WID3_RW)
+#define QEMU_VIRT_WG_CFG_ERR_RW_TOR		\
+	(WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW | \
+	 WGCHECKER_SLOT_CFG_A_TOR)
+#define QEMU_VIRT_WG_CFG_ERR_IRQ_RW_TOR		\
+	(WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW | \
+	 WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW | \
+	 WGCHECKER_SLOT_CFG_A_TOR)
+#define QEMU_VIRT_WG_CFG_ERR_R_TOR		\
+	(WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_A_TOR)
+#define QEMU_VIRT_WG_CFG_BYPASS_TOR		WGCHECKER_SLOT_CFG_A_TOR
+
+static u64 qemu_virt_wg_mmio_read64(unsigned long addr)
+{
+#if __riscv_xlen != 32
+	return readq((void *)addr);
+#else
+	return readl((void *)addr) | ((u64)readl((void *)(addr + 4)) << 32);
+#endif
+}
+
+static struct qemu_virt_wg_slot_expect qemu_virt_wg_dram_slots[15] = {
+	{
+		.check_addr = true,
+		.addr = 0x27ffffffULL,
+		.perm = QEMU_VIRT_WG_PERM_WID01_3_RW,
+		.cfg = WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+		       WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW |
+		       WGCHECKER_SLOT_CFG_A_NAPOT,
+	},
+	{
+		.check_addr = true,
+		.addr = 0x301fffffULL,
+		.perm = QEMU_VIRT_WG_PERM_WID1_3_RW,
+		.cfg = WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+		       WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW |
+		       WGCHECKER_SLOT_CFG_A_NAPOT,
+	},
+	{
+		.check_addr = true,
+		.addr = QEMU_VIRT_WG_DRAM_END,
+		.perm = QEMU_VIRT_WG_PERM_WID01_3_RW,
+		.cfg = QEMU_VIRT_WG_CFG_ERR_IRQ_RW_TOR,
+	},
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+};
+
+static struct qemu_virt_wg_slot_expect qemu_virt_wg_flash_slots[15] = {
+	{
+		.check_addr = true,
+		.addr = 0x08000fffULL,
+		.perm = QEMU_VIRT_WG_PERM_WID3_RW,
+		.cfg = WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+		       WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW |
+		       WGCHECKER_SLOT_CFG_A_NAPOT,
+	},
+	{
+		.check_addr = true,
+		.addr = 0x080047ffULL,
+		.perm = QEMU_VIRT_WG_PERM_WID0_3_RW,
+		.cfg = WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+		       WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW |
+		       WGCHECKER_SLOT_CFG_A_NAPOT,
+	},
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+	{ .check_addr = true, .addr = 0, .perm = 0, .cfg = 0 },
+};
+
+static const struct qemu_virt_wg_checker_expect qemu_virt_wg_checker_expects[] = {
+	{
+		.path = "/soc/wgchecker@6000000",
+		.slot_count = 16,
+		.slots = qemu_virt_wg_dram_slots,
+		.last_slot = {
+			.perm = QEMU_VIRT_WG_PERM_WID3_RW,
+			.cfg = WGCHECKER_SLOT_CFG_A_OFF,
+		},
+	},
+	{
+		.path = "/soc/wgchecker@6001000",
+		.slot_count = 16,
+		.slots = qemu_virt_wg_flash_slots,
+		.last_slot = {
+			.perm = QEMU_VIRT_WG_PERM_WID3_RW,
+			.cfg = WGCHECKER_SLOT_CFG_A_OFF,
+		},
+	},
+	{
+		.path = "/soc/wgchecker@6002000",
+		.slot_count = 1,
+		.slots = NULL,
+		.last_slot = {
+			.perm = QEMU_VIRT_WG_PERM_WID3_RW,
+			.cfg = QEMU_VIRT_WG_CFG_ERR_IRQ_RW_TOR,
+		},
+	},
+};
+
+static const struct qemu_virt_wg_expect qemu_virt_wg_root_expect = {
+	.wid = 3,
+	.mlwidlist_mask = 0xfULL,
+	.widlist_mask = 0,
+	.check_slwid = false,
+};
+
+static const struct qemu_virt_wg_expect qemu_virt_wg_domain0_expect = {
+	.wid = 0,
+	.mlwidlist_mask = 0xfULL,
+	.widlist_mask = 0xbULL,
+	.check_slwid = true,
+	.slwid = 0,
+};
+
+static const struct qemu_virt_wg_expect qemu_virt_wg_domain1_expect = {
+	.wid = 1,
+	.mlwidlist_mask = 0xfULL,
+	.widlist_mask = 0xaULL,
+	.check_slwid = true,
+	.slwid = 1,
+};
+
+static struct sbi_domain *qemu_virt_wg_find_domain(const char *name)
+{
+	struct sbi_domain *dom;
+
+	sbi_domain_for_each(dom) {
+		if (!sbi_strcmp(dom->name, name))
+			return dom;
+	}
+
+	return NULL;
+}
+
+static const struct qemu_virt_wg_expect *
+qemu_virt_wg_domain_expect(const struct sbi_domain *dom)
+{
+	if (dom == &root)
+		return &qemu_virt_wg_root_expect;
+	if (dom && !sbi_strcmp(dom->name, "root"))
+		return &qemu_virt_wg_root_expect;
+	if (!dom)
+		return NULL;
+	if (!sbi_strcmp(dom->name, "domain@0"))
+		return &qemu_virt_wg_domain0_expect;
+	if (!sbi_strcmp(dom->name, "domain@1"))
+		return &qemu_virt_wg_domain1_expect;
+
+	return NULL;
+}
+
+static void qemu_virt_wg_assert_checker(struct sbiunit_test_case *test,
+					const struct qemu_virt_wg_checker_expect *expect)
+{
+	const void *fdt = fdt_get_address();
+	u64 base, size, addr, perm;
+	u32 cfg, slot, policy = 0, expected_cfg;
+	bool lock = false, slot0_test = false;
+	int node, rc;
+
+	node = fdt_path_offset(fdt, expect->path);
+	SBIUNIT_ASSERT(test, node >= 0);
+
+	rc = fdt_get_node_addr_size(fdt, node, 0, &base, &size);
+	SBIUNIT_ASSERT_EQ(test, rc, 0);
+	(void)size;
+	if (!sbi_strcmp(expect->path, "/soc/wgchecker@6000000"))
+		node = fdt_path_offset(fdt, "/soc/wgchecker@6000000/partition@2");
+	else if (!sbi_strcmp(expect->path, "/soc/wgchecker@6002000"))
+		node = fdt_path_offset(fdt, "/soc/wgchecker@6002000/partition@0");
+	else
+		node = -1;
+	if (node >= 0 && !fdt_parse_u32(fdt, node, WGCHECKER_PROP_SLOT_CONFIG, &policy))
+		lock = !!(policy & WGCHECKER_CONFIG_L);
+	node = fdt_path_offset(fdt, "/chosen");
+	if (node >= 0 && !sbi_strcmp(expect->path, "/soc/wgchecker@6001000") &&
+	    fdt_getprop(fdt, node, "opensbi,worldguard-slot0-test", NULL))
+		slot0_test = true;
+
+	SBIUNIT_ASSERT_EQ(test,
+			  readl((void *)(unsigned long)
+				(base + WGCHECKER_MMIO_NSLOTS)),
+			  expect->slot_count);
+	SBIUNIT_ASSERT_EQ(test,
+			  readl((void *)(unsigned long)(base + WGCHECKER_MMIO_SLOT_BASE +
+							WGCHECKER_MMIO_SLOT_CFG)),
+			  WGCHECKER_SLOT_CFG_ER | WGCHECKER_SLOT_CFG_EW |
+			  WGCHECKER_SLOT_CFG_IR | WGCHECKER_SLOT_CFG_IW);
+	SBIUNIT_ASSERT_EQ(test,
+			  qemu_virt_wg_mmio_read64(base +
+						  WGCHECKER_MMIO_ERRCAUSE),
+			  0UL);
+	SBIUNIT_ASSERT_EQ(test,
+			  qemu_virt_wg_mmio_read64(base +
+						  WGCHECKER_MMIO_ERRADDR),
+			  0UL);
+
+	for (slot = 1; slot < expect->slot_count; slot++) {
+		addr = qemu_virt_wg_mmio_read64(base +
+						WGCHECKER_MMIO_SLOT_BASE +
+						slot * WGCHECKER_MMIO_SLOT_STRIDE +
+						WGCHECKER_MMIO_SLOT_ADDR);
+		perm = qemu_virt_wg_mmio_read64(base +
+						WGCHECKER_MMIO_SLOT_BASE +
+						slot * WGCHECKER_MMIO_SLOT_STRIDE +
+						WGCHECKER_MMIO_SLOT_PERM);
+		cfg = readl((void *)(unsigned long)
+				    (base + WGCHECKER_MMIO_SLOT_BASE +
+				     slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				     WGCHECKER_MMIO_SLOT_CFG));
+
+		if (slot0_test && slot == 1)
+			SBIUNIT_ASSERT_EQ(test, addr, 0xc00ULL);
+		else if (expect->slots[slot - 1].check_addr)
+			SBIUNIT_ASSERT_EQ(test, addr, expect->slots[slot - 1].addr);
+		SBIUNIT_ASSERT_EQ(test, perm, expect->slots[slot - 1].perm);
+		expected_cfg = expect->slots[slot - 1].cfg;
+		if (slot0_test && slot == 1)
+			expected_cfg = QEMU_VIRT_WG_CFG_ERR_IRQ_RW_TOR;
+		if (lock && !sbi_strcmp(expect->path, "/soc/wgchecker@6000000") &&
+		    (slot == 2 || slot == 3))
+			expected_cfg |= WGCHECKER_SLOT_CFG_LOCK;
+		SBIUNIT_ASSERT_EQ(test, cfg, expected_cfg);
+		if (expected_cfg & WGCHECKER_SLOT_CFG_LOCK) {
+			u64 reg = base + WGCHECKER_MMIO_SLOT_BASE +
+				  slot * WGCHECKER_MMIO_SLOT_STRIDE +
+				  WGCHECKER_MMIO_SLOT_CFG;
+
+			writel(0, (void *)(unsigned long)reg);
+			SBIUNIT_ASSERT_EQ(test, readl((void *)(unsigned long)reg), cfg);
+		}
+	}
+
+	perm = qemu_virt_wg_mmio_read64(base + WGCHECKER_MMIO_SLOT_BASE +
+					expect->slot_count *
+						WGCHECKER_MMIO_SLOT_STRIDE +
+					WGCHECKER_MMIO_SLOT_PERM);
+	cfg = readl((void *)(unsigned long)
+		    (base + WGCHECKER_MMIO_SLOT_BASE +
+		     expect->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+		     WGCHECKER_MMIO_SLOT_CFG));
+	SBIUNIT_ASSERT_EQ(test, perm, expect->last_slot.perm);
+	expected_cfg = expect->last_slot.cfg;
+	if (lock && !sbi_strcmp(expect->path, "/soc/wgchecker@6002000"))
+		expected_cfg |= WGCHECKER_SLOT_CFG_LOCK;
+	SBIUNIT_ASSERT_EQ(test, cfg, expected_cfg);
+	if (expected_cfg & WGCHECKER_SLOT_CFG_LOCK) {
+		u64 reg = base + WGCHECKER_MMIO_SLOT_BASE +
+			  expect->slot_count * WGCHECKER_MMIO_SLOT_STRIDE +
+			  WGCHECKER_MMIO_SLOT_CFG;
+
+		writel(0, (void *)(unsigned long)reg);
+		SBIUNIT_ASSERT_EQ(test, readl((void *)(unsigned long)reg), cfg);
+	}
+}
+
+static void qemu_virt_wg_assert_state(struct sbiunit_test_case *test,
+				      const struct sbi_domain *dom)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	const struct qemu_virt_wg_expect *expect;
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMLWID))
+		return;
+	expect = qemu_virt_wg_domain_expect(dom);
+	if (!expect)
+		return;
+
+	SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MLWID), expect->wid);
+	if (sbi_hart_has_extension(scratch, SBI_HART_EXT_SMLWIDLIST))
+		SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MLWIDLIST),
+				  expect->mlwidlist_mask);
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SSWID))
+		return;
+
+	SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MWIDDELEG), expect->widlist_mask);
+	if (!expect->check_slwid)
+		return;
+
+	SBIUNIT_ASSERT_EQ(test, csr_read(CSR_SLWID), expect->slwid);
+}
+
+static void qemu_virt_wg_assert_quiesced(struct sbiunit_test_case *test,
+					 const struct sbi_domain *dom)
+{
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+
+	(void)dom;
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SMLWID))
+		return;
+
+	SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MLWID), dom->wid);
+	if (sbi_hart_has_extension(scratch, SBI_HART_EXT_SMLWIDLIST))
+		SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MLWIDLIST),
+				  qemu_virt_wg_root_expect.mlwidlist_mask);
+
+	if (!sbi_hart_has_extension(scratch, SBI_HART_EXT_SSWID))
+		return;
+
+	SBIUNIT_ASSERT_EQ(test, csr_read(CSR_MWIDDELEG), 0UL);
+}
+
+static void qemu_virt_wg_plan_test(struct sbiunit_test_case *test)
+{
+	const struct wgchecker_range flash[] = {
+		{ .base = 0x10000, .size = 0x8000, .perm = 0xc0, .cfg = 0xf },
+		{ .base = 0xa00000, .size = 0x4000, .perm = 0xc3, .cfg = 0xf },
+	};
+	const struct wgchecker_range dram[] = {
+		{ .base = 0x80000000, .size = 0x40000000, .perm = 0xcf, .cfg = 0xf },
+		{ .base = 0xc0000000, .size = 0x01000000, .perm = 0xcc, .cfg = 0xf },
+		{ .base = 0xc1000000, .size = 0x3f000000, .perm = 0xcf, .cfg = 0x1f },
+	};
+	const struct wgchecker_range boundary[] = {
+		{ .base = 0, .size = 0x3000, .perm = 0xc0, .cfg = 0xf },
+	};
+	const struct wgchecker_range fixed_end[] = {
+		{ .base = 0x1000, .size = 0x1000, .perm = 0xc0, .cfg = 0xf },
+		{ .base = 0x2000, .size = 0x2000, .perm = 0xc3, .cfg = 0xf },
+		{ .base = 0x4000, .size = 0x4000, .perm = 0xcf, .cfg = 0x1f },
+	};
+	const struct wgchecker_range fixed_end_gap[] = {
+		{ .base = 0x1000, .size = 0x1000, .perm = 0xc0, .cfg = 0xf },
+		{ .base = 0x5000, .size = 0x3000, .perm = 0xc3, .cfg = 0x1f },
+	};
+	struct wgchecker_slot_plan plan[6];
+	u32 next;
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(flash, 2, 0, 0x1000000,
+						     5, plan, &next), 0);
+	SBIUNIT_ASSERT_EQ(test, next, 3);
+	SBIUNIT_ASSERT_EQ(test, plan[1].cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			  WGCHECKER_SLOT_CFG_A_NAPOT);
+	SBIUNIT_ASSERT_EQ(test, plan[2].cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			  WGCHECKER_SLOT_CFG_A_NAPOT);
+	SBIUNIT_ASSERT_EQ(test, plan[1].perm, 0xc0ULL);
+	SBIUNIT_ASSERT_EQ(test, plan[2].perm, 0xc3ULL);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(dram, 3, 0, 0x200000000ULL,
+						     5, plan, &next), 0);
+	SBIUNIT_ASSERT_EQ(test, next, 4);
+	SBIUNIT_ASSERT_EQ(test, plan[3].addr, 0x40000000ULL);
+	SBIUNIT_ASSERT_EQ(test, plan[3].cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			  WGCHECKER_SLOT_CFG_A_TOR);
+	SBIUNIT_ASSERT(test, plan[2].lock);
+	SBIUNIT_ASSERT(test, plan[3].lock);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(fixed_end_gap, 2, 0, 0x8000,
+						     3, plan, &next), 0);
+	SBIUNIT_ASSERT_EQ(test, next, 4);
+	SBIUNIT_ASSERT_EQ(test, plan[2].addr, 0x1400ULL);
+	SBIUNIT_ASSERT_EQ(test, plan[2].cfg, WGCHECKER_SLOT_CFG_A_OFF);
+	SBIUNIT_ASSERT_EQ(test, plan[3].addr, 0x2000ULL);
+	SBIUNIT_ASSERT(test, plan[2].lock);
+	SBIUNIT_ASSERT(test, plan[3].lock);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(fixed_end_gap, 2, 0, 0x9000,
+						     3, plan, &next), SBI_EINVAL);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(boundary, 1, 0, 0x8000,
+						     2, plan, &next), 0);
+	SBIUNIT_ASSERT_EQ(test, next, 2);
+	SBIUNIT_ASSERT_EQ(test, plan[1].addr, 0xc00ULL);
+	SBIUNIT_ASSERT_EQ(test, plan[1].cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			  WGCHECKER_SLOT_CFG_A_TOR);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(boundary, 1, 0x1000, 0x8000, 2,
+						     plan, &next), SBI_EINVAL);
+
+	sbi_memset(plan, 0, sizeof(plan));
+	SBIUNIT_ASSERT_EQ(test, wgchecker_plan_slots(fixed_end, 3, 0, 0x8000,
+						     3, plan, &next), 0);
+	SBIUNIT_ASSERT_EQ(test, next, 4);
+	SBIUNIT_ASSERT_EQ(test, plan[3].addr, 0x2000ULL);
+	SBIUNIT_ASSERT_EQ(test, plan[3].cfg & WGCHECKER_SLOT_CFG_A_MASK,
+			  WGCHECKER_SLOT_CFG_A_TOR);
+	SBIUNIT_ASSERT(test, plan[2].lock);
+	SBIUNIT_ASSERT(test, plan[3].lock);
+}
+
+static void qemu_virt_wg_boot_test(struct sbiunit_test_case *test)
+{
+	struct sbi_domain *dom0, *dom1;
+	u32 i;
+
+	qemu_virt_wg_plan_test(test);
+
+	for (i = 0;
+	     i < (sizeof(qemu_virt_wg_checker_expects) /
+		  sizeof(qemu_virt_wg_checker_expects[0]));
+	     i++)
+		qemu_virt_wg_assert_checker(test, &qemu_virt_wg_checker_expects[i]);
+
+	SBIUNIT_ASSERT_EQ(test, wgchecker_checker_count(), 3);
+
+	dom0 = qemu_virt_wg_find_domain("domain@0");
+	dom1 = qemu_virt_wg_find_domain("domain@1");
+	SBIUNIT_ASSERT_NE(test, dom0, NULL);
+	SBIUNIT_ASSERT_NE(test, dom1, NULL);
+}
+
+static void qemu_virt_wg_failure_test(struct sbiunit_test_case *test)
+{
+	struct sbi_domain *cur_dom = sbi_domain_thishart_ptr();
+	struct sbi_domain *dom0 = qemu_virt_wg_find_domain("domain@0");
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	struct sbi_trap_info trap = { 0 };
+
+	SBIUNIT_ASSERT_NE(test, cur_dom, NULL);
+	SBIUNIT_ASSERT_NE(test, dom0, NULL);
+	SBIUNIT_ASSERT_EQ(test, sbi_hart_protection_configure(scratch, cur_dom), 0);
+
+	if (cur_dom != dom0)
+		SBIUNIT_ASSERT_EQ(test,
+				  sbi_hart_protection_reconfigure(scratch,
+								  cur_dom,
+								  dom0),
+				  0);
+
+	sbi_store_u32((u32 *)QEMU_VIRT_WG_DENIED_STORE_ADDR, 0x5a5aa5a5U,
+		      &trap);
+
+	if (cur_dom != dom0)
+		SBIUNIT_ASSERT_EQ(test,
+				  sbi_hart_protection_reconfigure(scratch,
+								  dom0,
+								  cur_dom),
+				  0);
+
+	SBIUNIT_ASSERT_EQ(test, trap.cause, CAUSE_STORE_ACCESS);
+	SBIUNIT_ASSERT_EQ(test, trap.tval, QEMU_VIRT_WG_DENIED_STORE_ADDR);
+}
+
+const struct sbi_hart_protection_test_ops qemu_virt_worldguard_test_ops = {
+	.boot_test = qemu_virt_wg_boot_test,
+	.failure_test = qemu_virt_wg_failure_test,
+	.domain_state_test = qemu_virt_wg_assert_state,
+	.domain_quiesce_test = qemu_virt_wg_assert_quiesced,
+};
diff --git a/platform/generic/virt/qemu_virt_worldguard.c b/platform/generic/virt/qemu_virt_worldguard.c
index 912a65ec..b2a745e4 100644
--- a/platform/generic/virt/qemu_virt_worldguard.c
+++ b/platform/generic/virt/qemu_virt_worldguard.c
@@ -9,12 +9,18 @@
 
 #include <libfdt.h>
 #include <qemu_virt_worldguard.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_hart_protection_test.h>
 #include <worldguard.h>
 
 int qemu_virt_worldguard_setup(const void *fdt)
 {
 	int rc;
 
+#ifdef CONFIG_SBIUNIT
+	int chosen_offset;
+#endif
+
 	if (!fdt)
 		return 0;
 
@@ -26,5 +32,15 @@ int qemu_virt_worldguard_setup(const void *fdt)
 	if (rc)
 		return rc;
 
+#ifdef CONFIG_SBIUNIT
+	chosen_offset = fdt_path_offset(fdt, "/chosen");
+	if (worldguard_is_enabled() && chosen_offset >= 0 &&
+	    fdt_getprop(fdt, chosen_offset, "opensbi,worldguard-sbiunit", NULL)) {
+		rc = sbi_hart_protection_test_register(&qemu_virt_worldguard_test_ops);
+		if (rc && rc != SBI_EALREADY)
+			return rc;
+	}
+#endif
+
 	return 0;
 }
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
