Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 881E3606A32C
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V//bTQMC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Xz8JC7p7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=Ti/IWcFi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ylRyKlyZaUddjUjYaJtwcsWG7noD3x66Zqq+uYWZVPs=; b=V//bTQMC4pQevWUE+NxWeeDxBY
	uhuIl6IfZgp0l+xy91b5KTMMKLtphr+1yxZTOF8q4nGQJC1yXP3UUJSKb3MMEZBsEA33U65EiGraS
	1px0epguCsz8Tr88seLL35nmaSWl6nus3nVHj2kFMkhHRquUjduAC6eOr5wCP/SD2pLKmNeMenNk3
	GLafQLGwaPMxEV98cRaQaBEL0q71ok8H+bO9bnzux7OrByxDLWbhklBWie+njQikZVtK8xO5jj3Th
	uwCrfcAAQmDSIZGTQaE1Z/RF92CQSypFEEFcyBGLzGkYeBIhjS9ZgN13a2zQeCaMX6p8ORyh2qmK9
	8moqP61Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1I-0000000GddL-1spJ;
	Fri, 04 Dec 2026 04:35:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL10-0000000GdY5-2mLa
	for opensbi@bombadil.infradead.org;
	Fri, 04 Dec 2026 04:35:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=n5nAf7bkZRtsx8vz9DJpLc9kLVi15YUUC+xEWyBQ1Hs=; b=Xz8JC7p7PtV3cqclmBsIOB/1Pr
	TCaeeWcuQdwr+QpsgoMrtUXMu/8gfLCIrYD99mM71zE54mpXsF2QBwYd0tl4mlS7O6UM74w9ugGlk
	h54cYs4UkSTwkfUSaXfJcdt51rEoRgeGXQElogLLXTndA2K0Rug3oImsdnAr2CqBLpLQbEKRw7nhE
	wmWc5mSkY7qUbVMUMiJNbvFBB6DIuLk9iQ5eRrhJnke2YGRePNEvmENY2J4Tw1AJlzZhutGhoIKXA
	1IhPD/HIMV9HD43AyddYhxpmCeIDdUgbOVrGfDvWqTj0RJpmWUE7XRUG8tnmJrOH6ih4A6TyPxdVk
	nW1zDCDg==;
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0s-0000000DyKD-2RiC
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:16 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38699cf08dfso610539eec.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358911; x=1796963711; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n5nAf7bkZRtsx8vz9DJpLc9kLVi15YUUC+xEWyBQ1Hs=;
        b=Ti/IWcFiDz3CqQ0BosW7pIZs6gyT0Vby1aWL9L1lzArDyw+482qpfvEIVuRpg0MwtA
         AojG0opc8dhd1RmNwaLDoZ9tpRPCjMV1EDBtAB6SHWsPvDQt/bKhfmVCrEEk+FqGqAy3
         3uCzEW7hZjPKEkXdZx+C9cPsIR9y+gvORTs4CXdkdGDjS7tmTfSbhTP6aDZE2fVnzVVP
         CzS9IfjCzCaRTCPSpgshZ/pLFleQXYItPz/EujKZ23kBLVm1EV5JbiqlJyTIpzOwXoko
         Zol7RqIp6pmIvWTPukleX+rFnZgO9KSseFBC52N2USQC+whPJYisb1JCs9oxs0z0ri/m
         rt9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358911; x=1796963711;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n5nAf7bkZRtsx8vz9DJpLc9kLVi15YUUC+xEWyBQ1Hs=;
        b=kzLH81OgwNWDOha5DfOZVXbYwCJj1cnt+k18qd2Ug812wFhTIjjRLvVhE/T1nt4qT+
         nEtgZbu8mlhhunf8bHYlqdDswwTwlM061rfxqb16q1S1fpcuyqUc0e2nTqfXqcxptj6S
         KBQX3DtrdWIy9NAfJVrAhRw6DnEGzuCAPbmqDb+7Gdfiz2GKMuYgCz1UuQM26vlTu8Hd
         aLX7YxrO5OrFkmDaTTe6S4/fXW2rVpCidm5sNLKEa7AeeIO2m199WKOz3/RHyzZEd+54
         h0IhtCyPRGUeLZFmTJ9Mzqy1XLWWYsd6nAz8V8wyr7orJlj4SbWXoWXLRJAxwshzw+g6
         cLSw==
X-Gm-Message-State: APuU4Z+iINxmoJx8ETYodBUL5VFj7EkEoRUCRjq/Sg0Z0e6t4J0CeNJL
	6NxcOdhg4pkLU0WjWQOffjjUkqgMH9yhrFVjlCFq9zwXKGDbORBsQdfFEH0IQ2aVdCIg5UuVVfQ
	igbQmG55PL948VMDS9f289Ue6XCtQN8iY+/gbosrI+PDO5XnHYE+jo1O0TWOu+7x2FxMqNtS/7l
	oETLhkWNVWyf79EGtI+v3Kb8GNkpgDlQRn742yycocOeC5Q+hhOYQtvf4=
X-Gm-Gg: AZFdTZdfa8IWzNNQeDFcy03ic1AMnt1CLYYuSICEmkGBpTtOVgDRiWX+RCHCc9RMSyf
	utTmdA40lwJlWHRq25JASCPscgcq3rJFZW3P4Fjhv0W5cSxTRrSYQAURtxBouPlHsHCnVSyyloX
	9tRStUXL75EtGt4c3vtHpFpQcSu5Dbx3xnSQprIksD/ue467sPa48OTC0wBzJCTmB4z97q4qXVZ
	GqZ6QYx3TFSSXFLXD2VgnA5gkKPZCB+4r4doivGm+dhtAVU76CTi30hSGNqe4D/XdFxUbwToLjC
	3ctSg9p0/jb4gADfnbnidF7FzkRPbt0MquwxH9qaF8Psl3fV/hAvv1a0Da63F+BtKNgz2gSGQ+p
	qQHpGVoWDHNE7u8/iOgGX3pdoMruFdEaMF4lJGtGWRpWEjrANEy2VFJbaew8t5KSWKFEhrsuWAd
	OlnJSTracnHt8SyFbmj4cUPJxnC9G4PJlrNtvHQGCn0p9GbBJ86gVyXtzoBzcB6II7mg15B9gA8
	+2XK7CpxmmQFzqVjq8zwXu4ix0ArbBdDrJFfjDU38CFP7dICAO7U0IX37wz61N6cnFUJoDE2ln+
	hbtG+Xqov4Ipc8lu2p40It/hjXOziUfxGmdksaoeaigATDC9FpA=
X-Received: by 2002:a05:7300:3aa5:b0:386:a728:6c11 with SMTP id 5a478bee46e88-3875211c357mr1008009eec.17.1796358911357;
        Thu, 03 Dec 2026 20:35:11 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:10 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 4/8] firmware: Catch future GOT indirection at build time
Date: Thu,  3 Dec 2026 20:34:49 -0800
Message-ID: <20261204043505.2947233-5-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043514_835875_125CF8F7 
X-CRM114-Status: UNSURE (   8.68  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Assert that the GOT is (effectively) empty or entirely absent.
Tested with both BFD and LLD.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.ldS           | 4 ++++
 firmware/payloads/test.elf.ldS | 4 ++++
 2 files changed, 8 insertions(+)

diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 12c7a844..4063fe5d 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -100,3 +100,7 @@
 	. = ALIGN(0x1000); /* Need this to create proper sections */
 
 	PROVIDE(_fw_end = .);
+
+	/* ld.bfd always adds _GLOBAL_OFFSET_TABLE_, or this would be zero. */
+	ASSERT((SIZEOF(.got) <= 8),
+		"Firmware should not have a GOT. Use `lla` instead of `la` in assembly.")
diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index 6632c132..20527a45 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -88,4 +88,8 @@ SECTIONS
 	. = ALIGN(0x1000); /* Need this to create proper sections */
 
 	PROVIDE(_payload_end = .);
+
+	/* ld.bfd always adds _GLOBAL_OFFSET_TABLE_, or this would be zero. */
+	ASSERT((SIZEOF(.got) <= 8),
+		"Firmware should not have a GOT. Use `lla` instead of `la` in assembly.")
 }
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
