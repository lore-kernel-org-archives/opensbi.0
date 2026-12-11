Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB54C606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tBiERno4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c59SAfB5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cYnIfROXhuDe+eiMqG+t/mf2X6l70/tQs64r4DLPsgU=; b=tBiERno4AxxwcuthEjXPJqg24e
	XAd/zmZVax25grlbSK3nazsZqbLfCeF3IbK3SLVdG4HmCfOEXAfaSJgEPjzXcXXERc1SeT1Huvj5i
	Kwo+812ugQxAtWXzpqvxXzA4WIh4tcR2cMKVr27515eRKwkUxQOhe1yRjbY7vh/w0PL3wwnNF9g9A
	lcwE0fwzu0mPiSqApUyvUmMQzjOA5LP8mMs5hX46Xq0sjIy/vOKAXcgVZ7PjtyxVDIYstd8p9H8jc
	PsdnUzZyTjBqeZQasSYcEjrliqZZcAC28jrnhLD/AJvrJxs+0zwOkv/xSlvPQISA3f/FrCuRVxSLy
	w9pPfk9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SL-00000001JED-0pAZ;
	Fri, 11 Dec 2026 16:26:49 +0000
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SH-00000001JB4-3xZq
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:47 +0000
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-930c0f9c1b1so92215285a.1
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006405; x=1797611205; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eiKBIafVmoL8H5LHnCOXVFeHP2KHAhaayxD/9QzmWk=;
        b=c59SAfB5EyI41Wym7VoeMhPufH+7GWYmd+/f32S5SQ3Y2+JwhsDFbZ+p8xLN2JzQTv
         lmukQf5kuM8mBw51B6AbjYeyIc/BxHigMaxCJjRSIe6PqIbWU0+SL8Bh5qqi3OgUzqNt
         GBC1Pb3YsrbFM5JPtY4tMXbxaS2YqJq69aQEnGarHaWxuZfEFKCrFtU4SpHMyB4AJBUq
         Dein0XwfRfLc4JwehMWqFa8+4i4Pv6Hhm//E2m7MDr2fwWkLoYDjkICyQKpaXL/iyRVN
         0ryF3d1nisAAzJsWZmZI4V/aB49DFWEDndzNecqdwRW/5vJDNcsJ1PznEfbvqao29TQ4
         4PhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006405; x=1797611205;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eiKBIafVmoL8H5LHnCOXVFeHP2KHAhaayxD/9QzmWk=;
        b=jtUWZufthWEiQuLiqkoHZaYX9ChQQoPAJiLl5DsSOwHG71cQKI2Tw/AWugc6OHv5TC
         e1Kzi83ZF7+aC1dVttcAB8yiRgLy0cjsEMXcTYMRh5W/jliUdqy6tOgaLx5AYfv42gmd
         a0CprLS7rLHcdLjshWcYZS8c3rmc5TojIMKAVHAPe638xPy1vCsfnmyDhrtlJZlff583
         Ah1I4SuedEQRCNlCCR9fWruM08x/7vAboArfb1KjbUgi8KmQssp7EisZn8NG7pPgqVdl
         kp8YyUtT15970UgqHuKqpoOpvArKZ3J6/RD4IcSUH1QaJLmayN/XOxdrHD9cs8tyT6CJ
         NvjQ==
X-Gm-Message-State: APuU4Z+g1XT1w+upQ3oilyaydwHMUpWTRV0ajS8v/aYxb3dKXnsZDt7H
	AvF8oxygCoR3QuOdESRS6d9pisCtQ9az4KdnRfikktNzQ0uLR6gwOK7H4uCRaQ==
X-Gm-Gg: AZFdTZefJdcMrnG8CAaOpNtd2weTLEydcPMju7TrG0Qlxv926QliaZhrT9Zw5v5TB6i
	8LcgFswIT681tXKxv6VEYj1fXgMBNzbB3aXw1E8BBvt/oECYtAMbYSQPH1hcdPOPVIHZq0x4XsN
	JFbmxNAnWZErptqCac+AyoyD18O+IgrTfB7dFe/UOliLDv7IEVFIVNc9ybYnZ/enutqhG4rJbWr
	ujgp+OEdO3hd3F75ZVYogAEoZb5zrAT1D1pLKWI0x1tWi0lsDNrYscxdZq6DEGm/Z8yXWlBfX7s
	3Zo+YwUcM09qvC3RuamTI/Wg2yjXkVPc0ZU5CsN7/Zf9p8lY8osW40EVklWLHmuubI/HNEX7q7G
	/jivTq6fNh6Xl31UZo8RlJme3mjPREH+t44zq6ab8inb4L+sNMggr5XgIJ2e/SxJxHO1wFzbE4R
	h/N3AxSncVdZphyzgmTt8UJUdrY9uWfPSLO+zlZgj4rEoyekbCOKlYAv3es1kDDy2X4MRx4u7Da
	Z9i+52nlNdOttnq7/xe7uNrx5wHyEZEGZ3w7XDkwVaHRtLb7KOOZjexXe6a1QveyzXwZ8YEn5+b
	UzXxEE47WsZfQFk54rTA7DTgtRC4kj4ziQD4vHA3OGeHUrDpbDcb/m7klRMGXcbkV5y6c/l9MfF
	rerrVgjAmRT/26yu10HsBmZLLlCwFWtAACoZvLKV8R70/yBk+MnNhRcTS
X-Received: by 2002:a05:620a:2941:b0:949:873d:3dbf with SMTP id af79cd13be357-94ae6dce09bmr479502185a.59.1797006404795;
        Fri, 11 Dec 2026 08:26:44 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:44 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 4/7] test: add generic hart protection SBIUNIT plumbing
Date: Fri, 11 Dec 2026 11:26:22 -0500
Message-Id: <20261211162625.47298-5-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082646_014159_D204140B 
X-CRM114-Status: GOOD (  22.07  )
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

Add a mechanism-independent SBIUNIT suite for hart protection, with
registration and dispatch of boot, failure, domain-state and quiesce
callbacks supplied by platform-specific tests.

Exercise protection reconfiguration across domain transitions and
restore the current domain protection state before the relevant tests.
Add SBIUNIT skip reporting so tests without callbacks or an available
domain do not report a misleading pass.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 include/sbi/sbi_hart_protection_test.h |  35 ++++++++
 include/sbi/sbi_unit_test.h            |   7 ++
 lib/sbi/objects.mk                     |   3 +
 lib/sbi/sbi_hart_protection_test.c     | 119 +++++++++++++++++++++++++
 lib/sbi/sbi_hart_protection_testlib.c  | 115 ++++++++++++++++++++++++
 lib/sbi/tests/sbi_unit_test.c          |  15 ++--
 6 files changed, 289 insertions(+), 5 deletions(-)
 create mode 100644 include/sbi/sbi_hart_protection_test.h
 create mode 100644 lib/sbi/sbi_hart_protection_test.c
 create mode 100644 lib/sbi/sbi_hart_protection_testlib.c

diff --git a/include/sbi/sbi_hart_protection_test.h b/include/sbi/sbi_hart_protection_test.h
new file mode 100644
index 00000000..b246bfde
--- /dev/null
+++ b/include/sbi/sbi_hart_protection_test.h
@@ -0,0 +1,35 @@
+/* SPDX-License-Identifier: BSD-2-Clause */
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#ifndef __SBI_HART_PROTECTION_TEST_H__
+#define __SBI_HART_PROTECTION_TEST_H__
+
+#include <sbi/sbi_domain.h>
+#include <sbi/sbi_unit_test.h>
+
+#ifdef CONFIG_SBIUNIT
+struct sbi_hart_protection_test_ops {
+	void (*boot_test)(struct sbiunit_test_case *test);
+	void (*failure_test)(struct sbiunit_test_case *test);
+	void (*domain_state_test)(struct sbiunit_test_case *test,
+				  const struct sbi_domain *dom);
+	void (*domain_quiesce_test)(struct sbiunit_test_case *test,
+				    const struct sbi_domain *dom);
+};
+
+int sbi_hart_protection_test_register(const struct sbi_hart_protection_test_ops
+				      *test_ops);
+bool sbi_hart_protection_test_has_domain_callbacks(void);
+void sbi_hart_protection_test_boot(struct sbiunit_test_case *test);
+void sbi_hart_protection_test_failure(struct sbiunit_test_case *test);
+void sbi_hart_protection_test_domain_state(struct sbiunit_test_case *test,
+					   const struct sbi_domain *dom);
+void sbi_hart_protection_test_domain_quiesced(struct sbiunit_test_case *test,
+					      const struct sbi_domain *dom);
+#endif
+
+#endif
diff --git a/include/sbi/sbi_unit_test.h b/include/sbi/sbi_unit_test.h
index 448c0486..8a3070f6 100644
--- a/include/sbi/sbi_unit_test.h
+++ b/include/sbi/sbi_unit_test.h
@@ -14,6 +14,7 @@
 struct sbiunit_test_case {
 	const char *name;
 	bool failed;
+	bool skipped;
 	void (*test_func)(struct sbiunit_test_case *test);
 };
 
@@ -27,6 +28,7 @@ struct sbiunit_test_suite {
 	{				\
 		.name = #func,		\
 		.failed = false,	\
+		.skipped = false,	\
 		.test_func = (func)	\
 	}
 
@@ -45,6 +47,11 @@ struct sbiunit_test_suite {
 #define SBIUNIT_INFO(test, msg) sbi_printf(_sbiunit_msg(test, msg))
 #define SBIUNIT_PANIC(test, msg) sbi_panic(_sbiunit_msg(test, msg))
 
+#define SBIUNIT_SKIP(test, msg) do {		\
+	(test)->skipped = true;			\
+	SBIUNIT_INFO(test, msg "\n");		\
+} while (0)
+
 #define SBIUNIT_EXPECT(test, cond) do {							\
 	if (!(cond)) {									\
 		test->failed = true;							\
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index 355ae6e9..1acda7c2 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -11,6 +11,9 @@ libsbi-objs-y += riscv_asm.o
 libsbi-objs-y += riscv_atomic.o
 libsbi-objs-y += riscv_hardfp.o
 libsbi-objs-y += riscv_locks.o
+libsbi-objs-$(CONFIG_SBIUNIT) += sbi_hart_protection_testlib.o
+libsbi-objs-$(CONFIG_SBIUNIT) += sbi_hart_protection_test.o
+carray-sbi_unit_tests-$(CONFIG_SBIUNIT) += hart_protection_test_suite
 
 libsbi-objs-y += sbi_ecall.o
 libsbi-objs-y += sbi_ecall_exts.carray.o
diff --git a/lib/sbi/sbi_hart_protection_test.c b/lib/sbi/sbi_hart_protection_test.c
new file mode 100644
index 00000000..ba604427
--- /dev/null
+++ b/lib/sbi/sbi_hart_protection_test.c
@@ -0,0 +1,119 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+#include <sbi/sbi_domain.h>
+#include <sbi/sbi_domain_context.h>
+#include <sbi/sbi_hart.h>
+#include <sbi/sbi_hartmask.h>
+#include <sbi/sbi_hart_protection.h>
+#include <sbi/sbi_hart_protection_test.h>
+#include <sbi/sbi_scratch.h>
+#include <sbi/sbi_unit_test.h>
+
+static u32 hprot_collect_switch_domains(struct sbi_domain *current,
+					struct sbi_domain **targets,
+					u32 max_targets)
+{
+	u32 count = 0;
+	u32 hartindex = current_hartindex();
+	struct sbi_domain *dom;
+
+	if (!targets || !max_targets)
+		return 0;
+
+	sbi_domain_for_each(dom) {
+		if (dom == current || dom == &root)
+			continue;
+		if (!dom->possible_harts ||
+		    !sbi_hartmask_test_hartindex(hartindex, dom->possible_harts))
+			continue;
+
+		targets[count++] = dom;
+		if (count == max_targets)
+			return count;
+	}
+
+	if (current != &root && count < max_targets)
+		targets[count++] = &root;
+
+	return count;
+}
+
+static void hprot_domain_switch_test(struct sbiunit_test_case *test)
+{
+	struct sbi_domain *cur_dom = sbi_domain_thishart_ptr();
+	struct sbi_domain *active_dom;
+	struct sbi_domain *switch_doms[2];
+	u32 switch_count;
+	u32 i;
+	struct sbi_scratch *scratch = sbi_scratch_thishart_ptr();
+	bool debug_on = false;
+
+	SBIUNIT_ASSERT_NE(test, cur_dom, NULL);
+	if (!sbi_hart_protection_test_has_domain_callbacks()) {
+		SBIUNIT_SKIP(test, "No hart protection domain test registered");
+		return;
+	}
+
+	if (scratch->options & SBI_SCRATCH_DEBUG_PRINTS)
+		debug_on = true;
+	else
+		scratch->options |= SBI_SCRATCH_DEBUG_PRINTS;
+
+	switch_count = hprot_collect_switch_domains(cur_dom, switch_doms, 2);
+
+	if (!switch_count) {
+		SBIUNIT_SKIP(test, "No domain available for switching");
+		goto out;
+	}
+
+	SBIUNIT_ASSERT_EQ(test,
+			  sbi_hart_protection_configure(scratch, cur_dom), 0);
+	sbi_hart_protection_unconfigure(scratch, cur_dom);
+	sbi_hart_protection_test_domain_quiesced(test, cur_dom);
+	SBIUNIT_ASSERT_EQ(test,
+			  sbi_hart_protection_configure(scratch, switch_doms[0]),
+			  0);
+	sbi_hart_protection_test_domain_state(test, switch_doms[0]);
+	sbi_hart_protection_unconfigure(scratch, switch_doms[0]);
+	sbi_hart_protection_test_domain_quiesced(test, switch_doms[0]);
+	SBIUNIT_ASSERT_EQ(test,
+			  sbi_hart_protection_configure(scratch, cur_dom), 0);
+	sbi_hart_protection_test_domain_state(test, cur_dom);
+
+	active_dom = cur_dom;
+	for (i = 0; i < switch_count; i++) {
+		SBIUNIT_ASSERT_EQ(test,
+				  sbi_hart_protection_reconfigure(scratch,
+								  active_dom,
+								  switch_doms[i]),
+				  0);
+		sbi_hart_protection_test_domain_state(test, switch_doms[i]);
+		active_dom = switch_doms[i];
+	}
+
+	if (active_dom != cur_dom) {
+		SBIUNIT_ASSERT_EQ(test,
+				  sbi_hart_protection_reconfigure(scratch,
+								  active_dom,
+								  cur_dom),
+				  0);
+		sbi_hart_protection_test_domain_state(test, cur_dom);
+	}
+
+out:
+	if (!debug_on)
+		scratch->options &= ~SBI_SCRATCH_DEBUG_PRINTS;
+}
+
+static struct sbiunit_test_case hprot_test_cases[] = {
+	SBIUNIT_TEST_CASE(sbi_hart_protection_test_boot),
+	SBIUNIT_TEST_CASE(sbi_hart_protection_test_failure),
+	SBIUNIT_TEST_CASE(hprot_domain_switch_test),
+	SBIUNIT_END_CASE,
+};
+
+SBIUNIT_TEST_SUITE(hart_protection_test_suite, hprot_test_cases);
diff --git a/lib/sbi/sbi_hart_protection_testlib.c b/lib/sbi/sbi_hart_protection_testlib.c
new file mode 100644
index 00000000..2c046a87
--- /dev/null
+++ b/lib/sbi/sbi_hart_protection_testlib.c
@@ -0,0 +1,115 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/*
+ * Copyright (c) 2026 RISCstar Solutions Corporation.
+ *
+ * Author: Raymond Mao <raymond.mao@riscstar.com>
+ */
+
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_heap.h>
+#include <sbi/sbi_hart_protection_test.h>
+#include <sbi/sbi_list.h>
+
+struct sbi_hart_protection_test_node {
+	const struct sbi_hart_protection_test_ops *test_ops;
+	struct sbi_dlist node;
+};
+
+static SBI_LIST_HEAD(hart_protection_test_ops_list);
+
+int sbi_hart_protection_test_register(const struct sbi_hart_protection_test_ops
+				      *test_ops)
+{
+	struct sbi_hart_protection_test_node *node;
+	struct sbi_hart_protection_test_node *entry;
+
+	if (!test_ops)
+		return SBI_EINVAL;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (entry->test_ops == test_ops)
+			return SBI_EALREADY;
+	}
+
+	node = sbi_zalloc(sizeof(*node));
+	if (!node)
+		return SBI_ENOMEM;
+
+	node->test_ops = test_ops;
+	SBI_INIT_LIST_HEAD(&node->node);
+	sbi_list_add_tail(&node->node, &hart_protection_test_ops_list);
+
+	return 0;
+}
+
+void sbi_hart_protection_test_boot(struct sbiunit_test_case *test)
+{
+	struct sbi_hart_protection_test_node *entry;
+	bool ran = false;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (!entry->test_ops->boot_test)
+			continue;
+		ran = true;
+		entry->test_ops->boot_test(test);
+	}
+	if (!ran)
+		SBIUNIT_SKIP(test, "No hart protection boot test registered");
+}
+
+void sbi_hart_protection_test_failure(struct sbiunit_test_case *test)
+{
+	struct sbi_hart_protection_test_node *entry;
+	bool ran = false;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (!entry->test_ops->failure_test)
+			continue;
+		ran = true;
+		entry->test_ops->failure_test(test);
+	}
+	if (!ran)
+		SBIUNIT_SKIP(test, "No hart protection failure test registered");
+}
+
+bool sbi_hart_protection_test_has_domain_callbacks(void)
+{
+	struct sbi_hart_protection_test_node *entry;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (entry->test_ops->domain_state_test ||
+		    entry->test_ops->domain_quiesce_test)
+			return true;
+	}
+	return false;
+}
+
+void sbi_hart_protection_test_domain_state(struct sbiunit_test_case *test,
+					   const struct sbi_domain *dom)
+{
+	struct sbi_hart_protection_test_node *entry;
+
+	if (!dom)
+		return;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (!entry->test_ops->domain_state_test)
+			continue;
+		entry->test_ops->domain_state_test(test, dom);
+	}
+}
+
+void sbi_hart_protection_test_domain_quiesced(struct sbiunit_test_case *test,
+					      const struct sbi_domain *dom)
+{
+	struct sbi_hart_protection_test_node *entry;
+
+	if (!dom)
+		return;
+
+	sbi_list_for_each_entry(entry, &hart_protection_test_ops_list, node) {
+		if (!entry->test_ops->domain_quiesce_test)
+			continue;
+		entry->test_ops->domain_quiesce_test(test, dom);
+	}
+}
diff --git a/lib/sbi/tests/sbi_unit_test.c b/lib/sbi/tests/sbi_unit_test.c
index d5e81568..f303770c 100644
--- a/lib/sbi/tests/sbi_unit_test.c
+++ b/lib/sbi/tests/sbi_unit_test.c
@@ -16,7 +16,7 @@ extern struct sbiunit_test_suite *const sbi_unit_tests[];
 static void run_test_suite(struct sbiunit_test_suite *suite)
 {
 	struct sbiunit_test_case *s_case;
-	u32 count_pass = 0, count_fail = 0;
+	u32 count_pass = 0, count_fail = 0, count_skip = 0;
 
 	sbi_printf("## Running test suite: %s\n", suite->name);
 
@@ -28,17 +28,22 @@ static void run_test_suite(struct sbiunit_test_suite *suite)
 		s_case->test_func(s_case);
 		if (s_case->failed)
 			count_fail++;
+		else if (s_case->skipped)
+			count_skip++;
 		else
 			count_pass++;
 		sbi_printf("%s[%s]%s %s\n",
-			   s_case->failed ? ANSI_COLOR_RED : ANSI_COLOR_GREEN,
-			   s_case->failed ? "FAILED" : "PASSED",
+			   s_case->failed ? ANSI_COLOR_RED :
+			   s_case->skipped ? "" : ANSI_COLOR_GREEN,
+			   s_case->failed ? "FAILED" :
+			   s_case->skipped ? "SKIPPED" : "PASSED",
 			   ANSI_COLOR_RESET, s_case->name);
 		s_case++;
 	}
 
-	sbi_printf("%u PASSED / %u FAILED / %u TOTAL\n", count_pass, count_fail,
-		   count_pass + count_fail);
+	sbi_printf("%u PASSED / %u FAILED / %u SKIPPED / %u TOTAL\n",
+		   count_pass, count_fail, count_skip,
+		   count_pass + count_fail + count_skip);
 }
 
 void run_all_tests(void)
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
