Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB56606A322
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OTn0dpuZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=RM6M0jV4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=I3SzG56sDMTxVuR7HZcir0V99jQj8gkIMN+NhcCs/4s=; b=OTn0dpuZfOroLNKtv29oMwrsjU
	ezd0y0BddgQQ7pvBri+K2sZAMKRB4AlGNabMEhg8CUnxMq4dfz+jQUtzC6x4WxWeJF61AmcJX08Kk
	nro8HzBhW4P21lBRDnA0DmAxCimag2l+Z6BSI+1fej+P5TjQhL9KdHkRRlid6q0hNC1b791BWXPc2
	MXKoTgm/ITzcpWRwYSy/0sujF/lVDKASfzDeSXDy4eJVfr3m2s6h23A3DX9qJ1nsWxJEiVyM02ywB
	rMWD1vxsR6jcAZMzhcnHp0Q/l9o9NwBEoE6CYY1NennHu809c/JraaRZc3b5gkcr2dC9rHJpRI3Y7
	qJexBMPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL1G-0000000GdaO-2hxt;
	Fri, 04 Dec 2026 04:35:38 +0000
Received: from mail-dl1-x122c.google.com ([2607:f8b0:4864:20::122c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0s-0000000GdWI-2QKu
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:20 +0000
Received: by mail-dl1-x122c.google.com with SMTP id a92af1059eb24-1b5d5f12565so368634c88.1
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358914; x=1796963714; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ul+B8jBwbXDqb9Kd7BOPq3RiPyL4pCZ6E5d4IryZpf8=;
        b=RM6M0jV421QrH4iRtuCpHSIK4ucZkOklOye0JEDcjIQb93V/5HQjc7ogknFPIIhFwB
         jT4zKNISMfxWIdHwWqGswEITPuFB4Z6AqSxMq5gS+MwQqs8dZGHRPqUZaYEP2+xkmzuD
         iCy18CssgBoio/NylytrOLN7Q+dI59TagZbGl+m2gBX+3scHwNquagdVoO/SG+leu+1U
         Top6YMq52Kr0DK1wd3XQsUpSjBCdNhmxyrNp+zrn9BjzejoWWv0EfHkaW00GbCEqi8Uf
         ZIIg5VUYJAkJ+2Bcfshdq6XxuA927uxRuDoA/XcZtYHqozT1kVnQKcVx/763LTE5GhnP
         YSmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358914; x=1796963714;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ul+B8jBwbXDqb9Kd7BOPq3RiPyL4pCZ6E5d4IryZpf8=;
        b=geqM9J3TZ4vYGuQLjM4nH/o9pzSG4yRfldiuKusjnRPRtXZB6SoKVI9sonBF0WbKh5
         UAQYa+yWWuZkrEesanvA5hKdsSA3ryz1LwiyFBryXxBXkQuhsda+qtv6/Agsxdd4kV+S
         geXs/eCF+hb7Jt4O0g9DmUSFAMLME+vHOqQvUGUpghGCHVIF0jkKyl87PaBOYAh3lgdn
         tgk+3vh21NKvtJ6xLMOG1hSI77R41YkI8CeMBZovOhnQpyiWyMuabT+bD6WfX9e/wfe2
         FLiLIqJhw8dfWLlnac9C3rzITbUs7lu5baRIlkWSsayPAZbfqon84SNOJx3rViILxDMn
         i/vQ==
X-Gm-Message-State: APuU4Z+ygUucB+EcsEFhmAimsUFbUgp95Y+0MMA3IXwW8NrfpIuOtru6
	ek0GGkvvz22gXbcisf2xOM2GbnvEZcOSG4gvUDdJR7IeiWT/+3qNa+xN4ASwuyO1zwQT1dPzUO7
	PXmA3G02FKEmfyDhox+JrJsfnYuqALRzR6KBH/ez3hveNa5e6hGOW7xucsofLLjUbwqmK7perGj
	R1ilXjLBNnzdpBR+mpgt9E+FbyomehAXRDeLqFlz7swh7C3VZ0XSVAchY=
X-Gm-Gg: AZFdTZc/ORziyV9P/PmazIaBeTiI5r5jK/fcH1MNDTkPhZpO++d5aqiAWoY85NBDRrz
	fvhgUMkD5PkP2cMOy5e45m6A5q2p9e02z7N/7l6Gug22G8BGx8q0KrC0/LYRg0cjjFaMDdKVpbT
	+Lhm9ECVNOH8SobmMfe6YqKb5kwF3Rd+F1fzoqcdiMB85sHi+QosjQsf30BkJWYC1WAEoF5+ZrL
	w6b/wBEd1J6m44lWmvRuIaLcfaveVqAjY6No4Gf/LDGbJpROeuFs20QET5MBByN5LR7fuFBuIEh
	i1Vz6KerMGV6pxpAHXJUX5gWJkOfDBiHmtwzAC7hteP5Jolcz8F3RBA/mOdi9v1Haf9H7IPK1/A
	DqHG76Ycq1XcklRUYwXqGhBu/+Xn9MCPgzlt4rMjL0EcO+ulcDeRUt6bBHYsnmS2gD86R4OB+ie
	J/BZidd+lqJa+xEptw5a/+r7s/wJX3EFpJZtph7d650SUWQVkdySXK972sn1t8uoUJuKyXNdNN8
	F9M5a6ZnthjtTQVcnL5+BLXYAIy0nbZs1MM4ypWVYDBZXi/aYC+r+WQOcfpob2gBLfH3JRrjJC/
	Gj1aT3fN8HnBbeTY5gcna+DaxQxKY912Wvb3dB7c7dilW1hcdS8=
X-Received: by 2002:a05:7300:4351:b0:383:71a:2b14 with SMTP id 5a478bee46e88-3875216184emr1270885eec.10.1796358913378;
        Thu, 03 Dec 2026 20:35:13 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:13 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 6/8] firmware: Discard sections used only for dynamic linking
Date: Thu,  3 Dec 2026 20:34:51 -0800
Message-ID: <20261204043505.2947233-7-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_203517_980981_79E43C88 
X-CRM114-Status: GOOD (  10.17  )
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

Without explicit handling in the linker script, these sections consume
space in the address map, and thus increase the size of the .bin file.

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_base.ldS           | 13 ++++++-------
 firmware/payloads/test.elf.ldS |  5 +++++
 2 files changed, 11 insertions(+), 7 deletions(-)

diff --git a/firmware/fw_base.ldS b/firmware/fw_base.ldS
index 4dbd9466..215460ef 100644
--- a/firmware/fw_base.ldS
+++ b/firmware/fw_base.ldS
@@ -39,11 +39,6 @@
 		. = ALIGN(8);
 	}
 
-	.dynsym :
-	{
-		*(.dynsym)
-	}
-
 	. = ALIGN(0x1000); /* Ensure next section is page aligned */
 
 	.rela.dyn : {
@@ -60,8 +55,7 @@
 	 * PMP regions must be to be power-of-2. RX/RW will have separate
 	 * regions, so ensure that the split is power-of-2.
 	 */
-	. = ALIGN(1 << LOG2CEIL((SIZEOF(.rodata) + SIZEOF(.text)
-				+ SIZEOF(.dynsym) + SIZEOF(.rela.dyn))));
+	. = ALIGN(1 << LOG2CEIL(SIZEOF(.text) + SIZEOF(.rodata) + SIZEOF(.rela.dyn)));
 
 	PROVIDE(_fw_rw_start = .);
 
@@ -106,6 +100,11 @@
 
 	PROVIDE(_fw_end = .);
 
+	/DISCARD/ :
+	{
+		*(.dynamic .dynstr .dynsym .gnu.hash .hash)
+	}
+
 	/* ld.bfd always adds _GLOBAL_OFFSET_TABLE_, or this would be zero. */
 	ASSERT((SIZEOF(.got) <= 8),
 		"Firmware should not have a GOT. Use `lla` instead of `la` in assembly.")
diff --git a/firmware/payloads/test.elf.ldS b/firmware/payloads/test.elf.ldS
index 20527a45..67155aa1 100644
--- a/firmware/payloads/test.elf.ldS
+++ b/firmware/payloads/test.elf.ldS
@@ -89,6 +89,11 @@ SECTIONS
 
 	PROVIDE(_payload_end = .);
 
+	/DISCARD/ :
+	{
+		*(.dynamic .dynstr .dynsym .gnu.hash .hash)
+	}
+
 	/* ld.bfd always adds _GLOBAL_OFFSET_TABLE_, or this would be zero. */
 	ASSERT((SIZEOF(.got) <= 8),
 		"Firmware should not have a GOT. Use `lla` instead of `la` in assembly.")
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
