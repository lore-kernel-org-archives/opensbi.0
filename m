Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057D1606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=szaa94wY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EmwSI5+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=I3vD4PR2VY2BJXlXLBot3qayAzAswFFdqnG5SEiyDM0=; b=szaa94wYIsLQpe15JkO20V971e
	1VBdTAj+UJ3hY/PQ2xTb+540y/kZxlDh61mCFf8eWZkhRIXWfYtf7cIyuAxLTe3WERf3MS65Cw5yW
	C3SXiu76XY0soWQRHHlfVsSauwHySPeKhNTMt5sLC7qEdbdStdir/poMs9GEFsjBnC1UMPNF13XS5
	IOo+42LvcetDsLBx8hOmEcYwl/ZOv/fHMcJp2KAbDjPamHRDdkDvwc1Phz6q4KNMDhs+NDSaoKtkO
	XBwlSa8J4wUTUmd8Vc9zW+2ZkLA/mvcoqndVT7VZg28liM8Sux53lW++ZAJ4TUP3mNlm6Vg02xDYo
	S6UC40Ug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SB-00000001J6i-0nfE;
	Fri, 11 Dec 2026 16:26:39 +0000
Received: from mail-qk1-x729.google.com ([2607:f8b0:4864:20::729])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3S8-00000001J5E-4113
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:38 +0000
Received: by mail-qk1-x729.google.com with SMTP id af79cd13be357-94959217274so124515685a.0
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006395; x=1797611195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rdDmvrkpRIDle/5gcDfre4NO8IHujyLNqGVnPzIXNBE=;
        b=EmwSI5+/jAejtUf00smKf9qFbrM0kZLXhc8Q1qNo3z2sOmE1JigpTBAaryFWxR5RNd
         oVYkQceprZ0izPIHWcNsWVDi83LqQwupd3TSmXsrs2VAtCrtSXNSkxI7CFr5xI6uztRK
         cDl3xxDlE9H/jU22X43S+m0bLeEtWxlrBIqw+LlTwh+3JTSEeXCd0j0CJIdOpOdgaoKx
         IWrUyxQNwFQt+mNQqLAyPnzfXxvgXAI7Mtlq25gMMjRypelZgcJSJhkUEwUa0LLYQvjK
         uvOi0BaPOL4T6/RG04AIRpTGn9NDCm7Z2Idr6das9He4esWc/oMeMVll0J40PKyhmKqJ
         QdGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006395; x=1797611195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rdDmvrkpRIDle/5gcDfre4NO8IHujyLNqGVnPzIXNBE=;
        b=079HlA7YxqRA3NfsGQLmasbfLvgAowpW7YmR7kLS9ArJVPo+iObJeWGvWcIvjExWb6
         TsSsQHW87JRwabwZRTAaV9RvaDjxCPyGQiE+qZBKvzz+vAAjCadAwsG0AEbroNECGdrc
         lOtYS73mnduVAGEZSELr7NmLqlY7D8NoqkJ2K6AHd2bMnw9G5K42ske1FbFlOWh7QCCu
         w2/p8xE1Al0Mrnw9Wf88wfR3Ico4FDkxWTWAJrOMgQfXd8WhVN/0HhVRUDuQuoFStvSl
         HeLHuLNbSN5MIU/Ydok4ozTYe1gOb/LaQt/1nCNxnk+K5ROb89/FOtSWtLD3SZgna4aT
         fd5A==
X-Gm-Message-State: APuU4Z8qUZtAwc8o6gAdtCFG03I7CaaomDftPVglfbI/P7uR6IkdaDrC
	69BU1+rCVGkCHUzke4iK3wPYrjIkp6xFX1by/llRoUm+Acu9VVo5CtLJopu3/Q==
X-Gm-Gg: AZFdTZcoRK+eGqVTQc3CS5EtFnjoi0iKt+d+11u6seulXnV0mHVMGcvHgIUrN0PYbMG
	ziRVdrfpJTvs/Wj1ks5fdAc028sq0khJYGd9sn2Ui9K87gMCqjs81LrjIcqEwVZ4UuBC+30vaHZ
	6gNOXwtGGLWOM8pVdpFmubNcT8vz5nzj2voagksM5cvkQT5R613HQQT6Evkt67f9whu9CTQCCTJ
	RwtCh4pxD98+9gpk0t9sbqq896wMd7UjkP08FCP63WnWGwK3EN2iq/Dnm5EFcn+M5KE2Gc2q503
	Xv7gCwy+P61RR0KK45VGkCaFK6dH+A5P/OIxZpva0sTfSmclofLGax4bU3KX0y5fq0fbmfvH66Y
	4EITJQ7mHj/FYdu5s1WjonT/qBmiXz//yMLun7Ni49FyzqNOILeDRt5wqyIWquYc915/Pet1p1x
	yK2+N9rxWq4NH9OFY/z9bd/UXB0OAtZGKrYf+yIKN4s2hE/uocJ+7je8shPXFk1g9K3qiLOGqG8
	jfIv9vMBIwfHhq1AXBebg8qpVE0F3v9s0toN0y6Zaf2beMYp/+VGxxRxvPA24oPUMeidcHCkIva
	uLJfGUBmrPTaLkRCRwMNsTb70/x3rqU810VkpF7HUmwXL9g1BVwXRC/8sx97/Lu6LoaA5pY9NYl
	okea7UP6UdCpB5d2CghwUaCwGXId3Oa2tDs++t0VzhBDF9sDTugFh6AeE
X-Received: by 2002:a05:620a:44c8:b0:944:d7b:e7a with SMTP id af79cd13be357-94ae6f046f7mr486179985a.52.1797006395058;
        Fri, 11 Dec 2026 08:26:35 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:34 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 0/7] Add WorldGuard support with SiFive WG checker
Date: Fri, 11 Dec 2026 11:26:18 -0500
Message-Id: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082637_009776_9F40F0E7 
X-CRM114-Status: GOOD (  11.99  )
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Raymond Mao <raymond.mao@riscstar.com>

This series adds WorldGuard support according to the wgchecker2 DT
binding proposal from SiFive [1] with QEMU virt integration.

At boot, the generic platform code invokes a QEMU virt WorldGuard
setup path which:
- parses wgchecker2 checker instances and their provider partition@N
  entries, rejecting overlapping partitions before programming any
  checker;
- selects NAPOT or TOR for each range, sharing TOR boundaries where
  possible to reduce slot usage;
- programs checker MMIO, verifies the slot registers, applies the
  requested locks and prints the resulting slot layout and usage.

Checker programming is provider-driven. The checker rules are set up
once at cold boot. During domain transitions, the existing Worlds hart
protection backend switches the hart's WID state without reprogramming
the checkers.

Changes since v3:
- Rebase on the RISC-V Worlds support now in OpenSBI. Use wid and
  widdeleg directly under the domain nodes instead of hw-isolation;
  drop the duplicate CSR definitions and per-domain WID handling.
- Rework slot allocation for the single-slot peripheral, disjoint
  peripheral ranges and partitioned DRAM cases. On QEMU, a TOR rule
  can start at the decoded end of the preceding NAPOT rule, so the
  three DRAM partitions in the test configuration use three slots.
- Separate the domain node name fix from the scalar FDT helpers. Add
  QEMU virt documentation and hart protection SBIUNIT tests.

Patch 6 is included for test reproduction only and is not intended for
merging.

Tested with:
- QEMU riscv-wg-v4-260821 [2] with 'worlds=on', CONFIG_SBIUNIT=y
  and the merged WorldGuard test DTB. The boot, denied-store and
  domain-switch tests passed with both unlocked and locked slots.
  The multi-slot checker's fixed-end TOR case is covered by a slot
  planning test, not by an end-to-end MMIO test on this QEMU model.

[1] dt-bindings: riscv: Add RISC-V Worlds and SiFive WorldGuard DT
    bindings
    https://lore.kernel.org/linux-devicetree/20260812122131.1534906-1-peter.lin@sifive.com/
[2] https://github.com/cwshu/qemu/tree/riscv-wg-v4-260821

Raymond Mao (7):
  lib: utils: fdt: match domain node names exactly
  lib: utils: fdt: add scalar property parsing helpers
  platform: generic: add WorldGuard checker support
  test: add generic hart protection SBIUNIT plumbing
  docs: platform: document QEMU virt WorldGuard testing
  [NOT-FOR-UPSTREAM] platform: virt: add WorldGuard test overlay
  platform: virt: add WorldGuard SBIUNIT tests

 docs/platform/qemu_virt.md                    |  31 +
 include/sbi/sbi_hart_protection_test.h        |  35 +
 include/sbi/sbi_unit_test.h                   |   7 +
 include/sbi_utils/fdt/fdt_domain.h            |   3 -
 include/sbi_utils/fdt/fdt_helper.h            |   6 +
 lib/sbi/objects.mk                            |   3 +
 lib/sbi/sbi_hart_protection_test.c            | 119 +++
 lib/sbi/sbi_hart_protection_testlib.c         | 115 +++
 lib/sbi/tests/sbi_unit_test.c                 |  15 +-
 lib/utils/fdt/fdt_domain.c                    |   3 +-
 lib/utils/fdt/fdt_helper.c                    |  38 +
 .../generic/include/qemu_virt_worldguard.h    |  19 +
 platform/generic/include/wgchecker.h          | 106 +++
 platform/generic/include/worldguard.h         |  16 +
 platform/generic/objects.mk                   |   4 +
 platform/generic/platform.c                   |  15 +-
 .../generic/virt/qemu-virt-wg-overlay.dts     | 196 ++++
 .../generic/virt/qemu_virt_wgchecker_test.c   | 533 +++++++++++
 platform/generic/virt/qemu_virt_worldguard.c  |  46 +
 platform/generic/wgchecker.c                  | 855 ++++++++++++++++++
 platform/generic/worldguard.c                 |  24 +
 21 files changed, 2179 insertions(+), 10 deletions(-)
 create mode 100644 include/sbi/sbi_hart_protection_test.h
 create mode 100644 lib/sbi/sbi_hart_protection_test.c
 create mode 100644 lib/sbi/sbi_hart_protection_testlib.c
 create mode 100644 platform/generic/include/qemu_virt_worldguard.h
 create mode 100644 platform/generic/include/wgchecker.h
 create mode 100644 platform/generic/include/worldguard.h
 create mode 100644 platform/generic/virt/qemu-virt-wg-overlay.dts
 create mode 100644 platform/generic/virt/qemu_virt_wgchecker_test.c
 create mode 100644 platform/generic/virt/qemu_virt_worldguard.c
 create mode 100644 platform/generic/wgchecker.c
 create mode 100644 platform/generic/worldguard.c

-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
