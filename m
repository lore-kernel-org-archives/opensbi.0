Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19360606A32D
	for <opensbi@archiver.kernel.org>; Fri,  4 Dec 2026 04:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PD/c5gJz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=JRyZJkuJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jnFAEBXuvQG/VBuk5HbyQ1QqAmtk7sHZazIR/8WUh2c=; b=PD/c5gJztAPGVX3/a4wegGEDUc
	YQqZbV5tWo7w1Jid/iObckXDjGW9q3t6Kg/wLKbXWyYmgk3+2Zh/j0zFJSqeOxWERT7Ftcy3qjNhu
	Q79YcQGfsSknYA+GcqSqOiEg8uOv35SjwBecFyA1zdW86V7OeJ7VoCf7gVZAV9PdQbDZrsl0DgiTg
	oYiPdTraHM+rRli+f3KDh4jP7DUDiZPlVpXduqdVlTj5Zz3PqFeNJetJF4ezBn2JmreJhmlatn2a4
	twcel2DQ82jyeTdYvP34MozQVuwIP72qPiRJHtgGTJQnueg6bGIf9DHPEVz97ef9CUDungD+zQgUM
	FJTsjHdQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0y-0000000GdXF-2KGf;
	Fri, 04 Dec 2026 04:35:20 +0000
Received: from mail-dy1-x1334.google.com ([2607:f8b0:4864:20::1334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZL0o-0000000GdUh-1qoJ
	for opensbi@lists.infradead.org;
	Fri, 04 Dec 2026 04:35:12 +0000
Received: by mail-dy1-x1334.google.com with SMTP id 5a478bee46e88-38747f42472so878346eec.0
        for <opensbi@lists.infradead.org>; Thu, 03 Dec 2026 20:35:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1796358909; x=1796963709; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4m9mSmll8556LLR2nQcfBdo5njIjV2Mq1WAg8JCoYk=;
        b=JRyZJkuJe+7KS3r9Fo4HJE40jsuYOaZj6818omt4NI3SvMKo307sGykBEy+EV5n9Mm
         SrkENnF+Bg4lclSpct1vU736p45mHZqXsa959ygct13+MOQOUs63Efm2SKYFiYZuW8cJ
         Pk5Qje4kBIO7znhQHD49JabjjJ403mVZ7dk0BlDe9/PrCMqYwVDTUcktGz8iSntyJmB3
         w5YLuP0o0uWB3HQW7EAxF2FEmQxfqr9D3A1hviAVTyFffyqF8THEACII0BZrTX/26Mru
         uYrmaLSkD6HsER+FBR+ahECft9zmNEfY5QqxpSvtTATSDcl6PiDpr6ynJ5pYokWJ1kGg
         zOfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796358909; x=1796963709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4m9mSmll8556LLR2nQcfBdo5njIjV2Mq1WAg8JCoYk=;
        b=dOlDx3fIp953RKEwqqJ3z/7PQ9BrKpLgAHJqU6/xvIMYsw+gAdZS28GIprLYnNKTMh
         /2wb8ohwz9uU9sG9ZmRRiY6S0StRrYZW9p48q1O3hbqjpVO1qxht4F0S5wbqYTTNx7R3
         vCGM7SKGob3LHMCJzZp2DD+4p2JSP+V82P+x4CjnHFL+8ZOU8kTOjd64i1Y/PJMCRd5S
         bgrpZGN9WOo8iXOPyQ3bb5YvzXj/PorKL/VvcHwjqOnM1gFGlXqHvzVB1PjPU/sGgkza
         gpaO4oqSWPk5t+BbIwE89sk+MxytYEBFveEvxxFfKibyNEQ43Y7+j3CeCcEyrFGvnKw3
         LF2w==
X-Gm-Message-State: APuU4Z98gTHYk6AqtbirKGmE+vNwfkLCZJpc9Ksm5SaCBvxiHAQNGHlJ
	iuPX9q46s711LHWH+mORPfJ7O1J1lI7jtstd35ZyRmyFQ9Vt5j3axnOXdWiDDPxvo1bdAX+Cd8t
	d83jQ+/9V/XDD5xVMQXCwyKQcFtgzfmAO+4hzijKZb8ry+LI8TpzMHoZkGCK4c4ymBvMJzJ5fPN
	KUaVZsf4MgNTN0j/8GwgOSgJ+wlGDqvcpfyCDoSK0NbT1rGPE7oSbpZi0=
X-Gm-Gg: AZFdTZfvIIeXyqfj7SqCnzUURCe8rVLgwFsG5ENl7gRTYlGNUrIMP69mCwF6IA5BiTW
	1o4yFsA6psr7vM1bJbMBMAhuZNhpb30UZUztYuBWCjU4tYKKMocIoE0NOEhQClBELlo/9irWWJ8
	kJ51C9ZuN8G4ghZSfVi0BqQs9qjOiM68n/oDh9k9EpWAdVDQsUqHcdu1yjt9lm3r+x9MHp2X1jb
	H+Ugx4TTE6O5Pm3Uva3KcUmj+Q9sQTIOk+5aCVthyS7l6aCz2O6vwmn5pJXnhP/p9rJPq782AKV
	AblcMyQ19u2JIVPOVMgXIgBCV9xvHK+aRGmWSBP4ivv9pJ54c7pqAx1sTtqM1F8gnD9/RmvOUib
	cjbwFXwmuzpA1rtgvWvDf+3loiFWfX4OoCSSn2i5uyh1CEch/r5gSjbu60ioGW4RzHEkRM9Y/bC
	RQ2MH8AZK+SfCntDi8d9HfC6Pi50pssLThapPDo7HFC7RT4Oq2O3+GmPm22cjTR0CBb4rfNr6YX
	hV26D0Fw3TgBpk7IEBK0PpmHd+LApPEsG3mr/QVeCBgFJCk1gWt+dps2iywcqdWRM566IhUEvfr
	VmM4vcnzHiC7ri3cGi5YyiDQ4TpsZla81f7OSDeKjXofhLqeHMo=
X-Received: by 2002:a05:7301:f22:b0:387:44af:35ba with SMTP id 5a478bee46e88-3875223993cmr880920eec.42.1796358909272;
        Thu, 03 Dec 2026 20:35:09 -0800 (PST)
Received: from sw06.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm4248795eec.7.2026.12.03.20.35.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 20:35:08 -0800 (PST)
From: Samuel Holland <samuel.holland@sifive.com>
To: opensbi@lists.infradead.org
Cc: Samuel Holland <samuel.holland@sifive.com>
Subject: [PATCH 2/8] firmware: Remove old _fw_reloc_end linker symbol
Date: Thu,  3 Dec 2026 20:34:47 -0800
Message-ID: <20261204043505.2947233-3-samuel.holland@sifive.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204043505.2947233-1-samuel.holland@sifive.com>
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_203510_688835_DB30FA25 
X-CRM114-Status: UNSURE (   7.73  )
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

This was only used by the copy-base relocation code that was removed in
commit 76d7e9b8ee72 ("firmware: remove copy-base relocation").

Signed-off-by: Samuel Holland <samuel.holland@sifive.com>
---

 firmware/fw_dynamic.elf.ldS | 2 --
 firmware/fw_jump.elf.ldS    | 2 --
 firmware/fw_payload.elf.ldS | 2 --
 3 files changed, 6 deletions(-)

diff --git a/firmware/fw_dynamic.elf.ldS b/firmware/fw_dynamic.elf.ldS
index d1e2ea89..7ee07870 100644
--- a/firmware/fw_dynamic.elf.ldS
+++ b/firmware/fw_dynamic.elf.ldS
@@ -13,6 +13,4 @@ ENTRY(_start)
 SECTIONS
 {
 	#include "fw_base.ldS"
-
-	PROVIDE(_fw_reloc_end = .);
 }
diff --git a/firmware/fw_jump.elf.ldS b/firmware/fw_jump.elf.ldS
index d1e2ea89..7ee07870 100644
--- a/firmware/fw_jump.elf.ldS
+++ b/firmware/fw_jump.elf.ldS
@@ -13,6 +13,4 @@ ENTRY(_start)
 SECTIONS
 {
 	#include "fw_base.ldS"
-
-	PROVIDE(_fw_reloc_end = .);
 }
diff --git a/firmware/fw_payload.elf.ldS b/firmware/fw_payload.elf.ldS
index f1a544b8..44fa4c3f 100644
--- a/firmware/fw_payload.elf.ldS
+++ b/firmware/fw_payload.elf.ldS
@@ -27,6 +27,4 @@ SECTIONS
 		. = ALIGN(8);
 		PROVIDE(_payload_end = .);
 	}
-
-	PROVIDE(_fw_reloc_end = .);
 }
-- 
2.56.1


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
