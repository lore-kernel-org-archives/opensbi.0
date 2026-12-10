Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B64606A31A
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 05:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3v9UpFfn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o7GAWSx9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-Id:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nwqtE5Ca8uvsbxjBmeVhNtoiGGDCwopqPYg0N15Xwp8=; b=3v9UpFfnAFi7gOkAvu8CnIBeC6
	gaFUtPNa0ixzzZD+8q0wjOIbVcsHYPqXYarNStKwZWVM8pvC2Cox+TpewExLVkqXu8ENzuisQ7iP5
	9PBSTHXJdsq6jWP/nVH0fUUIPGUlhhkmy4Vw+foZ51u+suI8RpVPN0qhzsq4KuNIz+zZXnp6bI8/N
	a10rss2jlxw1gZJmA6yh54ZJNjHvxTFlTrGHOuwH40r2LFpPL4YtYU+JUkOHKMeZCmlbNm7hy5MwH
	JX/4Ut1NScRm0ZtMvuC5Gn4NOQza/BiSbB6y/pySG4MBx+DGAHGhHTbK/H2DgFOI8MdY9CuxXnoOj
	yOQJCJmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWg4-0000000Dtlw-1vxh;
	Thu, 10 Dec 2026 05:26:48 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbWg1-0000000DtlV-1CXr
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 05:26:46 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-38699cf08dfso335695eec.1
        for <opensbi@lists.infradead.org>; Wed, 09 Dec 2026 21:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796880404; x=1797485204; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jN0BStPm19oMeEur3pbsAOFS47FKt7TwOHMWL25kF9o=;
        b=o7GAWSx9AlYzHSHUA5gBh2TUDx5AkREcEjfevY3SjOU7ckCQ15FqJZxEdVHb3Kg5Ke
         G31Yg+MP4/HIVMYTVsQ/XDuC6N84LVxno9NScKOytu4t9EiVexwwmv92XksoI3M1ZIHx
         FYmMSyZ0iFKzUXqxc9gUhCOHTWiF8K6TlWvyov9OeZlhSp0Ttfr3x1IsTeNwqSDWJSEG
         B/Yn9FYEkxTu4YdZCnKGenE4a6bd9ZcM0iQZpko/dRn4eC0ncwPtHdWqNW9cXEmDIXSe
         WPqK64u8RwMTieS6TLoSo+Ryc+kuAPAe/9R+wiNno7lptyLfXO46KlkpkRDyS0x8UIOM
         OysA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880404; x=1797485204;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jN0BStPm19oMeEur3pbsAOFS47FKt7TwOHMWL25kF9o=;
        b=Ty9zZLd/yoAA5phqeKRFqMra+yEw1RMrJ7a+iMcIGmdZB8ys7UGd2SqSeZERHy9Wa9
         1oTKF0mI1YS2DC1RryzQN7c18T7KclL3ULW75qmyk3WNdBznXKH1YY3aH8pb+Ly+agIf
         JQl2OZGx5rcw9umO/zfb2qlw3QQ/0/gNoGuzBMndpbG/CC542w6oPLBE7o3U3JqasAlP
         V/kJ2BfDyk+0ouJGaXRJK1wXaCEfFR8TfWwN0up69nvbBbmzu896D1i0MqZndmXygAxe
         kivYXX3khrzMrXbks8jZLHWyB5lf3DQnU/8NWW3QzenzSIZu+ZUyWic9qJMYY6E7lRIF
         g5Ag==
X-Gm-Message-State: AB4q+uEOx6v3Qtv+SPixW+2QQGEw3cXEQc5FlwjDz3kcdHw7gv7xI/qz
	lrQuWpNWuY5FlBgGvudjuoPmf4MJgVyT2Joed3oenZl5JUnNIWJZ+n7a08a7TA==
X-Gm-Gg: AZFdTZeloihh05qRdM33FFGVRhwxtXJZcCOlpaKT9rJJ8IISyikalY9LnO83PA5iF5b
	2btgp6FdWk+x+CoLOG0esgBjx0haYHdfQIVwsh8qhuC6vX/pcmXJLBwlEj6WzYiPSQC/LmPwGbd
	/Q2lPjPS0j4COccqFz1Fh9D0pwDhBp4Qavz5VaVfT91APh27meEvZihZDqTqs5RTVJjPRL98uE0
	tZ95iATqY1+JVr0KKK9HELygWSVjAHl+Tz/oIIU3M3dF8NksZp1vUvvNs9uWhSeBc9xo8v3+jYM
	Y72crh7cVSYAWIkljJzup8S4EhKp+WMGX8okkVGSvDvIEWW5wgq+68f296DAmRXly/o+vg6m8Ww
	GrZ4s29S/vuvSvA2qlCsVrnXMv4O4Py2I+qqgq1NDGLbDoTsN+o8FzL6SoqStpbYsGxzSjINylg
	V7MUl093MKrS04dMrVttkYPG2DTKM+hHoFgT0f3kUMxEFjBTixM183FbkEVTU3u05lLChBFEaSv
	1/eKjrJrJxNwEhYHIsKZgF4BzM1zEVZagSbuwLbRrlwnrdGAefhFkWAdo43pCEj3w9Qzva/yvlh
	Of5pm21kdOnw54BlY7t7MIx0taXsjrm3+VA4dap0qX92k8BbWgxNv1jlIosuFekjUMf67eyJFIS
	XJNxFAJ/xzc8=
X-Received: by 2002:a05:7300:e910:b0:386:b99:8ff9 with SMTP id 5a478bee46e88-389bc40a53fmr4694181eec.40.1796880403841;
        Wed, 09 Dec 2026 21:26:43 -0800 (PST)
Received: from localhost.localdomain (109.42.148.210.bf.2iij.net. [210.148.42.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef98d97sm15806231eec.18.2026.12.09.21.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 21:26:43 -0800 (PST)
From: Naoya Hatta <dalance@gmail.com>
To: opensbi@lists.infradead.org
Cc: Naoya Hatta <dalance@gmail.com>
Subject: [PATCH] lib: htif: make the custom tohost/fromhost pointers volatile
Date: Thu, 10 Dec 2026 14:26:36 +0900
Message-Id: <20261210052636.458733-1-dalance@gmail.com>
X-Mailer: git-send-email 2.29.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_212645_329777_6BE9D0C1 
X-CRM114-Status: GOOD (  11.98  )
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

When the HTIF base comes from the device tree (ucb,htif0 with reg),
tohost and fromhost are accessed through htif_tohost and htif_fromhost,
which point to non-volatile memory. htif_system_reset() only stores
through them in an endless loop and never reads them back, so the
compiler may drop the stores as dead. GCC 16 does: the custom path is
compiled to a branch to itself, the reset request never reaches the
host, and the system hangs instead of powering off.

The default path is unaffected because the tohost and fromhost
variables are already volatile. Make the custom pointers point to
volatile memory as well.

Fixes: 6dde43584f18 ("lib: utils/sys: Extend HTIF library to allow custom base address")
Signed-off-by: Naoya Hatta <dalance@gmail.com>
---
 lib/utils/sys/htif.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/lib/utils/sys/htif.c b/lib/utils/sys/htif.c
index 1360613c..f9a0044f 100644
--- a/lib/utils/sys/htif.c
+++ b/lib/utils/sys/htif.c
@@ -53,8 +53,8 @@ volatile uint64_t tohost
 volatile uint64_t fromhost
 	__attribute__((section(".htif"))) GUARDED_BY(&htif_lock);
 
-static uint64_t *htif_fromhost PT_GUARDED_BY(&htif_lock) = NULL;
-static uint64_t *htif_tohost PT_GUARDED_BY(&htif_lock)	 = NULL;
+static volatile uint64_t *htif_fromhost PT_GUARDED_BY(&htif_lock) = NULL;
+static volatile uint64_t *htif_tohost PT_GUARDED_BY(&htif_lock)	  = NULL;
 static bool htif_custom = false;
 
 static int htif_console_buf GUARDED_BY(&htif_lock);
-- 
2.29.2


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
