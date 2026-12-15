Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10F78606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 16:38:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wSCr/vTG;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=vates.tech header.i=@vates.tech header.a=rsa-sha256 header.s=selector1 header.b=ov0AtjI0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Subject:Date:From:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=GiGKeRsDvC8rLDj9zEYrEVnwbLgt4ydnA8Z4/1ANHfo=; b=wSCr/vTGIzjuGdSPw4O3VW+izw
	xZa+SbJMxJXeaDkdOodYY5Xav46YPpHM8KS7lzypMk+B2MwRAPQj4wVKP8MYnSdZJtH+6okHhi4o5
	cm14Jkb3MEW6prTpEamx7ZR5u0vgautfZ2qhhNT0IRQCdxWf6SjH1XRYGdiPZ59jXdqykYmdHVqZ0
	/Tzg7rQGY7IbbgoghGsP4ukX6N4K13Iu8Z27IGdBv53KeTmxdOmmTagCX16hOGJ2NzGn0L7F6sIbV
	L64JkkQCJiMrOKzGSAyx3nhLpKRIzsqaq+4DMilIrAco01TmYG01x2oZ1bi5nrKinBhm0RO4KtmXE
	6KNB/HBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVXm-0000000BBxp-3oHO;
	Tue, 15 Dec 2026 16:38:26 +0000
Received: from prod-mta-13-01.swg-srv.net ([185.255.28.34])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVXi-0000000BBwv-2Yxo
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 16:38:24 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vates.tech;
 q=dns/txt; s=selector1; bh=X31a5jGSyijoXC1dMaU2Z9FOWHbLqaK2P0ieNLnVcf4=;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:content-transfer-encoding:feedback-id;
 b=ov0AtjI0bTW9Gbfx7T1XsKT9JfySHaxkjUj0Wc3S6ljnqpe26dJrlhjaqFXX0/W/doOnVlMID
 TG54X3d9U8T9aEoenN/p4JvTua301+VoINUuhdEi6x8MnpxGVzE4ySYGZP1+69xVrpqxNUmhxp8
 HXDIsjCe7eDAVgFuy3d0IF4vbwR0NeADL94/iLL1sFDGBN4XBm4SYuiZnWA7eWfu0tnUehfGehA
 xdkrBw4uqRtZNeu3cdq+My+x2FrcJh37DTF6B9E58ex1cKQnAFowFulDpxAFdeACDR6IDKEmzlk
 m2OX+DaHGSEEJ49faWKxPLVl3uGNj9z+IwnsiXdeXYfA==
Received: from mail2.vates.fr ([37.26.189.201] mail2.vates.fr)
 by prod-mta-13-01.swg-srv.net (ZoneMTA - prod-mta-13) with ESMTPSA id 1a27a91a237000ea6e.004
 for <opensbi@lists.infradead.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Tue, 15 Dec 2026 16:38:14 +0000
X-Zone-Loop: 7879273bac82895d6bea5f469df07e48ada15b95174e
x-campaign-type: default
x-transaction-id: 9401c834-fea2-44fb-ae5b-508e542ac20b
x-swg-uid: 01-a4a0b5d8-7398-4cf0-84dd-959f7f0547b4
X-Mailer: Sweego
Message-ID: <1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e@vates.tech>
x-swg-bid: 1797352694.8631fc262581453bbf619ec5b2062170.1a27a91a237000ea6e
Feedback-ID: default:8631fc262581453bbf619ec5b2062170:Sweego
x-campaign-id: default
x-client-id: 8631fc262581453bbf619ec5b2062170
Received: from [192.168.1.72] (areims-651-1-80-194.w90-18.abo.wanadoo.fr [90.18.187.194])
	(Authenticated sender: baptiste.le-duc)
	by mail2.vates.fr (Postfix) with ESMTPSA id AD9969208ED;
	Tue, 15 Dec 2026 16:38:13 +0000 (UTC)
From: Baptiste Le Duc <baptiste.le-duc@vates.tech>
Date: Tue, 15 Dec 2026 17:38:06 +0100
Subject: [PATCH] lib: utils/fdt: Fail APLIC parsing on an invalid IMSIC
 node
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQ6CMBAE4Fche3YjrRajr0I89GeBNVBIF4kJ4
 d1t9fhNZmYHocQk8Kh2SLSx8Bwz1KkCP9jYE3LIBl3rRmll0F3RLiN75LjZkQPyJFnmrk0XVH2
 5NQbyeEnU8ed33D7/lrd7kV/LW2k4K4Qu2eiHEs2Je47nycpKCY7jC8s97/6aAAAA
X-Change-ID: 20261215-b4-aplic-invalid-imsic-5925fd103765
To: opensbi@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>, Inochi Amaoto <inochiama@gmail.com>, 
 oleksii.kurochko@gmail.com, Baptiste Le Duc <baptiste.le-duc@vates.tech>
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352688; l=2841;
 i=baptiste.le-duc@vates.tech; s=20260810; h=from:subject:message-id;
 bh=CHhVHVXLSTrKkyFU24O7ZjmiVJojRcyigI09XC6dKOw=;
 b=4z+93nuZPKXdTvqV/YyBCdatzaZyIn1jWiI8l/C+pfMlK8qDNXJHrRozpGqVs5vHL8ssJKb/N
 fZ+maJclHg8D/DprG2AgFLpG2pQKNHKyWPp36dg8uTK8nmruG6EnLe/
X-Developer-Key: i=baptiste.le-duc@vates.tech; a=ed25519;
 pk=N+BbdvMXRzrCuX/ieh4RWodiAKcLNvI+KjflcZ0oXCo=
X-Bm-Milter-Handled: 4ffbd6c1-ee69-4e1b-aabd-f977039bd3e2
X-Bm-Transport-Timestamp: 1797352693811
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083823_104809_DC44E865 
X-CRM114-Status: GOOD (  11.01  )
X-Spam-Score: -2.0 (--)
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MSGID_FROM_MTA_HEADER,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Since commit 6f8bcae4cb12, fdt_parse_aplic_node() uses the IMSIC found by
fdt_aplic_find_imsic_node() only when it returns 0, and ignores any other
value. An IMSIC node which fails fdt_parse_imsic_node() or
imsic_data_check() with SBI_EINVAL is thus skipped without any message, as
if there were no IMSIC. The riscv,children walk in
fdt_aplic_find_imsic_node() does the same: the next child's result
overwrites the error.

The IMSIC driver probes M-level nodes only, so this lookup is the only
check of an S-level IMSIC node. When such a node is invalid, OpenSBI boots
without programming smsiaddrcfg and smsiaddrcfgh, and hands the device tree
over unchanged to the next stage, instead of failing the boot as it did
before commit 6f8bcae4cb12.

Return SBI_EINVAL from fdt_parse_aplic_node() when the IMSIC node is
invalid, and stop the riscv,children walk on it.

Fixes: 6f8bcae4cb12 ("lib: utils/irqchip: always parse msi information for each aplic device")
Signed-off-by: Baptiste Le Duc <baptiste.le-duc@vates.tech>
---
Reproducer on QEMU virt,aia=aplic-imsic,aia-guests=3: dump the DT, set
riscv,guest-index-bits of the S-level IMSIC node to 60 and boot with
-dtb. Without this patch, OpenSBI boots to S-mode and leaves smsiaddrcfg
and smsiaddrcfgh at 0. With it, init_coldboot fails with error -3, as it
did before commit 6f8bcae4cb12.

Booting with aia=aplic (direct delivery mode), and with a DT whose
S-level APLIC has no msi-parent, behaves as before.
---
 lib/utils/fdt/fdt_helper.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/lib/utils/fdt/fdt_helper.c b/lib/utils/fdt/fdt_helper.c
index eeae700f..c506af46 100644
--- a/lib/utils/fdt/fdt_helper.c
+++ b/lib/utils/fdt/fdt_helper.c
@@ -629,7 +629,7 @@ static int fdt_aplic_find_imsic_node(const void *fdt, int nodeoff,
 			return noff;
 
 		rc = fdt_aplic_find_imsic_node(fdt, noff, imsic, mmode);
-		if (!rc)
+		if (!rc || rc == SBI_EINVAL)
 			break;
 	}
 
@@ -685,6 +685,8 @@ int fdt_parse_aplic_node(const void *fdt, int nodeoff, struct aplic_data *aplic)
 			return SBI_EINVAL;
 		aplic->msicfg_mmode.hhxs -= 24;
 		aplic->msicfg_mmode.base_addr = imsic.regs[0].addr;
+	} else if (rc == SBI_EINVAL) {
+		return rc;
 	}
 
 	rc = fdt_aplic_find_imsic_node(fdt, nodeoff, &imsic, false);
@@ -698,6 +700,8 @@ int fdt_parse_aplic_node(const void *fdt, int nodeoff, struct aplic_data *aplic)
 			return SBI_EINVAL;
 		aplic->msicfg_smode.hhxs -= 24;
 		aplic->msicfg_smode.base_addr = imsic.regs[0].addr;
+	} else if (rc == SBI_EINVAL) {
+		return rc;
 	}
 
 	for (d = 0; d < APLIC_MAX_DELEGATE; d++) {

---
base-commit: 86f405a7029545308d406c1992722407aca831f0
change-id: 20261215-b4-aplic-invalid-imsic-5925fd103765

Best regards,
--  
Baptiste Le Duc <baptiste.le-duc@vates.tech>


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
