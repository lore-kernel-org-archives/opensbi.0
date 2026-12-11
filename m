Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE531606A31A
	for <opensbi@archiver.kernel.org>; Fri, 11 Dec 2026 16:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QlD2jN5k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1oMzarz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xafrsHXI+iHvy8bs7bi69dtyeOWw8Ww9DSEAYg6foBg=; b=QlD2jN5kulVim2EaxtsDpQjEZI
	9GeCHnvVi8CaV2yc6Mqhe5TSO6NuBJJwI8DZI7NHbUhBLoYYjiJwcpT2l0TD40HzI0BSY0Zj0Q9nR
	iEBsvrfD0SkVXT3pdVGet1kMolaHp4gd1aZLOPhWB8iWyqQBB4gvV4BzayjJ2AfJFD5ndAkRmEB/o
	eRxD6HD28by3v8XRkrAz9E1MRPF6ZnTh5WsGo7Vv4wldhC+s4MmCgchpTCcAfArdEH8xXl0MbpMG3
	iUwW/vjfyz4Bh1Y2Y8yV0ilYMpLMJlXj5FwWnK/QrqPAkRjM+o/j3pfzqMTma+zCI/utPAy8uSB1y
	BgM0APYA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SD-00000001J7e-1A1h;
	Fri, 11 Dec 2026 16:26:41 +0000
Received: from mail-qk1-x72c.google.com ([2607:f8b0:4864:20::72c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc3SB-00000001J6J-00U7
	for opensbi@lists.infradead.org;
	Fri, 11 Dec 2026 16:26:40 +0000
Received: by mail-qk1-x72c.google.com with SMTP id af79cd13be357-93f20b304c0so82045185a.3
        for <opensbi@lists.infradead.org>; Fri, 11 Dec 2026 08:26:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006398; x=1797611198; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=clg6UqLa26/9pOp/Q5RCSz6vsHHGQ0BgVS2fGTsI6zc=;
        b=G1oMzarzh27l/iP1rD09ym0OBnAuE8RVEDoCF+cRkcLv1/ARIdnAFDHF1gJ24utzvs
         l7Xo9ju40d8C3bd182hmT+z+M+R+3ONgXiImtOvHwNCrlnGQGQVwwt5d7XpI3XnjHgLu
         G5/Yn1A8NotYA/nvpvkttejX896LDt7jMNoAJWBK92/O1H4XJ1woU0NAT+g7aq16kCtI
         ut0ES2VRC6yGdmeIChxLI/A/r4WizCuvRFuxd3yEnqngx+oBVPG2kDUJPI3raWJX8Hup
         zKhSkVPuBYfGtmOD3+tla9/gj1uqBIjmZkyxyV6jK4sy1yzrx0q0x6qCFw3o8NobOI3w
         VTUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006398; x=1797611198;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=clg6UqLa26/9pOp/Q5RCSz6vsHHGQ0BgVS2fGTsI6zc=;
        b=fL1/OP5B/9m0x2vkQRMIZGO/hMEJ7oxaxRtw4wT1ETVB557EPWCeWPLipWhtrD6/LQ
         20p9X5vQkeSLmVr+sZD3B9vV46zpReJ+XJjiOfKHIqNJGIKau54WLjmAp7X3WwOhJHx4
         tWHp1wbp9DMa1AczN4Du5yEEzHxiEaUE8vvSXVrJKJ9qkKda314Hl8QaexPZ14q0TytV
         ckWmBviY3KPeCzZT+8A1aaibTw60aop7En4d8lfGaDjXsig3BMOc9+jO/k6Q1Uidg3HA
         bdEGaP//WZCt9GmyVGFVtlSsB/WDyxo2nI14/EjJyPYQ1rtlSnG3gGgP9FuwtUyKkVhs
         J50w==
X-Gm-Message-State: APuU4Z9qayE1KLGZrXLakyPB/eLXulLuyfeoplB1tb+BqQ1g/nlbUfO+
	JcpMCWYubbr1HnJDIvEE7c2YeKbNIfnscrDugoALM7rrfPxOuC4ILPYB0EKSUA==
X-Gm-Gg: AZFdTZcpHVIfiLtn2mx+2GPcJd+BCiprMIlqdDdh40ZqZm1xmpr9dAn4fFuq3mfUNZr
	iRNgvKZSRTzdmHXcBS7L1BKwdYIwQtNLHD2afsz9go2vamka6wsaZsQdkurmeyiEP5npkkYx8tv
	zB2k7mI6fXMQR3rnEuETI+1Lbikg1xlOtSvs33g55IrFMvykC7aShugJgxZr3ooE5ATo3It6NEO
	938GV+FagpnR1v0WQLu3ApjdEDL3mMY3BUmRIxf/m2YAyrzl/U0NwDn065WUttXTMsJgdEGsMCi
	HRPlob940hx27vGukyN3yFQtxTI0K2pvwxS5+vQNd+RoDmlqoxGxewkM4iTNPiXPNAwf7FFaiOj
	Rr1Yhv0QxAs5GlSlPj94czDl6v9Kx3l3xnBqDmPLE3Hbn64F4PQQRc7M1Wdb04OSyPIAMzwZTeH
	sgWgAsSOm2yJX+tysjUbYzNaNl40TRWwcgIoxXP6p+acNFP19vKPp8lQtnto8+y8ArU9AijabSw
	G0ojKCfsmhz2v9CogUPD+Wi0kReVs612qid3PL+v/YbnlZTAN8y7SooOja2vmPakcbskP0cc+IW
	njO/xwta2pEhWw5TiboL16GBT5WxPbg4opykHyFhN1Kpd1J3ErE5jXNr1FVSLjMDykeps6gr78L
	8AddR7jYkGBAHyRtFJwHfIXW3K/QqTDf7lZyHbdwgix/gWBMj73HZwjlt
X-Received: by 2002:a05:620a:3945:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94ae6a84b73mr471208485a.12.1797006397759;
        Fri, 11 Dec 2026 08:26:37 -0800 (PST)
Received: from ubuntu.localdomain (bras-base-mankon0407w-grc-23-65-95-109-35.dsl.bell.ca. [65.95.109.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be1aafsm267141885a.9.2026.12.11.08.26.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:26:37 -0800 (PST)
From: Raymond Mao <raymondmaoca@gmail.com>
To: opensbi@lists.infradead.org
Cc: anup@brainfault.org,
	anup.patel@oss.qualcomm.com,
	scott@riscstar.com,
	raymond.mao@riscstar.com,
	robin.randhawa@sifive.com,
	samuel.holland@sifive.com,
	peter.lin@sifive.com
Subject: [PATCH v4 1/7] lib: utils: fdt: match domain node names exactly
Date: Fri, 11 Dec 2026 11:26:19 -0500
Message-Id: <20261211162625.47298-2-raymondmaoca@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261211162625.47298-1-raymondmaoca@gmail.com>
References: <20261211162625.47298-1-raymondmaoca@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_082639_050049_D3F1D899 
X-CRM114-Status: GOOD (  10.40  )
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

Match the complete domain node name during device-tree fixup instead
of accepting a prefix match. Check that the node name is available
before comparing it, and remove an unused forward declaration.

Signed-off-by: Raymond Mao <raymond.mao@riscstar.com>
---
 include/sbi_utils/fdt/fdt_domain.h | 3 ---
 lib/utils/fdt/fdt_domain.c         | 3 ++-
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/include/sbi_utils/fdt/fdt_domain.h b/include/sbi_utils/fdt/fdt_domain.h
index a366b271..3dceeee0 100644
--- a/include/sbi_utils/fdt/fdt_domain.h
+++ b/include/sbi_utils/fdt/fdt_domain.h
@@ -15,8 +15,6 @@
 
 #ifdef CONFIG_FDT_DOMAIN
 
-struct sbi_domain;
-
 /**
  * Iterate over each domains in device tree
  *
@@ -75,7 +73,6 @@ int fdt_domains_populate(const void *fdt);
 
 static inline void fdt_domain_fixup(void *fdt) { }
 static inline int fdt_domains_populate(const void *fdt) { return 0; }
-
 #endif
 
 #endif /* __FDT_DOMAIN_H__ */
diff --git a/lib/utils/fdt/fdt_domain.c b/lib/utils/fdt/fdt_domain.c
index 295587b0..e1335f94 100644
--- a/lib/utils/fdt/fdt_domain.c
+++ b/lib/utils/fdt/fdt_domain.c
@@ -118,8 +118,9 @@ struct __fixup_find_domain_offset_info {
 static int __fixup_find_domain_offset(void *fdt, int doff, void *p)
 {
 	struct __fixup_find_domain_offset_info *fdo = p;
+	const char *name = fdt_get_name(fdt, doff, NULL);
 
-	if (!strncmp(fdo->name, fdt_get_name(fdt, doff, NULL), strlen(fdo->name)))
+	if (name && !strcmp(fdo->name, name))
 		*fdo->doffset = doff;
 
 	return 0;
-- 
2.25.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
