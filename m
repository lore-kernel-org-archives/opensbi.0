Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA5E3606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XvgKqCYo;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hoq/QeEh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MsDzeDBCDmow5VHrTDdmVHBGVJFLjrI327cyQmw9yPU=; b=XvgKqCYoH0MCXth97opLkbL2QE
	RbINF6FKlSZmvxiFXFT2CsQhi8zdvCf11JPV6HMYkmP54FGwGErjTUxl/4buWZjYO+ybfvXT8/71e
	iVxRfn7neKjbFU3IQvTD3gSK/KXD5/cf9EH341aZlfIs+QPhBKp2mpZYmrSS7pVrryrwG1j2meMa/
	ag+N0cmLLAMQW5wLI0JIErRwqsJPvUKFpTAv2/n2NK/2bJWLStp85P+bTRDkRxBGRbwnU+IiYGzjy
	NzS7/zLEFxh9gQwj5VFSp93Sy8naU6D9gsawLbh27FeFcYwqIKwWiihJVG1JtDHPON8+12pCIkOGC
	92m6k10g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SO-00000001JIS-3N2I;
	Fri, 11 Dec 2026 16:26:52 +0000
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SL-00000001JEK-34Ft
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:51 +0000
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-9495f083657so129222985a.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006409; x=1797611209; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DtRANcCNFFV/eCgKMZIdhkcEzPAMn/mAlmJpggYRjX8=;
        b=hoq/QeEhIzruSRkmfdeH0ewESK5zDzKRkzuv4ZhWyva7CzaHNcurItP2HYtLgrhkOy
         efU68PJF/DCmDJQhArDxCDDxahjoih5AqQWSF6lTeLDqTc4Riw2/9BqVz6QEjN3VGCxQ
         zHGx9eH9s7/eHgCNsFvLI5V0tF+fkLAEMHnM1uZHsbCF6VIeEQ4zbSQ0cuaaXQaBCP22
         WzryQySMyS3W4NCh1P166Zz4RIreTnjFGhs6/zWZE2K9KLNy2J3NWGVeDhwNRkU5tyGT
         MbWZvZoF5pGH4ANbLCYx6TxuqDJqZwal+a4d+6z5pQyNfLWtK2Cf9av7HaHGZ3pHcZlg
         OG0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006409; x=1797611209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DtRANcCNFFV/eCgKMZIdhkcEzPAMn/mAlmJpggYRjX8=;
        b=L6qL3PjE4xF7rXxeqEJUEZZ4aPMVkURiBDJYj8oHT74KqVsZDyHElcESyFISzbuI7q
         Y/4oQHQn9R08vJx4ChfPC8SgT1opOJ64T7cUrfoKzBfYMIJ2i2G9KwAVQsukxhIhIekA
         lqmWSSdEct4qq0o2pB2FqNxbttI3KkYkn2t0piULYlaOQnKTSjJ6ON/gNga0wOdYfUZ+
         X41meGUZnBvhSLSPcIm2NwFjyBos9HP6Q3e5nQbGyPX1cmCiS7HzgvbwvPffra/OqbE2
         9xvosN23oYG/ClqJesz/xepxfyyJXcFZVHk9c8A5tskTPH8IJ5fm/W2SzxNKBORuflrq
         prhg==
X-Gm-Message-State: APuU4Z/Xe6LFcbYGT8v4AiaTxKNEXkKtSd+KSLMWTewPp6iq3FL93s59
	LED9xFC2+IAt40YrkDqdJ9zgAP+/r5Dd7itF0+Qv+0WOG9MxOMb3v6kz2PzeXA==
X-Gm-Gg: AZFdTZdFnwQ1jrUm4sDEEgh4EHd+EDycbQNp0+O/sClbYE4jSZ+/kFLIo5b+ZvbdHH8
	6Qkfp2U25pPTIkMPC6smSm0X8FAAGTkzyg/xz6844vq+zvZXE6Cx+Z6KmYVd1IerheOBCLv+x/K
	gSrJS0quYptUP1F1gLcFdHlqUMy4ZTmn6m7qSRlXjAal0c2SWKa48yqBKff1GuQet+PZkQfjVid
	d/yGlYRC628lmRrw908wdjWJlMDzU15ylhyOZwZTewJpetR1ClhMP9Dncr5fb9LWX6IRWPvHkHQ
	U6YBWbpiIbNo5GzBSh9tDGm3AWxJuN++xwXWBXhVhpBJ1EPKrxWZaUJ8mnN/Yl789w4U2fhFHvd
	d1Va7sGeSzoAaXNW1ttBua/Vb0D5LSAVOgVUdCA0JWA6wRjpCXnD/b6VpioMoDipyqLSwgMafS4
	Y7f9gP4WoRItU5rO07Afx9JFjw4Kz/nfmD5fTv8ac9h4b1Lng45ktFUhIQcTPRxMpoVNE8FWl3K
	Arf09hnP0tzn2t2k31TqHTL2nTYDmXNzgmnKhTnJ27Aoppt8/0gMWGrFyWNCPyfootfcEQ58Kre
	2hPxy6tjP/KdKbDsMaS5CdulDfEN2qXd6jDcQvikTzWhR82CblVjKhY3wah1AT2nE5DbbavUvbh
	LOpSNVtz41JCVZUiuZMO7Djrl51ni23rw5kpfmN7fHLC2CrMjztiozYSEvAP1evwZPotjXJ4XcK
	pX9Q==
X-Received: by 2002:a05:620a:3911:b0:945:f0ca:436a with SMTP id af79cd13be357-94ae6aa8042mr522130485a.2.1797006408534;
        Fri, 11 Dec 2026 08:26:48 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:48 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 6/7] [NOT-FOR-UPSTREAM] platform: virt: add WorldGuard test overlay
Date: Fri, 11 Dec 2026 11:26:24 -0500
Message-Id: <20261211162625.47298-7-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082649_797576_57AEAD70 
X-CRM114-Status: GOOD (  12.86  )
X-Spam-Score: -0.8 (/)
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

Add a QEMU virt overlay defining two OpenSBI domains with WID and
delegation properties, along with WorldGuard checker partitions for
the DRAM, flash and UART test scenarios.

Provide the domain memory regions and test configuration needed by the
WorldGuard SBIUNIT tests. Domain hart phandles must be filled in after
applying the overlay to the QEMU base device tree.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 .../generic/virt/qemu-virt-wg-overlay.dts     | 196 ++++++++++++++++++
 1 file changed, 196 insertions(+)
 create mode 100644 platform/generic/virt/qemu-virt-wg-overlay.dts

diff --git a/platform/generic/virt/qemu-virt-wg-overlay.dts b/platform/generic/virt/qemu-virt-wg-overlay.dts
new file mode 100644
index 00000000..878e4d2c
--- /dev/null
+++ b/platform/generic/virt/qemu-virt-wg-overlay.dts
@@ -0,0 +1,196 @@
+// SPDX-License-Identifier: BSD-2-Clause
+/dts-v1/;
+/plugin/;
+
+/*
+ * Test-only overlay for exercising WorldGuard domain metadata and
+ * WorldGuard checker access-controller rules.
+ *
+ * This overlay adds:
+ * 1. OpenSBI domain WID and delegation properties
+ * 2. Checker partitions and access-controller consumer references
+ *
+ * The base DTB is expected to already provide:
+ * - WorldGuard checker nodes
+ * - /cpus worlds properties
+ * - per-hart worlds properties
+ *
+ * Usage:
+ * Read the CPU phandles from the QEMU base tree (qemu.dtb) and use them
+ * to set the domain hart properties in the merged tree (qemu-merged.dtb):
+ *   cpu0_phandle=$(fdtget -t x qemu.dtb /cpus/cpu@0 phandle)
+ *   cpu1_phandle=$(fdtget -t x qemu.dtb /cpus/cpu@1 phandle)
+ *   fdtput -t x qemu-merged.dtb /chosen/opensbi-domains/domain@0 \
+ *     possible-harts "$cpu0_phandle" "$cpu1_phandle"
+ *   fdtput -t x qemu-merged.dtb /chosen/opensbi-domains/domain@0 \
+ *     boot-hart "$cpu0_phandle"
+ *   fdtput -t x qemu-merged.dtb /chosen/opensbi-domains/domain@1 \
+ *     possible-harts "$cpu1_phandle"
+ *   fdtput -t x qemu-merged.dtb /chosen/opensbi-domains/domain@1 \
+ *     boot-hart "$cpu1_phandle"
+ *
+ * To test reuse of the fixed slot0 boundary, make a copy of the merged DTB
+ * and use it instead of qemu-merged.dtb when starting QEMU:
+ *   cp qemu-merged.dtb qemu-slot0-test.dtb
+ *   fdtput -t x qemu-slot0-test.dtb /soc/wgchecker@6001000/partition@0 \
+ *     sifive,wg-region 0 0 0 3000
+ *   fdtput qemu-slot0-test.dtb /chosen opensbi,worldguard-slot0-test
+ * This synthetic flash rule checks slot encoding, not actual flash access.
+ */
+/ {
+	fragment@0 {
+		target-path = "/chosen";
+		__overlay__ {
+			opensbi,worldguard-sbiunit;
+			opensbi-domains {
+				compatible = "opensbi,domain,config";
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				root {
+					wid = <3>;
+					widdeleg = <0 0>;
+				};
+
+				memregion0: memregion@0 {
+					compatible = "opensbi,domain,memregion";
+					base = <0x00000000 0x80000000>;
+					order = <0x1f>;
+				};
+
+				guest0: domain@0 {
+					compatible = "opensbi,domain,instance";
+					regions = <&memregion0 0x3f>;
+					next-addr = <0x00000000 0x80200000>;
+					next-arg1 = <0x00000000 0x82200000>;
+					next-mode = <0x1>;
+
+					wid = <0>;
+					widdeleg = <0 0xb>;
+				};
+
+				guest1: domain@1 {
+					compatible = "opensbi,domain,instance";
+					regions = <&memregion0 0x3f>;
+					next-addr = <0x00000000 0x80200000>;
+					next-mode = <0x1>;
+
+					wid = <1>;
+					widdeleg = <0 0xa>;
+				};
+			};
+		};
+	};
+
+	fragment@1 {
+		target-path = "/cpus/cpu@0";
+		__overlay__ {
+			opensbi-domain = <&guest0>;
+		};
+	};
+
+	fragment@2 {
+		target-path = "/cpus/cpu@1";
+		__overlay__ {
+			opensbi-domain = <&guest0>;
+		};
+	};
+
+	fragment@3 {
+		target-path = "/memory@80000000";
+		__overlay__ {
+			access-controllers =
+				<&dram_wgc 0>,
+				<&dram_wgc 1>,
+				<&dram_wgc 2>;
+		};
+	};
+
+	fragment@4 {
+		target-path = "/flash@20000000";
+		__overlay__ {
+			access-controllers = <&flash_wgc 0>, <&flash_wgc 1>;
+		};
+	};
+
+	fragment@5 {
+		target-path = "/soc/serial@10000000";
+		__overlay__ {
+			access-controllers = <&uart_wgc 0>;
+		};
+	};
+
+	fragment@6 {
+		target-path = "/soc";
+		__overlay__ {
+			dram_wgc: wgchecker@6000000 {
+				compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+				#access-controller-cells = <1>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				partition@0 {
+					reg = <0>;
+					sifive,wg-region =
+						<0x00000000 0x80000000 0x00000000 0x40000000>;
+					sifive,slot-permissions = <0x00000000 0x000000cf>;
+					sifive,slot-config = <0x0f>;
+				};
+
+				partition@1 {
+					reg = <1>;
+					sifive,wg-region =
+						<0x00000000 0xc0000000 0x00000000 0x01000000>;
+					sifive,slot-permissions = <0x00000000 0x000000cc>;
+					sifive,slot-config = <0x0f>;
+				};
+
+				partition@2 {
+					reg = <2>;
+					sifive,wg-region =
+						<0x00000000 0xc1000000 0x00000000 0x3f000000>;
+					sifive,slot-permissions = <0x00000000 0x000000cf>;
+					sifive,slot-config = <0x0f>;
+				};
+			};
+
+			flash_wgc: wgchecker@6001000 {
+				compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+				#access-controller-cells = <1>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				partition@0 {
+					reg = <0>;
+					sifive,wg-region =
+						<0x00000000 0x20000000 0x00000000 0x00008000>;
+					sifive,slot-permissions = <0x00000000 0x000000c0>;
+					sifive,slot-config = <0x0f>;
+				};
+
+				partition@1 {
+					reg = <1>;
+					sifive,wg-region =
+						<0x00000000 0x20010000 0x00000000 0x00004000>;
+					sifive,slot-permissions = <0x00000000 0x000000c3>;
+					sifive,slot-config = <0x0f>;
+				};
+			};
+
+			uart_wgc: wgchecker@6002000 {
+				compatible = "qemu,wgchecker2", "sifive,wgchecker2";
+				#access-controller-cells = <1>;
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				partition@0 {
+					reg = <0>;
+					sifive,wg-region =
+						<0x00000000 0x10000000 0x00000000 0x00001000>;
+					sifive,slot-permissions = <0x00000000 0x000000c0>;
+					sifive,slot-config = <0x0f>;
+				};
+			};
+		};
+	};
+};
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
