Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17B9E606A32C
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cuCpK97F;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=HCpcBZUW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X6bq86FUvPitpN2tgeJ4VRWiZa6DagQLcYbFE2sOLhY=; b=cuCpK97FsTO3w9Y50dc9tyCZu+
	kpkpF2+3QgXbJqJPLhTdDy5WZt6Oqgrs1tmaVNrEuKOUDnehht7vJSyUSoae7BGKTR3MXJZYEBXaL
	c5qr/mUvdutkdCjuFedfJcjw1EUm9Mhie3z8gd8MACBwM9icKe7fhyIIyikozI8N0vhi/zLGy8Deo
	6dSgVtWDp9DYAPLQboRvxfXQSiMlyABewyzK28j5ZSGHnqGujBaMWSloTzW3WnPjXqdcmf5dbGMbp
	bLxwiBsabcb9FTJwhryZ5qt43IJDSX/vM5Q4m96ol0XOZ1/AebdRnxKwWfIS+NctNZX8hryBAolZg
	kZmG+t8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0y-0000000GdXM-2kH3;
	Fri, 04 Dec 2026 04:35:20 +0000
Received: from mail-dy1-x1336.google.com ([2607:f8b0:4864:20::1336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0n-0000000GdUe-2cwl
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:12 +0000
Received: by mail-dy1-x1336.google.com with SMTP id 5a478bee46e88-386c71feeeaso640045eec.0
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358909; x=1796963709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X8Y0vrKJh7R2NnNZQ5oI1VVQ3POQ5bs+SW7JoG7UAvk=;
        b=HCpcBZUWwNuMfgiBkgALYwNNk7RjVXdqZUJ+xC3Q3vj/EZYpPzsRkgmK9Hahu/VvvH
         9EDOZHO3n5o5knPh+j12+wqq82Wi8Q+pKOKG6B0kezvLpDGZvM6QRzAU0K3fkrGUdo7Z
         3FDtBO2BxBSWBaltzQV86DhMoIPjh6zvo7OSrlaX6UXZeqcSBvgrfxq/iISxY5ICPexR
         gz2869n/lY7RACQPm+folnKxot61JfgF4mNbc0zMSsQKBLb+vcKfGamBwuoF34ZX8h+N
         JZI7CXe10cOjzZzMpwfXCoYUCB3Do/BB9rH9Cuz92mLo1sgmAIYiPGtxcnjnlwzNAif8
         19VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358909; x=1796963709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X8Y0vrKJh7R2NnNZQ5oI1VVQ3POQ5bs+SW7JoG7UAvk=;
        b=XdJ9NWJIhg0+CwzW5xjLGm4RvnqF76Gc2ld0nFDSz8vIfdH2pyaUm4s0L81q2lvY7C
         y6YfnkQZOdQNHjwPIz0EjwixA0YQK2vilwDQHn4uS1+6Banvq/hz+e8uG7PXVJ01pUgh
         iOKD4bNuTUJxfohft11TeYAeTopfg+wDjTKRtpmsMOf7qF0EbTXgWEFboeS9sm+gx8YI
         k9ytGdaa1GeKHNFKYP9oKogG4F8GaAH5/0LZ45aA0dZM1E4bWxokJh26iPPR4kwlVJeW
         N0iryJfaR1hTRHYK1H1sE2AcVLc32G7H866hpTVSeYZbd9nSdmQjXrAlFdgcWReS9ejd
         fqlg==
X-Gm-Message-State: APuU4Z86PzQ50AAyijONokYCcgv9rtw/xAVU10FEoDvKNB4bhL/OBcN+
	xiVVxSqiqbukniUtONbd6D++IgynQaSa5g6JVun1cag7tPyg6z9OzqE69VteJXJ8PUwhEsJJnQo
	CVfooxkVUKUKfIKH9UUKKLinOLYSHLao5WRxBF46DS2UuvTTBVMR4QsC2dsVQuE0M4jPy3ez4rb
	5dM+m9Avgqajx3zZWt9vR99+FVi/jwDcSlJEOgWD6a0D/1KkFSsUw2N6A=
X-Gm-Gg: AZFdTZeC/z1BBKY9jaO9u6t+B5hvDfGh4dmNxHmvlqVITlw52M9Z0I6Nw/3CFeNs7VO
	TECsm7KOh33fi92baq3v+CCgS3iEn/F4nciLCk8FI+jwGPmnsQbw3UfG4/D3H6A0xt1f1FhyESL
	6Un4P4FhBJQhN33SHwjaQ2YF0N5zHGtY+Q0P0Z2CyF+IMapszeCcGoUobS+IcKcJM5HSbgiazcJ
	4hz26a0/fB04kyxYrmSshKopcOijmSd15lniq4fJhqPPR5tZFUf9GsrTleKVr0Q1SvOT+dBAG6t
	kYIh7j6gJcflA8yfu3t4rhQi3WrhpAjAYZAm+DTWix+4h7ZBc/g1M8qWI8j3IYydWzeR/zaJxc8
	qWpzeAnWfWbPX0BWYJ90BnKG24ROuiNsrO9XEkItpvXnu01hgXQIYGdDxI3lhSNaL+Cb1+I4i3C
	NiaDeVaoH1MYl18KSc6Dvos/pobxhYuoUzHbUiPDajyceMXfymQORi0HZsDKsKMONa4FqbixVLU
	al2P78zOAmIekbwZ7d8n9SjvTfoghhEj4PIxX6P0NgNjjiI+YUG87qlU0cf4GED+YjduOJpqqlG
	tP3E3pzfr+z8UIpwUAVVHJQkWbRvKqeKB6YcXTTucWgq1ijopro=
X-Received: by 2002:a05:7300:d20a:b0:369:d8e1:7bb6 with SMTP id 5a478bee46e88-387521bb833mr857378eec.25.1796358908127;
        Thu, 03 Dec 2026 20:35:08 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:07 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 1/8] Makefile: Generate a map file when linking ELFs
Date: Thu,  3 Dec 2026 20:34:46 -0800
Message-ID: <20261204043505.2947233-2-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_203510_725266_65113191 
X-CRM114-Status: UNSURE (   8.88  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This provides information that can be used to optimize the memory layout
and debug issues with linker symbols.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index c05414a8..fda58d0d 100644
--- a/Makefile
+++ b/Makefile
@@ -549,7 +549,7 @@ compile_as = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(AS) $(ASFLAGS) $(call dynamic_flags,$(1),$(2)) -c $(2) -o $(1)
 compile_elf = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " ELF       $(subst $(build_dir)/,,$(1))"; \
-	     $(CC) $(CFLAGS) $(3) $(ELFFLAGS) -Wl,-T$(2) -o $(1)
+	     $(CC) $(CFLAGS) $(3) $(ELFFLAGS) -Wl,-Map,$(1).map -Wl,-T$(2) -o $(1)
 compile_ar = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " AR        $(subst $(build_dir)/,,$(1))"; \
 	     $(AR) $(ARFLAGS) $(1) $(2)
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
