Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FC1C606A31D
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:51:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nx164yWv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HDDDxVlq4YSqxCMXBgehiWwqWBDxdFoKzkd0hCrqo94=; b=nx164yWvwR7RsQniDU0i+0S/TX
	U2y/KA3s37cMkUr0EJ9lSjQhzgDmHC46D0pwv0U86VyXP7MeY8LFHhgHFVkQSwZ6XJTRP1NpisuAw
	pM+okute7SbMgodIPSUY2ESoANl9Hq/GzdupDP1msfE5wXYWILIDQIIC0FBZAOZhK5MNAwj2l6YG/
	Pxpr+1nL2oQZ47LwmzXoUBR4uqaruglNd/rzVcuOB7D3SK2DZgnTNhNKZ6hnxaW0gwC2TswhKI721
	giLIuVyZaqpnhb+WBfC5kX2txWZzLPI9f/WI0QpOAXDLztX0o0IbGKuXMLxzWP+2JOVcRhPBQee00
	WciPLmHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLd0-00000002zIt-0Pad;
	Sat, 12 Dec 2026 11:51:02 +0000
Received: from smtpbgbr2.qq.com ([54.207.22.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLco-00000002z7g-1fMl
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:55 +0000
X-QQ-mid: zesmtpgz3t1797076202t1f1da93b
X-QQ-Originating-IP: UGRlAOz9oFQF4Xve9FLOwTdCSCrJfAH8qxUovu7fzwU=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:50:00 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 15916695461670746145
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
Subject: [RFC PATCH 5/6] lib: utils/serial: Add a Rust implementation of the 8250 UART driver
Date: Sat, 12 Dec 2026 19:49:41 +0800
Message-ID: <F03A8BEF47483B04+20261212114943.586-6-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: NY6OurWw+pG/9nMPG0zqBFnz6oE0sYyuS9+9njA1MZ+ja4Nx+DV52987
	PZXrTrqU696ocH7d/9ozEWGBj3cVHx28gum0LfQCFK8xfxzYIJge0wlLlT43sMtSP80wanV
	vHuzPBUO9sN+RI/x+3KB5YUYze21W4nrekWUUist5tvDv31hM5bIale4Ib9ouB1AzcdiBQU
	jEi5+M4xj+V2qCDmZw37yVVv2WP3G4GGVVjDJaDT5yN+glhFw4xOjuI4H1WtNcqkVWtlZVc
	xVNaRGmgUhBX1g0y+ovid+uTx7sKmGho84OZQrt71sVjQwMovIGN7dFxpRCHCLQx2hLdLOj
	lYIO5t7lzNuSyWP73WJEbMO29QT0VD+HfWIV0woE1PS//bhMdKsmpJqAnx3D1ZvoPh6d7zj
	cx3mH+sbmbA/kGmm3Aw52sTP4Dhj6OJE71zhOVzox8bpjPdqxA1bA+G/n08oX6ZUciTtAf+
	fFSfegHwvzCLypOIo41fnKFaJvldKTCnza0gButKWVw2qgMV7Cc8H22HAfWLZKLy0OBtIEw
	/gxQKIjxfWo+8Yrbjv74R0piLiJYL2V8269rBd9sSOeMBGJvth0dOLZ0+7BMUL90jFa1GJp
	alzh1aupETR0FrwF3+pW4VBVs/A02pILOVP5agIbNTOyi2JJA4pjCFM2Iy8/ZywGaO5CjUx
	fGYdfXeMeBxjo7nVdtAriiynP/6n5HlprQWnnnJJvnuqRYW9N2C5q6ra0Qat0Um/095cDVV
	2T16bKLHPw/gj1pr9itvbq4QmWuPl8aqoDIjYaRJft83kDf93W2dVZfkQZ3q280nm4AVENB
	C67YCbjuWCrW/wpTecOb+AFhvZNpSXeX3Vlff/M0W0mMRqVZs4BrMCo/JcNkXMtiKWkkjCN
	/fNUZKR4L/mEIgOb9Prz7iqLLkIH7Ru9bK8ppPSLqjiWjKvD5f2jRxAbqgcgnCV1pIOSLKn
	x//AFQ6J1fsl1AmKZaNWClOncJ0JU53ioSUes8XpKpHUkhnKLCPMqyo55kiR7rdwX9FTe0h
	AyFefneMetig11THYYRXuPUf4M/yBKWIZmE1khltrZtFSNu+og5YR/7TH61JCC1T6Ojp7OV
	Q==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035051_316954_48C59C9D 
X-CRM114-Status: GOOD (  22.87  )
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

Use the 8250 console to exercise Rust support on QEMU virt. Keep C
as the default and select Rust with CONFIG_SERIAL_UART8250_RUST.

Implement the existing console and per-device interfaces so the FDT
frontend and C callers need no changes. Use volatile accesses with
the same I/O fences as riscv_io.h.

Validate the register layout before registering the console. Keep
the access width with the private descriptor so each character can
use the validated layout. Check descriptors supplied by C on each
call since their contents may change between calls.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 lib/utils/serial/Kconfig     |  10 +
 lib/utils/serial/objects.mk  |   4 +
 lib/utils/serial/uart8250.rs | 366 +++++++++++++++++++++++++++++++++++
 3 files changed, 380 insertions(+)
 create mode 100644 lib/utils/serial/uart8250.rs

diff --git a/lib/utils/serial/Kconfig b/lib/utils/serial/Kconfig
index 15ede441..2b5c35cd 100644
--- a/lib/utils/serial/Kconfig
+++ b/lib/utils/serial/Kconfig
@@ -102,6 +102,16 @@ config SERIAL_UART8250
 	bool "8250 UART support"
 	default n
 
+config SERIAL_UART8250_RUST
+	bool "Rust implementation of the 8250 UART driver"
+	depends on RUST && SERIAL_UART8250
+	help
+	  Enable the Rust implementation of the 8250 UART driver.
+	  It provides the same console and per-device interfaces
+	  as the C implementation.
+
+	  If unsure, say N.
+
 config SERIAL_XILINX_UARTLITE
 	bool "Xilinx UART Lite support"
 	default n
diff --git a/lib/utils/serial/objects.mk b/lib/utils/serial/objects.mk
index d8659602..fc742a2d 100644
--- a/lib/utils/serial/objects.mk
+++ b/lib/utils/serial/objects.mk
@@ -51,6 +51,10 @@ libsbiutils-objs-$(CONFIG_SERIAL_RENESAS_SCIF) += serial/renesas_scif.o
 libsbiutils-objs-$(CONFIG_SERIAL_SHAKTI) += serial/shakti-uart.o
 libsbiutils-objs-$(CONFIG_SERIAL_SIFIVE) += serial/sifive-uart.o
 libsbiutils-objs-$(CONFIG_SERIAL_LITEX) += serial/litex-uart.o
+ifeq ($(CONFIG_SERIAL_UART8250_RUST),y)
+libsbiutils-objs-y += serial/uart8250.rs.o
+else
 libsbiutils-objs-$(CONFIG_SERIAL_UART8250) += serial/uart8250.o
+endif
 libsbiutils-objs-$(CONFIG_SERIAL_XILINX_UARTLITE) += serial/xlnx-uartlite.o
 libsbiutils-objs-$(CONFIG_SERIAL_SEMIHOSTING) += serial/semihosting.o
diff --git a/lib/utils/serial/uart8250.rs b/lib/utils/serial/uart8250.rs
new file mode 100644
index 00000000..ba8a9896
--- /dev/null
+++ b/lib/utils/serial/uart8250.rs
@@ -0,0 +1,366 @@
+// SPDX-License-Identifier: BSD-2-Clause
+
+//! Polled 8250 UART console for OpenSBI.
+//!
+//! Each I/O operation borrows the caller's device descriptor.
+
+#![no_std]
+#![deny(unsafe_op_in_unsafe_fn)]
+#![deny(improper_ctypes, improper_ctypes_definitions)]
+
+use core::arch::asm;
+use core::ffi::{c_char, c_int, c_ulong};
+use core::ptr;
+use opensbi::{console, domain, error::SBI_ERR_INVALID_PARAM};
+
+use mmio::{ReadRegister, RegisterWidth, WriteRegister};
+
+struct Config {
+    in_freq: u32,
+    baudrate: u32,
+    reg_shift: u32,
+    reg_width: u32,
+    reg_offset: u32,
+    caps: u32,
+}
+
+mod ffi {
+    use core::ffi::c_char;
+
+    /// C layout of `struct uart8250_device` in `sbi_utils/serial/uart8250.h`.
+    #[repr(C)]
+    pub struct Device {
+        pub base: *mut c_char,
+        pub in_freq: u32,
+        pub baudrate: u32,
+        pub reg_width: u32,
+        pub reg_shift: u32,
+    }
+
+    impl Device {
+        pub const DISABLED: Self = Self {
+            base: core::ptr::null_mut(),
+            in_freq: 0,
+            baudrate: 0,
+            reg_width: 0,
+            reg_shift: 0,
+        };
+    }
+}
+
+mod mmio {
+    pub const UART_CAP_UUE: u32 = 1;
+    pub const IER_UUE: u8 = 1 << 6;
+    pub const LCR_DLAB: u8 = 1 << 7;
+    pub const LCR_8N1: u8 = 3;
+    pub const FCR_ENABLE: u8 = 1;
+    pub const LSR_DR: u32 = 1;
+    pub const LSR_THRE: u32 = 1 << 5;
+
+    pub enum ReadRegister {
+        Data = 0,
+        LineStatus = 5,
+    }
+
+    pub enum WriteRegister {
+        Data = 0,
+        InterruptEnable = 1,
+        FifoControl = 2,
+        LineControl = 3,
+        ModemControl = 4,
+        Scratch = 7,
+    }
+
+    #[derive(Clone, Copy)]
+    pub enum RegisterWidth {
+        Byte,
+        HalfWord,
+        Word,
+    }
+}
+
+/// A validated 8250 UART that borrows a C device descriptor.
+///
+/// # Invariants
+///
+/// All registers are aligned and within the mapped range.
+struct Uart8250<'a> {
+    dev: &'a ffi::Device,
+    width: RegisterWidth,
+}
+
+impl<'a> Uart8250<'a> {
+    /// Initialize a UART in caller-provided storage.
+    ///
+    /// # Safety
+    ///
+    /// Configure exclusively and keep the UART mapped for all users.
+    unsafe fn new(
+        dev: &'a mut ffi::Device,
+        base: *mut c_char,
+        config: Config,
+        len: usize,
+    ) -> Option<Self> {
+        if base.is_null() {
+            return None;
+        }
+        let offset = config.reg_offset as usize;
+        (base as usize).checked_add(offset)?;
+        *dev = ffi::Device {
+            base: base.wrapping_add(offset),
+            in_freq: config.in_freq,
+            baudrate: config.baudrate,
+            reg_width: config.reg_width,
+            reg_shift: config.reg_shift,
+        };
+        // SAFETY: The caller guarantees the mapping for the device lifetime.
+        let mut uart = unsafe { Self::from_raw(dev, len.checked_sub(offset)?) }?;
+        uart.configure(config.caps);
+        Some(uart)
+    }
+
+    /// Borrow a C descriptor without programming the UART.
+    ///
+    /// # Safety
+    ///
+    /// The descriptor and its UART mapping must remain valid for `'a`.
+    unsafe fn from_raw(dev: *const ffi::Device, available: usize) -> Option<Self> {
+        if !dev.is_aligned() {
+            return None;
+        }
+        // SAFETY: Non-null descriptors are stable for the borrow.
+        let dev = unsafe { dev.as_ref() }?;
+        let width = match dev.reg_width {
+            1 => RegisterWidth::Byte,
+            2 => RegisterWidth::HalfWord,
+            4 => RegisterWidth::Word,
+            _ => return None,
+        };
+        let bytes = dev.reg_width as usize;
+        let stride = 1u32.checked_shl(dev.reg_shift)?;
+        let last = stride.checked_mul(WriteRegister::Scratch as u32)? as usize;
+        let span = last.checked_add(bytes)?;
+        if dev.base.is_null()
+            || stride < dev.reg_width
+            || (dev.base as usize) & (bytes - 1) != 0
+            || span > available
+        {
+            return None;
+        }
+        (dev.base as usize).checked_add(span - 1)?;
+        Some(Self { dev, width })
+    }
+
+    #[inline]
+    const fn address(&self, index: usize) -> *mut c_char {
+        self.dev.base.wrapping_add(index << self.dev.reg_shift)
+    }
+
+    #[inline]
+    fn read(&self, reg: ReadRegister) -> u32 {
+        let addr = self.address(reg as usize);
+        // SAFETY: The register window covers every readable register.
+        unsafe {
+            let value = match self.width {
+                RegisterWidth::Byte => u32::from(ptr::read_volatile(addr)),
+                RegisterWidth::HalfWord => u32::from(ptr::read_volatile(addr.cast::<u16>())),
+                RegisterWidth::Word => ptr::read_volatile(addr.cast::<u32>()),
+            };
+            asm!("fence i, r", options(nostack));
+            value
+        }
+    }
+
+    #[inline]
+    fn write(&self, reg: WriteRegister, value: u8) {
+        let addr = self.address(reg as usize);
+        // SAFETY: The register window covers every writable register.
+        unsafe {
+            asm!("fence w, o", options(nostack));
+            match self.width {
+                RegisterWidth::Byte => ptr::write_volatile(addr, value),
+                RegisterWidth::HalfWord => ptr::write_volatile(addr.cast::<u16>(), value.into()),
+                RegisterWidth::Word => ptr::write_volatile(addr.cast::<u32>(), value.into()),
+            }
+        }
+    }
+
+    #[inline]
+    fn putc(&self, ch: u8) {
+        while self.read(ReadRegister::LineStatus) & mmio::LSR_THRE == 0 {
+            core::hint::spin_loop();
+        }
+        self.write(WriteRegister::Data, ch);
+    }
+
+    #[inline]
+    fn getc(&self) -> Option<u32> {
+        (self.read(ReadRegister::LineStatus) & mmio::LSR_DR != 0)
+            .then(|| self.read(ReadRegister::Data))
+    }
+
+    fn configure(&mut self, caps: u32) {
+        let divisor = divisor(self.dev.in_freq, self.dev.baudrate);
+        let ier = if caps & mmio::UART_CAP_UUE != 0 {
+            mmio::IER_UUE
+        } else {
+            0
+        };
+        self.write(WriteRegister::InterruptEnable, ier);
+        self.write(WriteRegister::LineControl, mmio::LCR_DLAB);
+        if divisor != 0 {
+            // DLAB aliases the data and interrupt registers to DLL and DLM.
+            let [low, high] = divisor.to_le_bytes();
+            self.write(WriteRegister::Data, low);
+            self.write(WriteRegister::InterruptEnable, high);
+        }
+        self.write(WriteRegister::LineControl, mmio::LCR_8N1);
+        self.write(WriteRegister::FifoControl, mmio::FCR_ENABLE);
+        self.write(WriteRegister::ModemControl, 0);
+        let _ = self.getc();
+        self.write(WriteRegister::Scratch, 0);
+    }
+}
+
+// Round freq / (16 * baud) without overflowing or using 64-bit division on RV32.
+#[inline]
+const fn divisor(freq: u32, baud: u32) -> u16 {
+    let Some(clocks) = freq.checked_div(baud) else {
+        return 0;
+    };
+    ((clocks >> 4) + ((clocks >> 3) & 1)) as u16
+}
+
+/// Initialize caller-owned storage, which may be uninitialized on entry.
+///
+/// # Safety
+///
+/// Provide exclusive writable storage and meet `Uart8250::new`'s mapping requirements.
+#[no_mangle]
+unsafe extern "C" fn uart8250_device_init(
+    dev: *mut ffi::Device,
+    base: c_ulong,
+    in_freq: u32,
+    baudrate: u32,
+    reg_shift: u32,
+    reg_width: u32,
+    reg_offset: u32,
+    caps: u32,
+) {
+    if dev.is_null() || !dev.is_aligned() {
+        return;
+    }
+    let config = Config {
+        in_freq,
+        baudrate,
+        reg_shift,
+        reg_width,
+        reg_offset,
+        caps,
+    };
+    let mut device = ffi::Device::DISABLED;
+    // SAFETY: The caller supplies the mapping. The C API has no size argument.
+    if unsafe { Uart8250::new(&mut device, base as *mut c_char, config, usize::MAX) }.is_none() {
+        // The void C API signals an invalid layout with a disabled descriptor.
+        device = ffi::Device::DISABLED;
+    }
+    // SAFETY: The caller grants exclusive storage. Never read the old value.
+    unsafe { dev.write(device) };
+}
+
+/// Wait for the transmitter to become ready and send one byte.
+///
+/// # Safety
+///
+/// The descriptor and mapping must remain valid during I/O.
+#[no_mangle]
+unsafe extern "C" fn uart8250_device_putc(dev: *mut ffi::Device, ch: c_char) {
+    // SAFETY: The borrow ends before returning to C.
+    if let Some(uart) = unsafe { Uart8250::from_raw(dev, usize::MAX) } {
+        uart.putc(ch);
+    }
+}
+
+/// Read one byte or return `-1` if no data is available.
+///
+/// # Safety
+///
+/// Same requirements as `uart8250_device_putc`.
+#[no_mangle]
+unsafe extern "C" fn uart8250_device_getc(dev: *mut ffi::Device) -> c_int {
+    // SAFETY: The borrow ends before returning to C.
+    unsafe { Uart8250::from_raw(dev, usize::MAX) }
+        .and_then(|uart| uart.getc())
+        .map_or(-1, |ch| ch as c_int)
+}
+
+// Written only during exclusive cold boot, before the first callback.
+static mut UART8250_DEV: Option<(ffi::Device, RegisterWidth)> = None;
+static UART8250_CONSOLE: console::ConsoleDevice = console::ConsoleDevice::new::<Uart8250<'_>>();
+
+impl console::Console for Uart8250<'_> {
+    const NAME: [c_char; 32] = *b"uart8250\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0\0";
+
+    #[inline]
+    fn putc(ch: u8) {
+        if let Some(uart) = console_uart() {
+            uart.putc(ch);
+        }
+    }
+
+    #[inline]
+    fn getc() -> Option<u8> {
+        console_uart()?.getc().map(|ch| ch as u8)
+    }
+}
+
+// The private descriptor retains its validated layout after registration.
+#[inline]
+fn console_uart() -> Option<Uart8250<'static>> {
+    // SAFETY: Cold boot publishes the device before callbacks can run.
+    let (dev, width) = unsafe { &*ptr::addr_of!(UART8250_DEV) }.as_ref()?;
+    Some(Uart8250 { dev, width: *width })
+}
+
+/// Initialize the UART and register it as the OpenSBI console.
+///
+/// # Safety
+///
+/// Call during exclusive cold boot with a UART page mapped for the console lifetime.
+#[no_mangle]
+unsafe extern "C" fn uart8250_init(
+    base: c_ulong,
+    in_freq: u32,
+    baudrate: u32,
+    reg_shift: u32,
+    reg_width: u32,
+    reg_offset: u32,
+    caps: u32,
+) -> c_int {
+    // The domain API computes an exclusive end address for the entire page.
+    if base.checked_add(domain::PAGE_SIZE).is_none() {
+        return SBI_ERR_INVALID_PARAM;
+    }
+    let config = Config {
+        in_freq,
+        baudrate,
+        reg_shift,
+        reg_width,
+        reg_offset,
+        caps,
+    };
+    let mut device = ffi::Device::DISABLED;
+    let len = domain::PAGE_SIZE as usize;
+    // SAFETY: The caller guarantees exclusive access to the console page.
+    let Some(uart) = (unsafe { Uart8250::new(&mut device, base as *mut c_char, config, len) })
+    else {
+        return SBI_ERR_INVALID_PARAM;
+    };
+    let width = uart.width;
+    // SAFETY: Cold boot is exclusive. Registration may immediately call putc.
+    unsafe {
+        ptr::addr_of_mut!(UART8250_DEV).write(Some((device, width)));
+        UART8250_CONSOLE.register();
+        domain::share_mmio_page(base)
+    }
+}
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
