Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BAC606A334
	for <opensbi@archiver.kernel.org>; Fri, 18 Dec 2026 10:31:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PRkedfQe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cWeSs+Zk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=jycTEjBotuwn+xI2gdE+jZ4eDrtIzkkViTy45XYJW+I=; b=PRkedfQeFUafqk2q8Aa0Zb536u
	ibodEwLfDNEpNTZyCg4mcLI08jEWSutQPWVfFalTsBoUqGY4UzFMub6KGU/AsjTcmLpQb9+nRL1Kc
	f/lH3bDRaoWMb+KjJjmF2ckPDOug652elmZH9DOamFB/lfqTdBt08zV9dlCJ4Enky4dkOExM2H0U8
	AE2cK7QsgxBmwNvLUEnAHXL5IveqzPppfWMGYvMkkfm+EYQ0ei+3aP27bzfrMfyq8xuDP1MOlQcgc
	t+KjjkCOeoSsqJB3vMXyWtIaID4tznRo8QuRkAYFdXc/d1dhZpIAEf9bUqm3hjIU8PCz6BEnkDrZ4
	FqU51Okg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVFA-000000022gc-2hEq;
	Fri, 18 Dec 2026 10:31:20 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVF7-000000022gE-3bV0
	for opensbi@lists.infradead.org;
	Fri, 18 Dec 2026 10:31:19 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-38a2a394335so2278055eec.1
        for <opensbi@lists.infradead.org>; Fri, 18 Dec 2026 02:31:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589876; x=1798194676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=w601MAPD/HRuJtSodBDV4XxUnssX8CSOcoWJ9zRlezI=;
        b=cWeSs+Zk7TIlaFBibe1vqLpSTANIgDxDWR5ctaeOMgu9AA6HVCAevPvOj0ZuaRBajp
         NVxKLsk+sv7qoQCM8byV3F70nc2MzTFJ3BJ85+cnK6sSFcBJTJppsUT3iV6asZ2uxYel
         YFDWDx2dOmOCdvJbBLl1bnOPetyCagS5dGr2jjro9OIE3T0NZPPF86Wxji02fNDODXT1
         RIYHDxzC40zmS+kT992MnZex9SL9/k/+ZOF8DzwNJvhH1Y8qehnAH9og1uJ7g/hgYcXQ
         d1c3LmXadqmMrEIMMWLAjEY9cJ7cunqZU9Gi3jxFMHIu2ey8z/Fzhed9c0ZvlDzca8+q
         Q0fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589876; x=1798194676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w601MAPD/HRuJtSodBDV4XxUnssX8CSOcoWJ9zRlezI=;
        b=j64ItWfbOhO6unh5RtI8aJRFcXusTweRrnli0m9ChIY3NJoqpAimb5zRzAevD0fbw5
         Bsl4lWUnuY3oS/qDhueFVgRRP5pF9Boh/Oh3fxnwS60qTy9Ldcuy3TZe6/4bNmH6T1/z
         SRcHZ/y9d35ZBHY/XoGsabecOMZ2H03yErC3f9yVVinMCBJAthq8IVgbjFNqBYWfjQu8
         OO/qMIkX65/Ebs8EK9VaPml/Hn4xOdn51pjY3fllZ6lbsTty9saobb0oWtaydnP1njwZ
         QbMt9bK29fYC900DE2E0zzMtp3fI3xg55YJGcyRyEIvwZyRb43LanvUHeYWUP2RnRN8x
         Oybw==
X-Gm-Message-State: AB4q+uEg2LQ6oQsS1IHmgztppQQNzA/VIoLCd9nIxKawJuK7FVqikC/t
	IjDMDIyQ6Z0ynPEYmrsYoahMrtkTsvUQC0VRXOq9UfLuFVH+JOUJkYlx/2g+WnGL4eYqvw==
X-Gm-Gg: AZFdTZfHSbwzlsYHvG8n6vP+g0X6fYTgXrgukBTuZgxknGs8Dat3b/rTXJXfFtWkAh5
	zaUgvOTXI+SgkoSVmtJUX76DuEo+MGQ5mcBASyXj6SoDz6yxkTtFbKkJbeietRsQ8ZtTxIQSutf
	74A990tBOCZalb17wIvOAcSyXR8S4Hvt4N345VQPnE/468CPWeEaTCd6WWxUSqT1azuCGz5iWxf
	DrG7MrktmbhLeyLU5UaLNNtUnkbY1tlAT1h0xpuPcm0w+ankzOn9YoyxshsJYcnVpRNNZJX3/Ve
	unDiudr/IHWlK5Mzvfks5hSKB7+MM3EHwnxP27yhjpvFkIPw/e/0Mo+w70OOzH3ezGItqdjxvXS
	E3nBy2DRB2dUdrBGio++IO7raoXBMtSR441OixOHCCHOIQsZu7saRNa+PxL7IA2axA5CWBItZsP
	vlpySeKNdkyr0JRAXgLJmxpzb2Urle2upoWmRax9tS8NnaQac3TPjEao+UEoOlszIth7nmVTqAu
	rAmHednPNbax9cl6hvltD11YL/DCQcrrlk5wgbYJBO2Nf7GmRycKT/bSIq8E3tVTwjZ5gMt6/xi
	MlZln4lxDlLkXudFZWjCQr0HqxNKTsY/HgAjA/yMHzasyADUCrbZXDr5vn1PyQ==
X-Received: by 2002:a05:7300:d4c3:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-38a725856a1mr6838796eec.5.1797589876250;
        Fri, 18 Dec 2026 02:31:16 -0800 (PST)
Received: from alice-synthesis ([122.224.251.238])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm16378639eec.23.2026.12.18.02.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:31:15 -0800 (PST)
From: Rui Liu <liuruibb0811@gmail.com>
To: opensbi@lists.infradead.org
Cc: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Subject: [PATCH v2] lib: utils/mpxy: Fix RPMI bridge source driver matching
Date: Fri, 18 Dec 2026 18:30:43 +0800
Message-ID: <20261218103043.6983-1-liuruibb0811@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_023117_912955_F034F654 
X-CRM114-Status: GOOD (  14.27  )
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
sbi_rpmi_bridge_src, but the MM driver is defined as a struct
mpxy_bridge_source_driver. The bridge therefore passes the address
of the MM match table to fdt_node_check_compatible() as a compatible
string. The match fails and the MM source channel is never registered.

Define the MM driver as a struct sbi_rpmi_bridge_src and supply the
compatible string directly. Drop the unused match argument from
mpxy_rpmi_mm_probe() to match the bridge's two-argument callback.

Fixes: 37bde95c8c38 ("sbi_utils: mpxy:: Add MPXY RPMI bridge MM driver")
Assisted-by: Codex:gpt-6
Signed-off-by: Rui Liu <liuruibb0811@gmail.com>
---
Changes since v1 [1]
- Limit the fix to the MM driver and keep the existing bridge
  probe path and source driver array unchanged.
- Drop the conversion to struct fdt_driver and the changes to
  disabled source node handling.
- Point the Fixes tag at the commit that introduced the MM driver.

[1] https://lore.kernel.org/r/20261215005833.33421-1-liuruibb0811@gmail.com

Tested on QEMU 10.2.1 sifive_u with the generic defconfig at
426a7e2c9ae2 and two S-mode applications sharing hart 1. On both
RV32 and RV64, GET_CHANNEL_IDS returned no source channels before
the fix and channel 1 afterwards. The destination retained channel 2.
MM GET_ATTRIBUTES and two consecutive MM COMMUNICATE requests
succeeded on both architectures.

 lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
index 43de887a..c8f55d9d 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi_bridge_mm.c
@@ -9,6 +9,7 @@
 
 #include <sbi_utils/mpxy/fdt_mpxy.h>
 #include <sbi_utils/mpxy/fdt_mpxy_bridge.h>
+#include <sbi_utils/mpxy/mpxy_rpmi_bridge_src.h>
 #include <sbi_utils/mpxy/fdt_mpxy_rpmi.h>
 #include <sbi_utils/mailbox/rpmi_mailbox.h>
 
@@ -185,23 +186,13 @@ static const struct mpxy_bridge_source_ops mm_ops = {
     .complete  = mpxy_rpmi_mm_complete,
 };
 
-static const struct fdt_match mm_match[] = {
-	{
-		.compatible = "opensbi,rpmi-mpxy-reqfwd-mm",
-	},
-	{ }
-};
-
-static int mpxy_rpmi_mm_probe(const void *fdt, int nodeoff,
-		   const struct fdt_match *match)
+static int mpxy_rpmi_mm_probe(const void *fdt, int nodeoff)
 {
-	(void)match;
-
 	return mpxy_bridge_register_source(fdt, nodeoff, &mm_ops, mm_srvcdata,
 					array_size(mm_srvcdata), RPMI_SRVGRP_MANAGEMENT_MODE);
 }
 
-const struct mpxy_bridge_source_driver fdt_mpxy_rpmi_bridge_mm = {
-	.match_table = mm_match,
+const struct sbi_rpmi_bridge_src fdt_mpxy_rpmi_bridge_mm = {
+	.compatible = "opensbi,rpmi-mpxy-reqfwd-mm",
 	.probe = mpxy_rpmi_mm_probe,
 };

-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
