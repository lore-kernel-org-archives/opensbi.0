Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5589606A330
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fasRBTv+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ezQAYpMf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=NutyL2l8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0tuEF7OAe2xsPxhGe1cRPiSBGtQGSIn2YgzIVg1zHOM=; b=fasRBTv+VPqZZpUN25wSrC3AW8
	W0zLp0UFU82iNNsp5r7jGAggGWp3rukLe8tEE220n1pEGql7cLocNeBZ4Eqf+276JsBa5hgXo8u0T
	xF9QNZPYqLHV0uMcuRgzw0zKurN4c2ZnMyzFGh02a1YhBr6Q+tbb/AQFqllbAFUaggGkXahz0o1ky
	XCx/DQU3b+PVhMlFoYAJK1X6X4Hsb9q/sl+7seTTRzlibNarLN6ZSou2l8Xwrh1IUrNALZhuNnsse
	ESj61cOj+wHmZ/kj4a15QBQTsk+v17du5IDHXMUl0bdbHDCMrLoRAWTZ3JsPilRxVLeqeruoCcQI1
	K9YbgUcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1I-0000000Gdcw-0KUg;
	Fri, 04 Dec 2026 04:35:40 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL16-0000000GdZK-45Xf
	for opensbi@bombadil.infradead.org;
	Fri, 04 Dec 2026 04:35:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=5ib5cka3s9czfYYiCfuK/M8J5MLDO7sO3pn5PQbvgHY=; b=ezQAYpMf/6BGTzP9kMcHB10RyR
	pKQih9s0ACqGzhkjlWFCFKj5HKtFpYjZ5D79me4/lGVg/lu3xNl4IhARCDMMfpXN7p0aEdRJM1Tuc
	3qsdsYbNbDmHlUlbBiVGJaWAzDALRow15qDD0VxW1yGsA0bFdECj1wtMP2uwJr9+r+8e7X4sekvOB
	4+/cSKEKW+FjbtLAem9KVkry5TSTCCuuvFznOvDCZ2jgSME49z7iQgygC0+MEVNYMCOsFtOxMawGe
	P0s+bpMIfhnWMaFqOgD9bfvMXzeWE+yIbLXNy+slV2yBD+eN5Bpwk8RfIKmqPZpRrL7A6tlpfvSTE
	57JI7P+Q==;
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0v-0000000DyKt-3fL6
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:23 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-385c497bf94so1119219eec.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358915; x=1796963715; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ib5cka3s9czfYYiCfuK/M8J5MLDO7sO3pn5PQbvgHY=;
        b=NutyL2l8w2AyyI6Lj/nX6FCKDrcAhMyr5ubmU7ge2Q5h5/6x/fYy/AcRBzmgYudlEG
         srb/D5Z5ttwbsOj0aecV9alLQegFDtPbr5LAXIk8/RoF36ZzeFhsWCV2JiLYRecFMLpW
         aFrvfSoCQHpTRpbFeEjNdSBopxYCJ5aDh4TjBRv+sDxyAExDNWQhwp10ZpktjxDEDar7
         cbAOLmHDbuVJdVVPw63hJJPDeC28wrVvkHJtZyYdivuDOVqYQlYikaCYM6DNVms++HmY
         ++BBM6zTTsaum6TZ/ApIVhNoE9s6kNqRYkLth772eCW18PP0G+kJMzT1/8FvNsn2VTK0
         tlQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358915; x=1796963715;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ib5cka3s9czfYYiCfuK/M8J5MLDO7sO3pn5PQbvgHY=;
        b=r7sCDwAtfeKwgfVVJVaiC9xHRFaj7LSHuDV5ignmg4iOJiPr04FqrU0IL2BssIJm3M
         Xqg3wzz/8otV9UqET9C+XNpWZpQy/Up1T1I9XHqTfo7wLjD27MaD8G3JZWCdHT8WQdqF
         E5h31F38XLeStK6SuaUzIJjobQTzlrxFoMpjASXk5P58LzsCPYZrSL3gSJiiwujKlkET
         P1NcVz0bvDlKoWTkqahP7hQm9SMf8Jumlyu3FKglkFz4QB7TToe4qnJkb6O4Jnq0eGAp
         YhKmCC1k1FjmKNOOEhMOQ8n5aKnTZT9od13mYPLLAqJ7gF7TTTCPKpvr9jUIq6CBeXjT
         Jh+w==
X-Gm-Message-State: APuU4Z8tMWM8qjXqA0sY1Za3iRZYdxLU4wTR1zFlam6AHqkttDPATXYJ
	8Tx/e069jDuNa00Q5YXiFibjvRGGVT2/dT737U8Spy+XZPxq6b9VSvaRCzxOYcpNH7EJfNiKcKI
	XB0lbmMPxCx8BaYIp+kWnox65dpgyNp8lvsCKUuJJejraIEyfGeKIEkqvqJJ1QKlSnzO05WmunF
	8paC6FOgB4wmN6RUpDQu2Ltg6moiIdmwKYdWJciVLKgYi+lTECBD+b93c=
X-Gm-Gg: AZFdTZcqto1Jl7wuJ7tnZETm4/zyqTlNC5LnLFn84X79mEL++lkkgRXQSrTpX3NUhhQ
	abZ+6mkYuSYaeCzkoJgMaYIE86r22upGieYQOM2NLXoH1hdLHiKbN1LsK0XirFa1Rvr6YciTwjX
	hhTqnIYVaBgQVfW/G28Go1p8yulUuaF5m2YauvT4KhSURDGQlgUsgjvFIGzDANJRVOwZa1tixrN
	rK4Wzz7m49ijSi+SsNBSLZvkPqYvfo+qe5OUCtmjYf6SawPUfFvOAoV+CiHQ/G0037/OdCIiQam
	AHFreCJcedL93E6ZnDydHvcOs875n1z18Wp722KTp0gggyhgkRidj/K61bOSla1mm79sJkuFYLC
	UrvGLrbhRrfyC/C5ghyzcVsavNnBfpB2+fQheZzIufZdeXk/bAvi+qtuxoz+4s7YlWLqMQiAqDn
	igBPmwgikw6M6N9jvBi++/RIVvvuo+/z448ZFKVZrA2kmY5BJsMnpSFfzjBr3jBVOr9WbJuiKpc
	iDg0gZnWXgI8/ghAIgLTdb91RE5Q0kXP97EFY8xS8O/KJ4+o9gBWwGprnX4kUYj24vbVX7YWtrr
	EW+XOksi+zsyckpMg9zCiLIsa9H1hl2rGsGwO/VxssFZnoTpLSg=
X-Received: by 2002:a05:7301:2396:b0:376:a6d7:8f6f with SMTP id 5a478bee46e88-3875219894cmr1231467eec.17.1796358914914;
        Thu, 03 Dec 2026 20:35:14 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:14 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 7/8] firmware: Drop extra page alignment between sections
Date: Thu,  3 Dec 2026 20:34:52 -0800
Message-ID: <20261204043505.2947233-8-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_043521_746648_C3927AE1 
X-CRM114-Status: GOOD (  11.40  )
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

Sections only need to be aligned to meet the granularity limitations of
the PMP regions that protect them. This means alignment is not needed
between sections that share a PMP region. This is always the case for
sections with the same permissions (such as .rodata and .rela.dyn, or
.data and .bss). .text and .rodata technically have different
permissions, but so far they have shared a PMP region (and struct
sbi_scratch only tracks fw_rw_offset, not a separate .rodata offset).

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.ldS           | 6 ------
 firmware/payloads/test.elf.ldS | 4 ----
 2 files changed, 10 deletions(-)

diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 215460ef..9fc50fdd 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -27,8 +27,6 @@
 
 	/* End of the code sections */
 
-	. = ALIGN(0x1000); /* Ensure next section is page aligned */
-
 	/* Beginning of the read-only data sections */
 
 	PROVIDE(_rodata_start = .);
@@ -39,8 +37,6 @@
 		. = ALIGN(8);
 	}
 
-	. = ALIGN(0x1000); /* Ensure next section is page aligned */
-
 	.rela.dyn : {
 		PROVIDE(__rela_dyn_start = .);
 		*(.rela*)
@@ -81,8 +77,6 @@
 		*(.htif)
 	}
 
-	. = ALIGN(0x1000); /* Ensure next section is page aligned */
-
 	.bss :
 	{
 		PROVIDE(_bss_start = .);
diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index 67155aa1..bf0a59ef 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -35,8 +35,6 @@ SECTIONS
 
 	/* End of the code sections */
 
-	. = ALIGN(0x1000); /* Ensure next section is page aligned */
-
 	/* Beginning of the read-only data sections */
 
 	.rodata :
@@ -72,8 +70,6 @@ SECTIONS
 		PROVIDE(_data_end = .);
 	}
 
-	. = ALIGN(0x1000); /* Ensure next section is page aligned */
-
 	.bss :
 	{
 		PROVIDE(_bss_start = .);
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
