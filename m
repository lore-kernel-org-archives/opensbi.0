Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7EF8606A325
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Aar0gMJu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ME6c1R0Af2BUGs1hRZIVhnZd3JmD2dPtr+LqN7d3QA=; b=Aar0gMJuw6pM1ZkE5OitliC7H3
	omNKDW3fRY3DWZF0yyrJWcMDrOBGPEghVkXqZ6G02hlhNcqxOh5AxmCyGinHPwgu9J52larOnMEql
	CzZkub3XAg5xqHzH3wEGbVBCHgTlJ0DDYn0WoBGnUGvTXSyjfRizO53AnMeuz3F0w2D+r3F4Z0/xV
	+khDhWC1H/0T6mgcObTt5MfB9/FXQ7CY9xhvXKhHntekwr6ekNrlrBqPMU5djDPuN7peeZM04Wq9V
	8Ar85ej6S4J77OhL2hq2LmiizAVGHJqz7110cgtkIdgDlfosjLUTfz9Za7m90qp3dG//tmlJylUIN
	6uOOWH7w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcj-00000002zBo-3Bc8;
	Sat, 12 Dec 2026 11:50:45 +0000
Received: from smtpbguseast1.qq.com ([54.204.34.129])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcd-00000002z6q-2Wvy
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:41 +0000
X-QQ-mid: zesmtpgz3t1797076199t71822985
X-QQ-Originating-IP: FJOttxKrTQWVYsSG7BDnbKzdBpvafufdLtQVCPt445Y=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:49:58 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 1227834000480856344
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
Subject: [RFC PATCH 4/6] rust: Add console, domain and error interfaces
Date: Sat, 12 Dec 2026 19:49:40 +0800
Message-ID: <1D9ADF7F8ABBED02+20261212114943.586-5-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NG63YEgwc4yzu68eh61+GMPS8/a1gW0a5lt6A4kfIvrCOeCYvY/XVi1H
	Yy2kCpuBTAEHzzg9efBHuENN4/Z77gs2Ds4GULBiaCcmgrtafbF0vXUglSESCGBcXMT2mVX
	nbQO/8RQitN/DAPO8kh1PGK1OVJUXhNlMHutUBnBBqLeC62QBbBHGw8x292Z7Y8GLV++DnR
	YIGpz78Xy420bisQ9BbSQ9H18nVWN6ZuAuYpgch8F1SF5rtre6mK2FelGkY6iNlQU2kbngu
	g9ou8HllUi7ijAikxjMh8PVq9b26T+RGNFty8X8BVESe+iPvaMtsny/gbLGu7u224LvQcH/
	I5W7DgQRAatS5D+A1mVTD4SSceO8SbEu3lWPpPF0L5lG6ObbqKHP/Up0OsS9h74EOwK8I67
	Bb7c1otKF1NcuOgxqS42wPcuKoCATWZ0kEgRyiHi79acBB+79ia/NY5OdDM2Std7xoTEnVi
	C+2+V1alED5gQ0xrQJ8YmyAWcDnhW9YXG4Je6BaY1BvdMsX1vnAIX3KMGPUlXTZZ6s36szv
	3VF3RFftjivIfOAAElmZqYTZZy8ZzlZdfyxrRXKNO06J4flqf5xxBtvcil8HI5cxJwP0kVI
	wu9L3QcjRlEEXDBhqACqtcrjHETL2N9LuF2lOfYyKJ7lKBPGYeH89V+6gLl8yvZenfa4Ic1
	rA3SgpoSOmXl99eS4gE8uEgSFsUFgJRjPm476GKSnCWWY7t87YiMhrA7blssDen5up+y6Vs
	/Fy0f6w2KuRa7LrZQ04xVWADdcCdLSrVmvfKxBGpAwps4lL8vu5VRWm0usYhBHNpN/Z5+OS
	ftGWTYFgI7e5MGxmimUwLNW7mCE6NX9zjkgbcrTVL1P+B6r+no9iQ2eUVPMoH73rAtr6Jlj
	SE9PkZAxT+fpr68Kf4nRtoZUdSvCwhooa1lQFDIGpsVT3/VswvByWN1cc7chLby3Xg2je+y
	G9L+JUUb0uNhyb40VAipY4AylnovhGHnUJLxcqAlm83XmZAxGeyVs07+DiN7r157mfNqhc7
	3l9OiXwaX9JAoQG4z4CkWiSLqjLP5srhD2ezmOz2nRK4qHo2eA
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035040_399090_DB8FEB6B 
X-CRM114-Status: GOOD (  13.41  )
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

Provide a console trait and a C-compatible console descriptor for
Rust drivers. Expose the domain memory range registration interface
and the SBI error codes needed during device initialization.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 rust/opensbi/console.rs | 58 +++++++++++++++++++++++++++++++++++++++++
 rust/opensbi/domain.rs  | 41 +++++++++++++++++++++++++++++
 rust/opensbi/error.rs   |  8 ++++++
 rust/opensbi/lib.rs     |  5 ++++
 4 files changed, 112 insertions(+)
 create mode 100644 rust/opensbi/console.rs
 create mode 100644 rust/opensbi/domain.rs
 create mode 100644 rust/opensbi/error.rs

diff --git a/rust/opensbi/console.rs b/rust/opensbi/console.rs
new file mode 100644
index 00000000..be761337
--- /dev/null
+++ b/rust/opensbi/console.rs
@@ -0,0 +1,58 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+//! OpenSBI console registration.
+
+use core::ffi::{c_char, c_int, c_ulong};
+
+/// OpenSBI callbacks take no context pointer. Drivers manage their own state.
+pub trait Console {
+    /// NUL-padded name for `struct sbi_console_device`.
+    const NAME: [c_char; 32];
+
+    fn putc(ch: u8);
+    fn getc() -> Option<u8>;
+}
+
+/// C layout of `struct sbi_console_device`.
+#[repr(C)]
+pub struct ConsoleDevice {
+    name: [c_char; 32],
+    console_putc: extern "C" fn(c_char),
+    console_puts: Option<extern "C" fn(*const c_char, c_ulong) -> c_ulong>,
+    console_getc: extern "C" fn() -> c_int,
+}
+
+extern "C" {
+    fn sbi_console_set_device(console: *const ConsoleDevice);
+}
+
+impl ConsoleDevice {
+    /// Build a static console descriptor for a driver.
+    pub const fn new<T: Console>() -> Self {
+        extern "C" fn putc<T: Console>(ch: c_char) {
+            T::putc(ch);
+        }
+
+        extern "C" fn getc<T: Console>() -> c_int {
+            T::getc().map_or(-1, c_int::from)
+        }
+
+        const { assert!(T::NAME[31] == 0) };
+        Self {
+            name: T::NAME,
+            console_putc: putc::<T>,
+            console_puts: None,
+            console_getc: getc::<T>,
+        }
+    }
+
+    /// Register the console and flush any buffered output.
+    ///
+    /// # Safety
+    ///
+    /// Call during exclusive cold boot after initializing the device.
+    pub unsafe fn register(&'static self) {
+        // SAFETY: Registration is exclusive and the descriptor is static.
+        unsafe { sbi_console_set_device(self) };
+    }
+}
diff --git a/rust/opensbi/domain.rs b/rust/opensbi/domain.rs
new file mode 100644
index 00000000..08ec5e2e
--- /dev/null
+++ b/rust/opensbi/domain.rs
@@ -0,0 +1,41 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+//! Root domain memory regions.
+
+use core::ffi::{c_int, c_ulong, c_void};
+use core::ptr;
+
+pub const PAGE_SIZE: c_ulong = 1 << 12;
+
+// SBI_DOMAIN_MEMREGION_* in sbi/sbi_domain.h.
+const MMIO: c_ulong = 1 << 31;
+const SHARED_SURW_MRW: c_ulong = (3 << 3) | 3;
+
+extern "C" {
+    static mut root: c_void;
+    fn sbi_domain_add_memrange(
+        domain: *mut c_void,
+        base: c_ulong,
+        size: c_ulong,
+        align: c_ulong,
+        flags: c_ulong,
+    ) -> c_int;
+}
+
+/// Share one MMIO page with the root domain.
+///
+/// # Safety
+///
+/// The caller must have exclusive domain access and permission to share the page.
+pub unsafe fn share_mmio_page(base: c_ulong) -> c_int {
+    // SAFETY: The caller authorizes this range and exclusive root domain update.
+    unsafe {
+        sbi_domain_add_memrange(
+            ptr::addr_of_mut!(root),
+            base,
+            PAGE_SIZE,
+            PAGE_SIZE,
+            MMIO | SHARED_SURW_MRW,
+        )
+    }
+}
diff --git a/rust/opensbi/error.rs b/rust/opensbi/error.rs
new file mode 100644
index 00000000..fb010e7b
--- /dev/null
+++ b/rust/opensbi/error.rs
@@ -0,0 +1,8 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+//! OpenSBI error codes.
+
+use core::ffi::c_int;
+
+/// Invalid parameter, as defined in `sbi/sbi_ecall_interface.h`.
+pub const SBI_ERR_INVALID_PARAM: c_int = -3;
diff --git a/rust/opensbi/lib.rs b/rust/opensbi/lib.rs
index 5b0fdf15..acc7d587 100644
--- a/rust/opensbi/lib.rs
+++ b/rust/opensbi/lib.rs
@@ -3,3 +3,8 @@
 //! The `opensbi` crate.
 
 #![no_std]
+#![deny(unsafe_op_in_unsafe_fn, improper_ctypes, improper_ctypes_definitions)]
+
+pub mod console;
+pub mod domain;
+pub mod error;
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
