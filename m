Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F23C606A31A
	for <opensbi@archiver.kernel.org>; Sat, 12 Dec 2026 11:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I4UbluZc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8reELhiq+b+5GqzJky2+lHns3YqRs25oxjShxLB0mZI=; b=I4UbluZcHrPOBsPbVlN95vs+D4
	pEPYcDhBJz2zm8Ct+MJqT6xkSkRelhCj0FL4RfyL7G7kHM1CG/b4SGQmZdf6OyhP9/fLJXsYMAFVR
	dmy4xzMjB8vUf5BOpUclGQa9b0TTl/uANEl48qZsBGJlvxV03d1ybGtOyNBTygDPWU1/gS8z+iwHM
	lIA83FJZYUcc///A2YQcgjhhcQ1vQY/LSrUPoBm354RdaFbT/V6FgXHJsLB3DEk/vKPSVScyZcssf
	wo7/+XJ9K3u7tb3LrMnrELQ8/wbUOuuvFMEineZzvprBBTXoTGEerNZdFBhJPJOAtcC+wvd31VaBh
	qPehMTog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcg-00000002zAl-2N3E;
	Sat, 12 Dec 2026 11:50:42 +0000
Received: from smtpbgsg2.qq.com ([54.254.200.128])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcLcc-00000002z5v-2EsS
	for opensbi@lists.infradead.org;
	Sat, 12 Dec 2026 11:50:40 +0000
X-QQ-mid: zesmtpgz3t1797076196t3f1006a1
X-QQ-Originating-IP: 7lVPXoDOIpGgRqyyI6wSLHcboyOh7v1ZLYoW0Geuly0=
Received: from LAPTOP-H63V2Q11 ( [36.110.52.2])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Sat, 12 Dec 2026 19:49:55 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 13093682345178231518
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
Subject: [RFC PATCH 3/6] Makefile: Allow platform libraries to include Rust drivers
Date: Sat, 12 Dec 2026 19:49:39 +0800
Message-ID: <91DD666D61D0B892+20261212114943.586-4-luojia@rustsbi.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <20261212114943.586-1-luojia@rustsbi.com>
References: <20261212114943.586-1-luojia@rustsbi.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpgz:rustsbi.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MPEeF6PUOsC8L6rwUPbhgcduUx3cI0PJMys8jB51CUVrmd2rxXxnJ5cQ
	GDyNPn2RWvRIXXXn1eG8JwtLsDxXho9EVqc9r6kPxBjMmVxzG2MTj8sF1IOi+nDGMxW/yAp
	6DSh1sScFOKW5DtcXp0MBHeshqovJfBxxUyPEfaLoqxJ7EY38fbCx9F1azewjsTUsSBk/DN
	q+tCQDKCziLpVFMyqbyJNq94cjFauTpWocimOMRwp6BgZ87eSiPftxD6vMO833vY9J7oSyD
	7G+Vw9euIXJ0kHH8VMbzOer6SbwYffmUn3QYAu1XFxXFQGmef9huwiWxUZNTj8OioWkYGog
	cMCKmnOddmECfeF4PaV7Afeo2S+r0iLldLBxkwe3tSp9BLOCLCoHoYaGf51syl/Btzjdz/l
	ESmYgm3Y8uwbdDbLh3ZswdjlY+GGYMbR4KE+GKcYunerHT4Qp3fvXJ2blmXiD3J5+Y43I4m
	DWKw2ttc4ePj8GfUlBbFvKVmqmdurmA1FSYSlMAAFW4aAE3eeunnS45mu+gcxGlnxlbvSCs
	RPeNV5I8XJYTElnpI65UWj9hVziKR4Was/47b9o192Vl5w5/BZpwBXohzcovAu6cJuqle1z
	GQYxWCN+m6OpvYMQDUTRYB/BXCF8pUCLEMFZW0utqXi6TsQuOiuNhreUe/EbntR7rSq/Ty4
	/CMnYeyqfsoeJDy4QcAb1PSBSD+G60AKgEtz0kVMsR6tO1swLlwt0rd346SoDlp3Hv5yEnH
	8CIVmLVH/61EYGWJsbahdJn2ZY7BmAXhrY3/m54pBhSGEQT6wuumfXEMXjSzzIjsrqfbGBM
	YwyoOerAoN2OXrhpRfTISGgX+7H/TPSLI9aiIwyTTJuTe7SeBg5DI/Xrm+bgbhHe2EZTasX
	xOfqO6nlcftOSF83pEPtbwGsvv6dH6YkNTZcMHvCXV946f77578n4pB4nvyyvl+n0cB8BBZ
	XQBpTAtI4pX1dZpx9srMlvLXYPJpY7tL9DuCT5+Vl8Pxoty8G+etKAXPqfCheCwbVcY76Ys
	gDxUc5NBOrJ0dYvS+RDrNR2QLTKJOKzrIrhg050xUu9oz9OKWKg8Mgy4BSL7Pge5PUSSiam
	7OnQg9l49y/
X-QQ-XMRINFO: MSVp+SPm3vtSI1QTLgDHQqIV1w2oNKDqfg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_035038_934657_A7B21D59 
X-CRM114-Status: UNSURE (   7.69  )
X-CRM114-Notice: Please train this message.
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

Build the opensbi crate as both a firmware object and an rlib.
Pass the rlib to rustc so drivers can use the shared OpenSBI APIs.
Disable embedded bitcode to keep older LLVM plugins in GNU binutils
from treating native objects as incompatible LTO input.

Use a .rs.o suffix to distinguish Rust drivers from C drivers with
the same base name. This lets objects.mk select the implementation.

Signed-off-by: Zhouqi Jiang <luojia@rustsbi.com>
---
 Makefile | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/Makefile b/Makefile
index 315a1ff6..2660fa37 100644
--- a/Makefile
+++ b/Makefile
@@ -415,9 +415,11 @@ ifeq ($(CONFIG_RUST),y)
     $(error Rust support requires the ilp32 or lp64 ABI)
   endif
 RUSTC		?=	rustc
+OPENSBI_RLIB	=	$(build_dir)/rust/libopensbi.rlib
 RUSTFLAGS	=	--target riscv$(PLATFORM_RISCV_XLEN)imac-unknown-none-elf
 RUSTFLAGS	+=	--edition=2021 --crate-type=lib -C panic=abort -C opt-level=s
 RUSTFLAGS	+=	-C code-model=medium -C relocation-model=pic
+RUSTFLAGS	+=	-C embed-bitcode=no
 endif
 
 CPPFLAGS	+=	$(GENFLAGS)
@@ -554,7 +556,7 @@ compile_cc = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(CC) $(CFLAGS) $(call dynamic_flags,$(1),$(2)) -c $(2) -o $(1)
 compile_rust = $(CMD_PREFIX)mkdir -p $(dir $(1)); \
 	     $(pretty_echo) " RUSTC     $(subst $(build_dir)/,,$(1))"; \
-	     MAKEFLAGS= $(RUSTC) $(RUSTFLAGS) --crate-name $(3) --out-dir $(dir $(1)) \
+	     MAKEFLAGS= $(RUSTC) $(RUSTFLAGS) --crate-name $(3) --out-dir $(dir $(1)) $(4) \
 	       --emit=obj=$(1),dep-info=$(1:.o=.dep) $(2)
 compile_as_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " AS-DEP    $(subst $(build_dir)/,,$(1))"; \
@@ -625,8 +627,9 @@ $(build_dir)/%.o: $(src_dir)/%.c
 	$(call compile_cc,$@,$<)
 
 ifeq ($(CONFIG_RUST),y)
-$(build_dir)/rust/%.o: $(src_dir)/rust/%/lib.rs $(KCONFIG_AUTOHEADER)
-	$(call compile_rust,$@,$<,$*)
+# The firmware links the object, while rustc needs the rlib for drivers.
+$(build_dir)/rust/%.o $(build_dir)/rust/lib%.rlib: $(src_dir)/rust/%/lib.rs $(KCONFIG_AUTOHEADER)
+	$(call compile_rust,$(build_dir)/rust/$*.o,$<,$*,--emit=link=$(build_dir)/rust/lib$*.rlib)
 endif
 
 $(build_dir)/%.o: $(build_dir)/%.c
@@ -675,6 +678,11 @@ $(platform_build_dir)/%.dtb: $(platform_src_dir)/%.dts
 	$(call compile_dts,$@,$<)
 
 # Rules for lib/utils and firmware sources
+ifeq ($(CONFIG_RUST),y)
+$(platform_build_dir)/%.rs.o: $(src_dir)/%.rs $(OPENSBI_RLIB) $(KCONFIG_AUTOHEADER)
+	$(call compile_rust,$@,$<,$(notdir $*),--extern opensbi=$(OPENSBI_RLIB))
+endif
+
 $(platform_build_dir)/%.bin: $(platform_build_dir)/%.elf
 	$(call compile_objcopy,$@,$<)
 
@@ -788,6 +796,8 @@ clean:
 	$(CMD_PREFIX)mkdir -p $(build_dir)
 	$(if $(V), @echo " RM        $(build_dir)/*.o")
 	$(CMD_PREFIX)find $(build_dir) -type f -name "*.o" -exec rm -rf {} +
+	$(if $(V), @echo " RM        $(build_dir)/rust/*.rlib")
+	$(CMD_PREFIX)rm -f $(build_dir)/rust/*.rlib
 	$(if $(V), @echo " RM        $(build_dir)/*.carray.c")
 	$(CMD_PREFIX)find $(build_dir) -type f -name "*.carray.c" -exec rm -rf {} +
 	$(if $(V), @echo " RM        $(build_dir)/*.a")
-- 
2.53.0.windows.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
