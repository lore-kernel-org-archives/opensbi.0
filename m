Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0F80606A32D
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iuaOTS8d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=PMuLHGDc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=XGsGQapr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8Xsx9NXtTkb6AjG1OMOkdjhfUJ9MiokFNRx+mlZnGXg=; b=iuaOTS8dyIlLny6KTkxKjgjumY
	OZ9CiCZ+TZ8CxymAoq3WXauQibm8f5XrenrFN8R7g6O+FanagJm/FWR163Q8dMq8zpbz7vWbtQ8mW
	OWR/rPEiqvQKgHL42OWDokga9pxvPdSPKQRY1YDgUv/dzwi28bOiEnR3K1pWYg1Cb9IqPhqSxpfXt
	1u84hJtKhZjW5f9HT5Be757EwOKLYJQKGYuEKtZ5UUw373pNEOtdv5GlGCLJq8YbkjyxF4/4UW/Gp
	4mxGcvpluXWs4N75D2tC2tJ8yptU1H4j2U6Bhpzlw+ecY1EysEDWe4q2xzQJ5pljWJQp2Ij98xw6D
	lWAUgDWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1H-0000000Gdcg-3wAj;
	Fri, 04 Dec 2026 04:35:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL17-0000000GdZL-0JfU
	for opensbi@bombadil.infradead.org;
	Fri, 04 Dec 2026 04:35:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=jPMPdprTBIeGefY8bj0diBCwvX1II+wxxVqWQtMVWS0=; b=PMuLHGDcoHDyh+34Jg+Gtk+ajP
	RIiVJJ5+vMbFFJpdxn2OhXXUH1hk+srB2Do61zD+f0hifjdyZhHTlDbHqiemeUcHVMqG9bWQMhKOP
	VGfBXsuRuoJuDzCifLSWBWa+WpoLNymMhXtynYDCiNriIgooFhnGfzQFs9XG4g97nfbIMilf7ATx/
	bY+umve/K4x5aUyErFpggd9HZs45AfXt94Ctm5mm8Idw6Y1ksRll6WQTGNQIfRSFunMHuOx62AVJE
	oNhvgy2MJE1ni5OU51rRwloZ7Ttjgfd5RnbTHyXpbrui+HBe+osm/yvI92id82uxvN+u+SQezfAaV
	oLh/0/qQ==;
Received: from mail-dy1-x1330.google.com ([2607:f8b0:4864:20::1330])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0w-0000000DyKw-3FBI
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:23 +0000
Received: by mail-dy1-x1330.google.com with SMTP id 5a478bee46e88-385c497bf94so1119286eec.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358916; x=1796963716; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPMPdprTBIeGefY8bj0diBCwvX1II+wxxVqWQtMVWS0=;
        b=XGsGQaprlponplr2o9ZNDBjwbJTrb030/0Dc1sawJgHHhTz9a1rekUTM8gaxoknqky
         kuqUpkov2wB6OSYyvBRp6/f56EnCDQUXo84oC1/04MkQ0zIFeGrSvlV+GcsubG4D358n
         A+b13S4WhHJQoKD67FQJ7HBJcEv/7EDCfd48zSE3wveGZcczr/5PWml6nMmFPshuUA6Z
         OZJ53bFV5vFnrOpekkmAkWKtkG2sl6PRGEwFU38h8PbYofFa3zMnBUdQROJNBtu1MyT0
         uhjw9qFk/DX2jUXMTUEUQ3vflnXA8SaUFkPxbwUiVtTO3npiNI3dY5SoWYTii5h/1p6/
         IkOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358916; x=1796963716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPMPdprTBIeGefY8bj0diBCwvX1II+wxxVqWQtMVWS0=;
        b=ESKgvK0swKngdFOFQSFUVMxc1BUwW0quoR7x8Q6ahpbJDJJpxZ0vTKsDzvsknnp1lb
         aOi0AwRa39qHYS2JWyDo4jlXXYFyFQQiqYi/RXpXAl9VH3+r5RS1c8rz/KS31P7eyagW
         qjS2eWW3hMrTFJak6uWfh2oGME0VbIOJAPi9h73Aw+k6fBzMwc3OeHuh9y5vqzMpZdFO
         U37n8+tbw1aEgPKwhOSm+ysHQ6eMMvaarIglhKvuRXUpDyjRaF+xYJQ9sf/ZGwZxt+w7
         dDSizdmu5LpXW3VFztGJ3pu12Uug/5GT+WwVMTipd4AjloKP8MHspvcryKdyXW/Zw7Wv
         YpnA==
X-Gm-Message-State: APuU4Z8aLXTzLGQA+GLPsp3tWfkMHlKqT0Yahy82ZzI0N93kkrmN7Ufd
	fnIxxK8N1gkElMeAWOF4SKP/NG+orlfdiucUmkkST4S0xH5l0tyS9pX4Jr5xYsZ9whpjWQBTZ52
	uEMTU74nbjTV4dqInQhzbFnsSpZprjLSsCfxiQ5hD5x1ZNHUZHzuFVF9xad1EDkGXXYk+ck7NrF
	9+EEPWutjgoeuC4JJIScHKaWBG0IEy6BPdKBt32bv/OiOLrJ/h6gvfpxo=
X-Gm-Gg: AZFdTZdNPP8yEOr/6Jo/vNVnfJ022aZkbmg9P51DxxABrN5wgCqdtdIQLxwZvZcnw2t
	9JmZB2bfIA5SciPgjkrR7rP7bxfLtihCmJX3Pq8sSyPKQdhGQr+1N7qPDB7/RkyoKpQ7gtYU43T
	V6U001R9EYXvDrJe0UHluvMlWx/HH9kPmYqvBFaZTDgOXFeZf0DMduSFlppW/UigDLvJZi4oDn+
	G172Q/2W1i19t0OXu/cJPSEocBbeufF4TEQvWUS8ur9NC8Mwp0QKYPyjsuYIkHSsgUFzE7CDl/C
	fWmbt5wVsmUkSIk+YkdUA8jVBMcHty1TzqyAadFy76RFMyPypxiQZdco91NmvO7mrHDDDA+0jbn
	6XCfJiFuG3ufkPh7itmGQj/3Bi+vfXF5jsby9qvhAqE2wX0sBIphHTLJ8uHODI5xQDTqkwtwRRm
	WHZ1gJinFNSotFXVOrjUSJ2QK86HmJUW8Lc9gM/bDWAejZcjHDRSUuT2Ecm9JrLLUA19YBnLTrL
	EZ0oaqTbPRARyAvkyofvR+BKf5JAOgBcHxxLGgltoouEpl/0ymIVU4jvi8LWkl24B4TV32H7098
	wcjT7W8yHtWemxyY63YRrqVs6WSfzSM5ds6Oz9bEKcHLFnw90B4=
X-Received: by 2002:a05:7300:cf90:b0:387:44b0:fa6a with SMTP id 5a478bee46e88-3875224319cmr929556eec.42.1796358915941;
        Thu, 03 Dec 2026 20:35:15 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:15 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 8/8] firmware: Move .rela.dyn to the RW PMP region
Date: Thu,  3 Dec 2026 20:34:53 -0800
Message-ID: <20261204043505.2947233-9-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043521_832988_EB175448 
X-CRM114-Status: GOOD (  12.23  )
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

To allow using NAPOT PMP regions, both RO and RW firmware PMP regions
are sized to a power of two bytes. The RO region of a current OpenSBI
build is about 10 times larger than the RW region, both excluding
.rela.dyn. As a result, it is much more expensive for .rela.dyn to push
the RO region size to the next power of two, compared to the RW region.

There is no security concern with putting .rela.dyn in the RW region,
since the contents are only used once, long before PMP CSRs are first
programmed. In fact, because the data is used only during cold boot, the
section can be reclaimed as additional heap space, which also requires
it to be in the RW half of the firmware.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.ldS           | 20 +++++++++-----------
 firmware/payloads/test.elf.ldS | 12 ++++++------
 2 files changed, 15 insertions(+), 17 deletions(-)

diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 9fc50fdd..a04a0a0d 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -29,29 +29,21 @@
 
 	/* Beginning of the read-only data sections */
 
-	PROVIDE(_rodata_start = .);
-
 	.rodata :
 	{
+		PROVIDE(_rodata_start = .);
 		*(.rodata .rodata.*)
 		. = ALIGN(8);
+		PROVIDE(_rodata_end = .);
 	}
 
-	.rela.dyn : {
-		PROVIDE(__rela_dyn_start = .);
-		*(.rela*)
-		PROVIDE(__rela_dyn_end = .);
-	}
-
-	PROVIDE(_rodata_end = .);
-
 	/* End of the read-only data sections */
 
 	/*
 	 * PMP regions must be to be power-of-2. RX/RW will have separate
 	 * regions, so ensure that the split is power-of-2.
 	 */
-	. = ALIGN(1 << LOG2CEIL(SIZEOF(.text) + SIZEOF(.rodata) + SIZEOF(.rela.dyn)));
+	. = ALIGN(1 << LOG2CEIL(SIZEOF(.text) + SIZEOF(.rodata)));
 
 	PROVIDE(_fw_rw_start = .);
 
@@ -77,6 +69,12 @@
 		*(.htif)
 	}
 
+	.rela.dyn : {
+		PROVIDE(__rela_dyn_start = .);
+		*(.rela*)
+		PROVIDE(__rela_dyn_end = .);
+	}
+
 	.bss :
 	{
 		PROVIDE(_bss_start = .);
diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index bf0a59ef..12f168a0 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -45,12 +45,6 @@ SECTIONS
 		PROVIDE(_rodata_end = .);
 	}
 
-	.rela.dyn : {
-		PROVIDE(__rela_dyn_start = .);
-		*(.rela*)
-		PROVIDE(__rela_dyn_end = .);
-	}
-
 	/* End of the read-only data sections */
 
 	. = ALIGN(0x1000); /* Ensure next section is page aligned */
@@ -70,6 +64,12 @@ SECTIONS
 		PROVIDE(_data_end = .);
 	}
 
+	.rela.dyn : {
+		PROVIDE(__rela_dyn_start = .);
+		*(.rela*)
+		PROVIDE(__rela_dyn_end = .);
+	}
+
 	.bss :
 	{
 		PROVIDE(_bss_start = .);
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
