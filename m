Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FC54606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 00:59:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lT3jx4pT;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vTTuOitd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=u9wF4Vve7IU8kKVJ5VUKH/vsJYfwoCwbAOiSIXXx87o=; b=lT3jx4pTCXdWwSr2fE2ugTTr1O
	dy6EeYC/0ex+G1QfjLSrF0T+E274/Sth0HhfT99JZt7zQYYGlKw8tJch1A9UfZCBKLumtgg/WmyM/
	gParoNpL8NTVnuhZG0e38V+bTCSAsVIZFWItoicE5rO8xsHyzvdEdtkoCp4zv8QTALfY45Z++NAd/
	9L3i+W9Yy9H7kIQw70aZwKv+IkxhHRpxNXIGwAn++FBkVZDlRHgMGSWUFtL7Y0Va1eDc2SLiAn2xE
	egC4kVscpGK+ZPkYSAgYWMdUpEa406FNy2YmbPev87bW1kPzjOkT41RJd6yUegVGJ1eIDiMmBNRp0
	P/4vBalw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGsm-00000009M8p-1hDU;
	Tue, 15 Dec 2026 00:59:08 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdGsj-00000009M8R-1oWM
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 00:59:07 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386bd881d39so301916eec.1
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 16:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797296344; x=1797901144; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mF4ms83jmhnOX9nU62RUJU/ByajOr31vOOpmVIN2SPw=;
        b=vTTuOitd/UjYdWfTb0tHjm9iyP/AzEimEKPPX3YCzH8BQhJErk6XTcrU6Em25M4Kmc
         3NYECcC5eIwporxMXzfFoygiBnUkNFmnlviNSKeRcs80BEZpoqweE7kO8u19Vsf6jSvP
         mimC4Togb0LWdSDfriG4j3hIaoVj8cCgJqMG2kwwyjoGQmprY/mtwVMg6FGk4O5VuGQD
         b7XAdz5JWRo5uvwdUnHXhlUW6J5VcbPA/jim1RLt7odRsCHa400TX1qWSs5RA8zi20oE
         kNwuxN83GlCeVpvxYelNrcs6AliQcaViQAaXFBdql1nvbDbhDA0DHq7r8TYE17U3U1bM
         2TBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797296344; x=1797901144;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mF4ms83jmhnOX9nU62RUJU/ByajOr31vOOpmVIN2SPw=;
        b=oRRd21gtYT3m9bahQxCvzEweUtamEbT717sAhXQSiMk5ubAsRN5p3Us8QCmsiPoJaH
         ubva0MwYL+VgsxHtagCJNxzWBudx7B/O1EpVM6cIRhEucbCMUrICW4N3FysxkuAhJkmZ
         L1HiTnNSiCefKD8uGAPyp4BNYoEHDJR8AuryDBw6HrdaxAutWhvKfI8jJcRV2EBeN6ov
         532uXUjdQXj4raivOQIYPJTCSuf5rHauZPwe1XK/a2mOw3IUgWTQ72RPlbFca8RIlIha
         QwAXGYEnIfy2tnffeTm1X2j3RCEynkv4rpGp6pk+hkbjk0mQJAp6q1vo9NRny0OUZF7H
         ZdgQ==
X-Gm-Message-State: AB4q+uFoYiPh6ywhPQJ1wk8iN5UyQj4TKcfLj/02xm2GaqXmKuYKHHBW
	lwE6+77k5t1jiJsQlWp62He1xL1IC/cAZfPRgtcUTapa1mdU6Nq2mQ3+iWJxdtAz7TDfYQ==
X-Gm-Gg: AZFdTZcpVHU+1HYK3pJ4ILTarfs7CRqvnDUL0o5TZ5ZiUO0Ha0/y2m5LgRbmaGLq2Mo
	NucWe2AzGpYbBP/mcz8NyXEJvLC7deYPDzs14LMuT0DqvNYcq+L63KjUrv5hI+JYHTl1fJLiwp5
	Jm9Zo8flfkg3l8nxeK7rQyjP9nMMKT86gwf2RPn82gHkzXUnhQm/r5HtRFW/xXkXL3kRd99jnuS
	TQ6jJInDbLSVFzRMAuI7/ZXZUjejnsiUMMr5t17nqcG0Ixzejpt8yB+T5iwv13Phnqun5rCi3lV
	p8ff7G0l4mg2bmnSLWCL9XU3kVjzdchCPIvtI109ZFtSib1EUKdXaLdr7LU1lUJaTJ/VXJSuU1N
	+TvUMjIzK9VMIc/naDFE9ehOzyUtDbonnxRZ5Wf6wH9JC+7tzaZ0TGY3+W+SmNRFCn8CjzaqPVF
	E8bEhCeMKJryBypK5+UpE8+u0qo9cIHb/yumusu8eAwnsauSsuwPNvkTSL8AHxscGg6lBLsyOzY
	HDXaG21wRuxfIOxmveH+pfqfo0XxfRUib4I21puZnwtJqdTyHFGmGisGYXYjbK55dXIvMou3gP2
	/8rqloIbJEPfMLfJSFADkBMs37WeP1Its3HsCA==
X-Received: by 2002:a05:7300:3b07:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-389fc909177mr10398145eec.12.1797296343581;
        Mon, 14 Dec 2026 16:59:03 -0800 (PST)
Received: from alice-synthesis ([124.160.74.51])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a34425sm990210eec.18.2026.12.14.16.59.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 16:59:02 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: opensbi@lists.infradead.org
Cc: pawandeep.oza@oss.qualcomm.com
Subject: [PATCH] lib: utils/mpxy: Fix RPMI bridge source driver matching
Date: Tue, 15 Dec 2026 08:58:33 +0800
Message-ID: <20261215005833.33421-1-liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_165905_482986_D94514D1 
X-CRM114-Status: GOOD (  21.75  )
X-Spam-Score: -1.9 (-)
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

The generated source driver array declares the MM driver as a struct
sbi_rpmi_bridge_src, but the driver is defined as a struct
mpxy_bridge_source_driver. The bridge interprets the driver's match
table pointer as a compatible string, so the MM source is never
probed and its MPXY channel is missing.

Use struct fdt_driver for both the array and the MM driver. Have the
bridge call fdt_driver_init_by_offset() for each source using the
node offset recorded during parsing.

The FDT core already matches compatible strings in device tree order
and invokes the driver's init callback. Remove the redundant lookup
and probe helpers, both private driver types and the unused
mpxy_rpmi_bridge_src.h header. The bridge retains control over when
its sources are probed.

Count and parse only enabled sources to match the FDT driver's
handling of disabled nodes. Skip bridges with no enabled sources.

Fixes: af4321733279 ("sbi_utils: mpxy: Add FDT-based MPXY RPMI bridge driver")
Signed-off-by: Rui Liu <liuruibb0811@gmail.com>
Assisted-by: OpenAI Codex (GPT-6)
---
Tested on QEMU 10.2.1 virt with two S-mode domains sharing one hart.
On RV32 and RV64, GET_CHANNEL_IDS in the source domain reported no
channels before the fix and channel 1 afterwards. Two consecutive
MM COMMUNICATE requests succeeded on both. Also verified compatible
fallback and that disabled sources were skipped.

 include/sbi_utils/mpxy/fdt_mpxy_bridge.h      |  6 --
 include/sbi_utils/mpxy/mpxy_rpmi_bridge_src.h | 11 ---
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c         | 73 ++++---------------
 lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c      |  4 +-
 .../mpxy/fdt_mpxy_rpmi_bridge_sources.carray  |  4 +-
 5 files changed, 19 insertions(+), 79 deletions(-)
 delete mode 100644 include/sbi_utils/mpxy/mpxy_rpmi_bridge_src.h

diff --git a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
index c86fb6a..05d6210 100644
--- a/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
+++ b/include/sbi_utils/mpxy/fdt_mpxy_bridge.h
@@ -39,12 +39,6 @@ struct mpxy_bridge_src_ctx {
 	u32  resp_length;
 };
 
-struct mpxy_bridge_source_driver {
-    const struct fdt_match *match_table;
-    int (*probe)(const void *fdt,
-			int nodeoff, const struct fdt_match *match);
-};
-
 struct mpxy_bridge_source_ops {
 	int (*xfer) (struct mpxy_bridge_src_ctx *src,
 				struct mpxy_bridge_dst_ctx *dst);
diff --git a/include/sbi_utils/mpxy/mpxy_rpmi_bridge_src.h b/include/sbi_utils/mpxy/mpxy_rpmi_bridge_src.h
deleted file mode 100644
index adf7823..0000000
--- a/include/sbi_utils/mpxy/mpxy_rpmi_bridge_src.h
+++ /dev/null
@@ -1,11 +0,0 @@
-#ifndef __MPXY_RPMI_BRIDGE_SRC_H__
-#define __MPXY_RPMI_BRIDGE_SRC_H__
-
-#include <sbi/sbi_types.h>
-
-struct sbi_rpmi_bridge_src {
-	const char *compatible;
-	int (*probe)(const void *fdt, int nodeoff);
-};
-
-#endif
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
index 717bc08..a70146c 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge.c
@@ -22,13 +22,12 @@
 #include <sbi_utils/mailbox/rpmi_mailbox.h>
 #include <sbi_utils/mailbox/mailbox.h>
 #include <sbi_utils/mpxy/fdt_mpxy_bridge.h>
-#include <sbi_utils/mpxy/mpxy_rpmi_bridge_src.h>
 
 #define SBI_MPXY_BRIDGE_COMPATIBLE  "opensbi,rpmi-mpxy-reqfwd-bridge"
 #define SBI_MPXY_BRIDGE_PROP_DOMAIN_NAME "riscv,domain"
 #define SBI_MPXY_BRIDGE_PROP_CHAN "riscv,sbi-mpxy-channel-id"
 
-extern struct sbi_rpmi_bridge_src *const fdt_mpxy_rpmi_bridge_sources[];
+extern const struct fdt_driver *const fdt_mpxy_rpmi_bridge_sources[];
 static uint16_t token = 0;
 
 struct mpxy_bridge_hart_slot {
@@ -727,60 +726,12 @@ static int bridge_count_sources(const void *fdt, int nodeoff)
 	int child, count = 0;
 
 	fdt_for_each_subnode(child, fdt, nodeoff)
-		count++;
+		if (fdt_node_is_enabled(fdt, child))
+			count++;
 
 	return count;
 }
 
-static const struct sbi_rpmi_bridge_src *
-bridge_find_source_driver(const void *fdt, int nodeoff)
-{
-	const struct sbi_rpmi_bridge_src *driver;
-	const char *node_name;
-	int i, rc, name_len;
-
-	node_name = fdt_get_name(fdt, nodeoff, &name_len);
-	if (!node_name)
-		node_name = "<unknown>";
-
-	for (i = 0; fdt_mpxy_rpmi_bridge_sources[i]; i++) {
-		driver = fdt_mpxy_rpmi_bridge_sources[i];
-
-		if (!driver->compatible) {
-			sbi_printf("%s: driver[%d] has no compatible string\n",
-				   __func__, i);
-			continue;
-		}
-
-		rc = fdt_node_check_compatible(fdt, nodeoff,
-					       driver->compatible);
-		if (rc == 0)
-			return driver;
-	}
-
-	return NULL;
-}
-
-static int bridge_probe_sources(const void *fdt, int bridge_nodeoff)
-{
-	const struct sbi_rpmi_bridge_src *driver;
-	int child_nodeoff, rc;
-
-	fdt_for_each_subnode(child_nodeoff, fdt, bridge_nodeoff) {
-		driver = bridge_find_source_driver(fdt, child_nodeoff);
-		if (!driver || !driver->probe)
-			continue;
-
-		rc = driver->probe(fdt, child_nodeoff);
-		if (rc) {
-			sbi_printf("%s: failed to probe source at node %d: %d\n",
-				   __func__, child_nodeoff, rc);
-		}
-	}
-
-	return SBI_OK;
-}
-
 static int bridge_parse_sources(const void *fdt, int nodeoff,
 				struct mpxy_bridge *br)
 {
@@ -790,6 +741,9 @@ static int bridge_parse_sources(const void *fdt, int nodeoff,
 	int   ret = SBI_OK;
 
 	fdt_for_each_subnode(child, fdt, nodeoff) {
+		if (!fdt_node_is_enabled(fdt, child))
+			continue;
+
 		src = &br->sources[index];
 		src->nodeoff = child;
 
@@ -913,12 +867,15 @@ static int bridge_init(const void *fdt, int nodeoff,
 
 	(void)match;
 
+	source_count = bridge_count_sources(fdt, nodeoff);
+	if (!source_count)
+		return SBI_OK;
+
 	scratch    = sbi_hartindex_to_scratch(current_hartindex());
 	hart_count = sbi_platform_hart_count(sbi_platform_ptr(scratch));
 
 	do {
-		source_count = bridge_count_sources(fdt, nodeoff);
-		br           = bridge_alloc(hart_count, source_count);
+		br = bridge_alloc(hart_count, source_count);
 		if (!br) {
 			ret = SBI_ENOMEM;
 			break;
@@ -937,10 +894,10 @@ static int bridge_init(const void *fdt, int nodeoff,
 
 		sbi_list_add_tail(&br->node, &mpxy_bridge_list);
 
-		if ((ret = bridge_probe_sources(fdt, nodeoff))) {
-			sbi_list_del(&br->node);
-			break;
-		}
+		/* Keep probing other sources if one fails to initialize. */
+		for (i = 0; i < br->source_count; i++)
+			fdt_driver_init_by_offset(fdt, br->sources[i].nodeoff,
+						  fdt_mpxy_rpmi_bridge_sources);
 
 		for (i = 0; i < hart_count; i++)
 			bridge_slot_release(br, &br->store.slots[i]);
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
index 43de887..bb971bb 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
@@ -201,7 +201,7 @@ static int mpxy_rpmi_mm_probe(const void *fdt, int nodeoff,
 					array_size(mm_srvcdata), RPMI_SRVGRP_MANAGEMENT_MODE);
 }
 
-const struct mpxy_bridge_source_driver fdt_mpxy_rpmi_bridge_mm = {
+const struct fdt_driver fdt_mpxy_rpmi_bridge_mm = {
 	.match_table = mm_match,
-	.probe = mpxy_rpmi_mm_probe,
+	.init        = mpxy_rpmi_mm_probe,
 };
diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_sources.carray b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_sources.carray
index ae2b109..b4dd151 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_sources.carray
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_sources.carray
@@ -1,3 +1,3 @@
-HEADER: sbi_utils/mpxy/mpxy_rpmi_bridge_src.h
-TYPE: const struct sbi_rpmi_bridge_src
+HEADER: sbi_utils/fdt/fdt_driver.h
+TYPE: const struct fdt_driver
 NAME: fdt_mpxy_rpmi_bridge_sources

base-commit: 157b2a429811111a83b1c9c38bd5a0355c38fceb

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
