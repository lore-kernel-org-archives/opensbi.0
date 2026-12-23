Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BB1E606A31F
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 14:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WzcUPDnO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=TKP6rPPa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x5XqlL0Flw9DN8NZirzifvfXbPvM5DQeFW9o48Bowow=; b=WzcUPDnOf+qWAzXaVjWER9aFg/
	TLo0oLzy/i3DFfzL7kZ0ngSGndUCZx5w+tz2W/G10tL3tDaYFoLrQ5P/TAN9N6EjB/Q61oIEejJoK
	xR4vUb/9kI452DGtfGPP738no0HjPiLRZIYwA1F9tZM++iIimc/M3vso8sj08h1+gKYNBh2i2mPmi
	S5gzyQXDlWlgAN9SLx/v07m8jOA9ZIvxJPbSi0ntecxpi0YVBfuWc13ZEQ72Gbg4r/JLjQIG4BJvs
	pguoIYeApkMN2cAnOh0dLJ6YqbbNZkyl5mBYNUisxqeK5SQNyL9qbcm8nD8l4OWN1DV0jGm+5JRWL
	o9kEEwuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAl-0000000DcEh-0BL2;
	Wed, 23 Dec 2026 14:18:31 +0000
Received: from mail-dl1-x122e.google.com ([2607:f8b0:4864:20::122e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgNAi-0000000DcDF-0xm3
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 14:18:30 +0000
Received: by mail-dl1-x122e.google.com with SMTP id a92af1059eb24-15ea896ddc8so2368281c88.0
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 06:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798035507; x=1798640307; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ukanbm7M6XYo0GdeFAEi/PzVz+YpMAw5I5PQtOyiiMY=;
        b=TKP6rPPaTvaQ1KXW2z49mya0pXUEFzyiflObRAUD3zFiIIgEvpGrZnE2KL1YINdiWi
         hNp9GnB9AO29Z3k0Ye0yaidGJE1gG1xX/3bIhLbU9UX1Gw/bLHfbrcTEHu/VW922Cnmn
         6I0HQutFoID/tx0dZg2Ue3xIkInx0g6dgMHagkw0DtJYM/VZRBsaM+sfpUp6+rq30tXr
         yS3OOTobjnXHOVN4rbDBn9wlwTlwzeNzjPxs2OHfpz7BtMW3nesW/0w5F++9eOm0oKAv
         xvi95N4xR0kDANZofNsbg2sJyRDf785/oIlAHOvgl5sdidMm8YrqLHzyC/hMo5djOCvR
         siyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798035507; x=1798640307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ukanbm7M6XYo0GdeFAEi/PzVz+YpMAw5I5PQtOyiiMY=;
        b=SwLIjgJ9GI0yciGmfyx6wTcgK3pYMbuAn38UoEL79jhCmoqgx7MxnIRiT61tr8f+9o
         dTLjAZUyghLulie12A0aFoZStWa2kVDn+FA6qouzv8WBqIbWLPRXaHlHclu6VeuAO7VD
         vV1Wd1mbIAmf6eoFYSxMhGx72cXbARYwgRA1JsE8vjt1klodzGwUIlMCtUe1Gyky+yW6
         HcFHiLXEW+962cZ8iUO5jAHXYF8MDDDF9Pps6X6Ng3huCCoQv/UqBLfP2KeCqmKptJJD
         i/vgMdYoIEhNFJ4+Xfy/GD5XwtUHGfDa5/YUQEUAVZciVvID1tw88Kc+aMFHN43u3KIW
         jxvA==
X-Gm-Message-State: AB4q+uEqfkWDgXPuwu7Uvuqi9KKb8rOJAA+y3/fnNVQY75uYOcVln5Ft
	jGbWIHCzJ+1y/V+w3vTnMh1Qd/sOnG2OGI7FZwEcPPTEssPLZqU3ap+j9I6anYy3E8pT9k58Z99
	JIPpuScicaiB9SfktpiAeUFCmmwK5wA9Y5MLydj3krlKeKDbNxQgcNtWD4C5VJ2YDPXloexGcog
	3BcJ0WI4QAZDYwLfri9hfUCV7FYcifMm4uGUBmuWeu2kqyEUmg4M6TIwg=
X-Gm-Gg: AZFdTZe/AVHZ+NROw5rytgHCbBG/qzDNFAmDALd4fDrBkRQHtNq+E+ii7+ni9hBflJ5
	myextTI4d5C2sPxfcbgE/DtWEiSXzs3uJYjO1Z4mVSa5CDZ0xVSk4GaqhDfcHuSX4dPe40TFQRf
	sbPaWu4vCCL1292t6WZUVpKrWgPSXMjgzZYvHJaTxNSLXRaHhfj6H6DiaXOTHCl0s5gkNwBILmO
	ZvrUBGwT5q1d0i9goRAaQxwxxnJzS/X0MNre1dvFtekO1sWEb8rIrT38uiSUPCC2RwQnj2NMn5/
	d+l29FQGve6VFB2i3ObcxUqMhdsjK1Q8Gp+cUismeKN9ByYAOqYY4X99xzuQm9CrKmojPzytLTY
	Xh2UfL5TH9w6oHRUx/74edUCdL3WlKLxjPP2da6Clk4CVoA3/rDyztywpATujKka54ciSuy2OGs
	vLTNBV//jPpUs1oUPoaM1meD5YtLeWu8c/ejK1aeYY7mlVKaQ7t2manvkkiS7lM/Ljqf3inffje
	u8SBY3/5KVrvn5Uj3ojHmdmYWPuRsICPTP/YRQglVi0GTeuKcHecvsPmk+k10N/6ATnobdVtvxE
	FbWooIwKyx9kmzcKws5TQry/6zMBqgosrUjfa6PB3OgNj/Qv1QVLtOB9ykJi6V11ZANGEnVVR4G
	+6UxmLGpwLDiKv1i9Fw==
X-Received: by 2002:a05:7301:4195:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38b148089bdmr9041384eec.3.1798035507070;
        Wed, 23 Dec 2026 06:18:27 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a2ffc12sm46016240eec.7.2026.12.23.06.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 06:18:26 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 3/5] Makefile: Ensure failed commands stop the build
Date: Wed, 23 Dec 2026 06:17:55 -0800
Message-ID: <20261223141823.2507421-4-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223141823.2507421-1-samuel.holland@sifive.com>
References: <20261223141823.2507421-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_061828_354940_896F8976 
X-CRM114-Status: UNSURE (   9.00  )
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
X-Spam-Status: No, score=-18.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

`rm -f` always exits 0, so this cleanup pattern discards the exit code
from the actual build command. Add an explicit error exit from the
subshell so the failure gets propagated back to the make process.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 Makefile | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/Makefile b/Makefile
index bc78b72b..476a2559 100644
--- a/Makefile
+++ b/Makefile
@@ -533,7 +533,7 @@ compile_cpp_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CPP-DEP   $(subst $(build_dir)/,,$(1))"; \
 	     printf %s `dirname $(1)`/  > $(1) && \
 	     $(CC) $(CPPFLAGS) -x c -MM $(3) \
-	       -MT `basename $(1:.dep=$(2))` >> $(1) || rm -f $(1)
+	       -MT `basename $(1:.dep=$(2))` >> $(1) || { rm -f $(1); exit 1; }
 compile_cpp = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CPP       $(subst $(build_dir)/,,$(1))"; \
 	     $(CPP) $(CPPFLAGS) -x c $(2) | grep -v "\#" > $(1)
@@ -541,7 +541,7 @@ compile_cc_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CC-DEP    $(subst $(build_dir)/,,$(1))"; \
 	     printf %s `dirname $(1)`/  > $(1) && \
 	     $(CC) $(CFLAGS) $(call dynamic_flags,$(1),$(2))   \
-	       -MM $(2) >> $(1) || rm -f $(1)
+	       -MM $(2) >> $(1) || { rm -f $(1); exit 1; }
 compile_cc = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CC        $(subst $(build_dir)/,,$(1))"; \
 	     $(CC) $(CFLAGS) $(call dynamic_flags,$(1),$(2)) -c $(2) -o $(1)
@@ -549,7 +549,7 @@ compile_as_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " AS-DEP    $(subst $(build_dir)/,,$(1))"; \
 	     printf %s `dirname $(1)`/ > $(1) && \
 	     $(AS) $(ASFLAGS) $(call dynamic_flags,$(1),$(2)) \
-	       -MM $(2) >> $(1) || rm -f $(1)
+	       -MM $(2) >> $(1) || { rm -f $(1); exit 1; }
 compile_as = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " AS        $(subst $(build_dir)/,,$(1))"; \
 	     $(AS) $(ASFLAGS) $(call dynamic_flags,$(1),$(2)) -c $(2) -o $(1)
@@ -574,7 +574,7 @@ compile_d2c = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 compile_carray = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " CARRAY    $(subst $(build_dir)/,,$(1))"; \
 	     $(eval CARRAY_VAR_LIST := $(carray-$(subst .carray.c,,$(shell basename $(1)))-y)) \
-	     $(src_dir)/scripts/carray.sh -i $(2) -l "$(CARRAY_VAR_LIST)" > $(1) || rm $(1)
+	     $(src_dir)/scripts/carray.sh -i $(2) -l "$(CARRAY_VAR_LIST)" > $(1) || { rm -f $(1); exit 1; }
 compile_gen_dep = $(CMD_PREFIX)mkdir -p `dirname $(1)`; \
 	     $(pretty_echo) " GEN-DEP   $(subst $(build_dir)/,,$(1))"; \
 	     echo "$(1:.dep=$(2)): $(3)" >> $(1)
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
