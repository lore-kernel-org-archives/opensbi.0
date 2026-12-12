Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21522606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:50:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=f8UJcFOT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sddjOQeYyE4I1MATwbequ/cb0k3S7+Q0wbbIQy11r2Q=; b=f8UJcFOTrwXaW40zOvag3T/4PO
	18qSsxITC1gF3i8qZPX5bpsVwtW0bC3V3j85bfiS+yGXNkKOR3YkE1KQECzbWodJo3580R6DD7GSf
	/DWpvfq/YY/DV+wQYiB94ERgENXhCSn5ZoNApb//VjnKBMeTl7TjieU27KtSFSPoCB7mgXZzKvnt+
	OYoKJoKXu9WLC5iBKcoYr5kjjgKi1yp1H17746+tHAM5H9WvKFFePJDWFrHmq4wHzEi58DWczv8BM
	sX6RnnSLTgeJqJ7X0JPmOO6xx1+pnmLAsfyLJch1h7OxuckckKXEBegv9AbfzVE7ZEwj24ogNuVpq
	FoUSxP6A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLck-00000002zCI-2p4O;
	Sat, 12 Dec 2026 11:50:46 +0000
Received: from smtpbgbr1.qq.com ([54.207.19.206])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLce-00000002z5u-0Ww0
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:42 +0000
X-QQ-mid: zesmtpgz3t1797076194tabfc1a4d
X-QQ-Originating-IP: MzUw5f8Ivfp0q2WCEy3+8knMCAl8dfkFzwCl703sql4=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:49:52 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 11914690828116757571
EX-QQ-RecipientCnt: 12
From: Zhouqi Jiang <luojia@rustsbi.com>
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Guodong Xu <docularxu@msn.com>,
	Chao Liu <chao.liu@processmission.com>,
	Dongliang Mu <dzm91@hust.edu.cn>,
	NanamiKite <nanami@yosoro.hk>,
	Yujie Zhu <libriunc@gmail.com>,
	Samuel Holland <samuel.holland@sifive.com>,
	Bo Gan <ganboing@gmail.com>,
	Yu-Chien Peter Lin <peter.lin@sifive.com>,
	contact@rustsbi.com
Subject: [RFC PATCH 2/6] Makefile: Add experimental Rust build support
Date: Sat, 12 Dec 2026 19:49:38 +0800
Message-ID: <1322F023A7C75C86+20261212114943.586-3-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mh0xRtMdhgZRWH845V81x9p8VUqr8UEc83M+aIR6vkLs7L0yhW2abMbd
	/zfb8wIyklfXkdckoOxQnyNkIo158Abpix5Pdzeeer80VXN4U/nfhCbENKuli2kpDzJl1mG
	g/x/TlzfPYhH4zTJjAYPg6cdyXP9SgWsBGbA4t0vg2JGRoiTDFZYKr8io/QTIXM6U4IjbaN
	ZQIDWiUEsf3t8oypY3/H8r4iPnQTgzRdjym271pQcbEOukcW65EqnobYTssskZ+gH59Ycn6
	BjylAdoh0KtSBhcF7ta5p7EXmb6q6/Vue3GpdNHKf5IUYWeJ7+bAcqa45ZobQ8dqXss7nkj
	D4jXocNlLoKA1FjekHzu56RFbrnU+OQDlUlQQMgjU9DgX7ObtRq99L4F/rJ/UIspuNNiBAa
	25+hv2Os4Ek2t+J9jfqGAf1yhAu3H1gqjnkhmZniSSu9nZR/SyLkJteAwSqz8hnPUCEEU5x
	Hcn/TcXofPL/oRIV0eqcDgtUIvC3Qtq9Y+XLsTgih3krVkCVkTKe1N3NeRtDQoHpyKKWKkO
	SsdOVExThubty0SAop4bbph3w8TWDEVFdh1QpA41OxOYxD1OQQxtCULw/r9oHCJKLSDZI2O
	CZFj0Dubb9NyUGz3sPR6CvGij3ktgpbUou/K+4T2k4SSoHZronuBaMAKUICoijXqJ96pom3
	M0pIV5ZYp9RPr9AXWdMSiiYI+Mlirosyoc7i+iwb1cZDY3eabE0uJFodfYJyHQ+OC5P+JZx
	2KbxNvpYGeCow5knAMlGOKVdayePt4pZeYK0ntokn8NlIAmAKooKu7BZzRI++6+Iq2qNlGZ
	JKygp3klWVtIf31dED/lrXqp9GB6w/l7kCkHHQLmCudd20OkhUyWx9FlAAb3Y1STvySHUdg
	gzi7dFXBuNTY7hYHgsa3uab+MsvNRJhWHG2UINhGiVGP46UwCMK15VLuNe6ZSKR/9Zvin4s
	n0V3VbugP+AXHY9MOxD7z6IAQPLy+4sBHLk8rGzrpCbq30oAg1mTaWR0W+n9X76+VWN5XPY
	BClfDNAX4TJlajkGNIuZF1tmK4s7PzNSK0QBsYIw==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035041_046185_3F2F15E7 
X-CRM114-Status: GOOD (  12.75  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Introduce CONFIG_RUST to build a no_std opensbi crate with rustc.
Use the RISC-V IMAC bare-metal targets for the ilp32 and lp64 ABIs
and emit dependency files alongside the objects.

Include the crate in libsbi.a and libplatsbi.a. The initial crate is
empty so enabling the option alone adds no code to the firmware.
Leave the option disabled by default so existing builds do not need
a Rust toolchain.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 Makefile            | 21 +++++++++++++++++++++
 lib/sbi/Kconfig     | 10 ++++++++++
 rust/objects.mk     |  3 +++
 rust/opensbi/lib.rs |  5 +++++
 4 files changed, 39 insertions(+)
 create mode 100644 rust/objects.mk
 create mode 100644 rust/opensbi/lib.rs

diff --git a/Makefile b/Makefile
index ec29697a..315a1ff6 100644
--- a/Makefile
+++ b/Makefile
@@ -285,11 +285,13 @@ ifdef PLATFORM
 include $(platform-object-mks)
 endif
 include $(libsbi-object-mks)
+include $(src_dir)/rust/objects.mk
 include $(libsbiutils-object-mks)
 include $(firmware-object-mks)
 
 # Setup list of objects
 libsbi-objs-path-y=$(foreach obj,$(libsbi-objs-y),$(build_dir)/lib/sbi/$(obj))
+libsbi-objs-path-y+=$(addprefix $(build_dir)/rust/,$(rust-objs-y))
 ifdef PLATFORM
 libsbiutils-objs-path-y=$(foreach obj,$(libsbiutils-objs-y),$(platform_build_dir)/lib/utils/$(obj))
 platform-objs-path-y=$(foreach obj,$(platform-objs-y),$(platform_build_dir)/$(obj))
@@ -408,6 +410,16 @@ CFLAGS		+=	$(platform-cflags-y)
 CFLAGS		+=	-fPIE -pie
 CFLAGS		+=	$(firmware-cflags-y)
 
+ifeq ($(CONFIG_RUST),y)
+  ifeq ($(filter ilp32 lp64,$(PLATFORM_RISCV_ABI)),)
+    $(error Rust support requires the ilp32 or lp64 ABI)
+  endif
+RUSTC		?=	rustc
+RUSTFLAGS	=	--target riscv$(PLATFORM_RISCV_XLEN)imac-unknown-none-elf
+RUSTFLAGS	+=	--edition=2021 --crate-type=lib -C panic=abort -C opt-level=s
+RUSTFLAGS	+=	-C code-model=medium -C relocation-model=pic
+endif
+
 CPPFLAGS	+=	$(GENFLAGS)
 CPPFLAGS	+=	$(platform-cppflags-y)
 CPPFLAGS	+=	$(firmware-cppflags-y)
@@ -540,6 +552,10 @@ compile_cc_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 compile_cc = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CC        $(subst $(build_dir)/,,$(1))"; \
 	     $(CC) $(CFLAGS) $(call dynamic_flags,$(1),$(2)) -c $(2) -o $(1)
+compile_rust = $(CMD_PREFIX)mkdir -p $(dir $(1)); \
+	     $(pretty_echo) " RUSTC     $(subst $(build_dir)/,,$(1))"; \
+	     MAKEFLAGS= $(RUSTC) $(RUSTFLAGS) --crate-name $(3) --out-dir $(dir $(1)) \
+	       --emit=obj=$(1),dep-info=$(1:.o=.dep) $(2)
 compile_as_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " AS-DEP    $(subst $(build_dir)/,,$(1))"; \
 	     printf %s `dirname $(1)`/ > $(1) && \
@@ -608,6 +624,11 @@ $(build_dir)/%.dep: $(src_dir)/%.c $(KCONFIG_AUTOHEADER)
 $(build_dir)/%.o: $(src_dir)/%.c
 	$(call compile_cc,$@,$<)
 
+ifeq ($(CONFIG_RUST),y)
+$(build_dir)/rust/%.o: $(src_dir)/rust/%/lib.rs $(KCONFIG_AUTOHEADER)
+	$(call compile_rust,$@,$<,$*)
+endif
+
 $(build_dir)/%.o: $(build_dir)/%.c
 	$(call compile_cc,$@,$<)
 
diff --git a/lib/sbi/Kconfig b/lib/sbi/Kconfig
index 24132eaa..29c7e16f 100644
--- a/lib/sbi/Kconfig
+++ b/lib/sbi/Kconfig
@@ -95,4 +95,14 @@ config SBI_ECALL_SSE
 config SBI_ECALL_MPXY
 	bool "MPXY extension"
 	default y
+
+config RUST
+	bool "Experimental Rust support"
+	help
+	  Enable building OpenSBI components written in Rust.
+	  This requires rustc with the appropriate RISC-V IMAC
+	  bare-metal target installed.
+
+	  If unsure, say N.
+
 endmenu
diff --git a/rust/objects.mk b/rust/objects.mk
new file mode 100644
index 00000000..aa93f9aa
--- /dev/null
+++ b/rust/objects.mk
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: BSD-2-Clause
+
+rust-objs-$(CONFIG_RUST) += opensbi.o
diff --git a/rust/opensbi/lib.rs b/rust/opensbi/lib.rs
new file mode 100644
index 00000000..5b0fdf15
--- /dev/null
+++ b/rust/opensbi/lib.rs
@@ -0,0 +1,5 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+//! The `opensbi` crate.
+
+#![no_std]
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
