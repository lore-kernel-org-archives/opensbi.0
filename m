Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7B77606A333
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uXBmuLen;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=D2kCmUbb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TGgU2RDW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EQvnzk6v+W9uz1KS7oaS07U2VPcKhEJy1ORyZjhs+Q0=; b=uXBmuLenWAqsswn0J6Qy4qBQuH
	Ye408efVvzfnqcaMH9kg1d96ad0bQEDgo00WKMebKPliL5LaIS0Q2+RWfeUC2okClSOltYHG+NxGE
	VQcr76nFeOhQ8EVP/STEdNes9rK3ixuEinqxCTDrcZzF2+H0Von/C/bdk8Gg8gHbnd983YiXc8xVh
	1rSCzvVHnkXl1BRSQgoteXeK7cwvptMqJyEulsbBGHl9eIw8SCM6kaYTCrN9n9AtCyCGZ7Ec1xsBZ
	uldQUjb74mRQHAkhIHJt3dEPnevYlvxEORXVvYxQRZ63EJPgxTqobj1Fe9/68ebTlC7uMnNbfySyw
	9+JT/2jA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAr-0000000DcIE-1LRG;
	Wed, 23 Dec 2026 14:18:37 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAp-0000000DcHI-1tn5
	for opensbi@bombadil.infradead.org;
	Wed, 23 Dec 2026 14:18:35 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=X2htgugXteiGtQlCC8VOiqPSyF78lTAeVNWJWpP/+Is=; b=D2kCmUbby9oWFNnN9O3pAlF6BN
	4/FaZipgIThBfNckNUgP558pglvunGyvoKSSF1tLVvPIFXLwPukv9BkQy9fbGDTVrNkyLn2/cIb6o
	vsRvV88IsIkllXj8tGtad9GYN3dimJy2DaCOiBJmw68uSp81o1SPgAGxivRHj+lgPTCngjSZaIRN1
	v5Hou7eljIWaKrLXOyEaExuP0vZlCZDBOROKvfbLVxKvWi9hfX0AEwb+q0lfSms0oYQgTFaHV5blG
	0JYGoOe0aC960d8AYIEJxFhQHATCy7CckeQ1kMIXPHxS2iNUHbAYPS3S89XBWYsn0F6yZhJkm5heq
	jyKtkX/w==;
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAl-0000000CKet-2MCt
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:33 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-38a3a7cb097so3662032eec.0
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035508; x=1798640308; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2htgugXteiGtQlCC8VOiqPSyF78lTAeVNWJWpP/+Is=;
        b=TGgU2RDWUNu7rBJk3eoqAs2VOKQ/VAlt95cs0Cf23UOccqKqy8e24AKlQmz9HaIPAH
         Wotjcx2dWbqRb7rPoiYgbAqbbsjBMDUXqYFlwUIfXhbCPC+cQkcN0Q66OdMbJqi2kAA9
         dFWrD3C1ixL+gKPWjgRKZz6PdRs6MnepUn2kAvmD1BDhRFTzedjjn0tCMXyRCNR8waR+
         NUBm7QAaCeZmf0g1YItsSn4joMe17yJR9GaT8ScjjyqYzyVrtjVQTKOiMvKwqLFgVi7e
         fc+nUFowa9CPIju2YtWm58BvyFGJ6Wb26Eao8qMC94h7/TRaRWjWM8yM/RWQkTp/RCwK
         6Mvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035508; x=1798640308;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2htgugXteiGtQlCC8VOiqPSyF78lTAeVNWJWpP/+Is=;
        b=s1SNorfIpvseOO80LWrlReWu3NAYpTfCXreg4XtySC2fJKydUj8rEhrNI/pORyT2RQ
         howk4dM19gSc3yr0//nbpQA5IT/owsNFm4d/R63sdKo9mbY/9XQ/BJE1LLB7EU2RjY3W
         X8XpPED1Lztl3Mw/MUfsBDUvlz/iLHnXYKF6ukgz8ECdLXPLENMmMJugkIx5ETW/i/IO
         sj/4qUsKzkoByIM6qfzkXoFoom/VZeccf4SgXTMwpdeXJVBXiBttkXUfBCwJdUXTs3wC
         jieRVHsG1rEGeoCCCfvFkPluAfhH14dRxy9zxbbp53IEk0oHVgSMvnpKCPb8nd00pCp6
         +yVg==
X-Gm-Message-State: AB4q+uF19FrIMo48xaGjtpKUmNG3DoeT+qQmI5jC9NrOzCPG3d7x6DIW
	WkkR4p9pY9hA4iSzmNGR1ScMZ4/Gct2k08fabuvA/aFXuDtry/HR5t2JmWQxi5MM5GwzK9NGrQI
	7nSAiHiVG5yQKVkSNid7QWxh6sZdfTwqN21O/wessseui/RiNhJaeJlyt94U5WiUEjdiEbYccBv
	f1jUZRXqi9pnOAZ2E8dNw4Il3dOZIssXFAnm0SVytp3TgiI3a2PUi6B0s=
X-Gm-Gg: AZFdTZekEXtoHbqo/cTFKeS66I/bJTcReWiee+xCdmt5O7qSJ4tXttBzCgg37eyvK7F
	y2/NX1/y2RDvAnwmFk3wgkvvraOvT/FObBQBvitVa5u/7jSXC1r4IrsxPLG2CUP6wRdc83DfKQD
	qMrhd1WfAR1wV4ShC4ze7rZyBLB2Z7n3/qMD8euxC72ubbQYrSUy80ePQB+IDA9XduFdFuT9K8L
	8vt8FMqehyfk95TsNce0KTBwvXje09vBv+zTF4o9O+W5cp2AlGzbMLq9THw1SdwhzzTt+BlwRj8
	IWsBsjpdPgZTBxykqcEj0UGQcOVkzCkcIrn3FW+8WmBtm6SE8bRyb2H1NHBjQXFXqkvexBaya/7
	g3dH8OUA8FIckbQWfiep6zcfkz4eQnxHRPYeNwPy+MN9EbSIsMRD4fW1eUW6bV3cNn//C9sX9fJ
	xnMTGn00e8tFJ2eVP2uvvntw6KQt/3v6kzdIpgFrxDS73r1HcuLSa7gkqCqRzpGNITnM+0z0L+G
	wqumA8af4SEJ9kUUzDW24CLr/5VWfvfHLiZQ8Y/iw9YIqx1+OYzvl84zaMzZDzX8kK02sA3G/Wk
	MzTLDSJpzLwZdB6Sy+ZpdxfrmW3N00mkGAgM5xvluoqd3a3q9zUm6AWssIgtdizlKKlnGCxu
X-Received: by 2002:a05:7300:f60b:b0:387:4916:5f2c with SMTP id 5a478bee46e88-38b27958d57mr7345314eec.31.1798035507963;
        Wed, 23 Dec 2026 06:18:27 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:27 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/5] Makefile: Explicitly disable the small data sections
Date: Wed, 23 Dec 2026 06:17:56 -0800
Message-ID: <20261223141823.2507421-5-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223141823.2507421-1-samuel.holland@sifive.com>
References: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_141832_010714_5F15BB17 
X-CRM114-Status: GOOD (  12.01  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This is already the default for current GCC and clang when building a
PIE, but older versions of clang had a default value of 8[1]. Set this
option explicitly so we can remove the small data/BSS sections from the
linker scripts while keeping compatibility with older toolchains. Since
`gp` is never initialized, linker relaxation using these sections would
have been broken anyway. At the same time, clean up some .data input
sections that are never generated by any known compiler.

Link: https://reviews.llvm.org/D152279 [1]
Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 Makefile                       | 2 ++
 firmware/fw_base.ldS           | 8 --------
 firmware/payloads/test.elf.ldS | 4 ----
 3 files changed, 2 insertions(+), 12 deletions(-)

diff --git a/Makefile b/Makefile
index 476a2559..b5c48e41 100644
--- a/Makefile
+++ b/Makefile
@@ -407,6 +407,7 @@ CFLAGS		+=	-mstrict-align
 endif
 CFLAGS		+=	-mabi=$(PLATFORM_RISCV_ABI) -march=$(PLATFORM_RISCV_ISA)
 CFLAGS		+=	-mcmodel=$(PLATFORM_RISCV_CODE_MODEL)
+CFLAGS		+=	-msmall-data-limit=0
 CFLAGS		+=	$(RELAX_FLAG)
 CFLAGS		+=	$(GENFLAGS)
 CFLAGS		+=	$(platform-cflags-y)
@@ -430,6 +431,7 @@ ASFLAGS		+=	-mstrict-align
 endif
 ASFLAGS		+=	-mabi=$(PLATFORM_RISCV_ABI) -march=$(PLATFORM_RISCV_ISA)
 ASFLAGS		+=	-mcmodel=$(PLATFORM_RISCV_CODE_MODEL)
+ASFLAGS		+=	-msmall-data-limit=0
 ASFLAGS		+=	$(RELAX_FLAG)
 ifneq ($(CC_IS_CLANG),y)
 ifneq ($(RELAX_FLAG),)
diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 0e26b036..3af48b6e 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -52,15 +52,9 @@
 	.data :
 	{
 		PROVIDE(_data_start = .);
-
-		*(.sdata)
-		*(.sdata.*)
 		*(.data)
 		*(.data.*)
-		*(.readmostly.data)
-		*(*.data)
 		. = ALIGN(8);
-
 		PROVIDE(_data_end = .);
 	}
 
@@ -78,8 +72,6 @@
 	.bss :
 	{
 		PROVIDE(_bss_start = .);
-		*(.sbss)
-		*(.sbss.*)
 		*(.bss)
 		*(.bss.*)
 		. = ALIGN(8);
diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index f751edea..152001d6 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -54,13 +54,9 @@ SECTIONS
 	.data :
 	{
 		PROVIDE(_data_start = .);
-
 		*(.data)
 		*(.data.*)
-		*(.readmostly.data)
-		*(*.data)
 		. = ALIGN(8);
-
 		PROVIDE(_data_end = .);
 	}
 
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
