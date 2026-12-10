Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB0CF606A31A
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HcDGmW0o;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aKAtXos3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cPaCtsQg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HGlOcXGiMCD7/uBGRE94WmUB8fbS1RhqpksUsTABOdY=; b=HcDGmW0olLGixSKS1QwuvklgiL
	Ele5iGFq6ZaHAWzJNpewbUcsTGAk5lnwKAHoV+NReHyzPv+NcSFH80J0xZs3vtelUY69127OlIayf
	O5uGCKYT59q7UToCq08BIdA5ojI2qhYWhQk6+ZZQGgfnyEDgqNr3l/kv2ftfpc7qOGAEI3HPdNb3I
	GM9t48hsXQYufhShftItI5tQTpw3FJPILlChrIXb3MBpjNXoZmNokOQkxSKMDAEr4d9ipOYE1LggJ
	yqzZDGr0GF6cFMeoPqSe+o8Vb6CPX4a6Vp/eA1+uossyHj7vFZwOLRCumCUIQhZoFIvhdBdibb7et
	Tl4bJeLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOl-0000000GCGu-0ety;
	Thu, 10 Dec 2026 17:57:43 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOj-0000000GCFT-23dc
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 17:57:42 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADs2R61715581
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=zQUM4XGilKn
	lABDH8I7WiMG/ZMlV7vHWP6+zrgnry60=; b=aKAtXos3e2IOCBZ/jXVbehC4azd
	b6KxnlyppjIVfy6N+WDp7R6uSBzdsDOTGeqed22SIBTvB2/PTYdtQvY+PPgdxU3S
	tNwyz0nlSrC/cTPvLJj/7yh3AN9FPpBLFOgSHdMrubNQgbHIgjZLGTpLrV/oV2lu
	ZD4dPMf6KYtQqp0WTmsfQxtpG8QGkpOW31R1NYR8gjkYRUUL3fBhaT7cw4A6CMzE
	+ZH7upeF8reKMPn76N/uSFtlIxzI+R0Y5t4EwKxm0gIfyj+bnwzp7PKP9K+QF5q/
	Mllskmc9x2Pwj9G789j0sK+v2zWhrLjCrIHGYelupi+Iy/AgJDjipgQcGtg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfwcd9cy6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:40 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5d5f81059so88707c88.1
        for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 09:57:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925459; x=1797530259; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zQUM4XGilKnlABDH8I7WiMG/ZMlV7vHWP6+zrgnry60=;
        b=cPaCtsQgcEujoZAnHAROhpDW35oBCk/tR+eV9lz3yI9ZcfftT0zcYvJqB1ng19jmqC
         9rLHJE8mru/Qgu/Ntpxg33+ow/d7z2l08ZBcaR16vB92QjawNmWh6WRfn2Ft0S06FDWk
         6vaQf0OwJaXjA/47efX6/7QmZbOHIH0KSUH2yhNl5oa3wwoWutx6mxmwF/jKQARA2Luc
         zui9o0uDjHEwbiRp4KAIq0VMYctVFjh3C4j4ArAZvxpYcgLMztmWzLECwwT30x0r02vC
         7XhlOrXGFMNZcGYJJlb8pzUt35XhpcCmZgA3vzZAIHriFTfa7TtAE9c1F0oY6MKNivov
         gfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925459; x=1797530259;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zQUM4XGilKnlABDH8I7WiMG/ZMlV7vHWP6+zrgnry60=;
        b=12YEMdiYp2Aw4LFkqL8zayrKT+fU3zg+do52ViS6bIJlMk9IUgtfk8qUmU7w8JvbiU
         fXipw7fmJlo/Y6k7x2/fO0mKm4zuRiziC/4dFzupT3qb9twNEjc6z90bsFLkZ9op1c0B
         PSj1HY11l2UAq2+YoBFCnJJN4UyGP2M0PxDosrogl+s69acCWaKtFp53rFerSCp2g319
         qhSiFfQp+Siv6QwEMPIGnUVuVokDq1mj02mALVqRcn7eqZq5OHMPNbatkyMm7uupsLss
         6kNlxuSt7DnXjiAOpZnrT3IMxV404Gcgk0Ey/lDJAemx4wjA+zePv39qc7HJri2180Oa
         c+VQ==
X-Gm-Message-State: APuU4Z83i70dLzlfnA6W3mfYLQxgGBo5uOff+9cICqK0a2NJCqwL/KJI
	xkf0le+y2ohBtnuxjL23hUnbwPePE4X/PMC6x9ARt5/IuOmkqQ36IdpKVmjm4Jzztdp3LxXR9zS
	juMWfuYs5jTLxbvvBc50gs7g5KyAc9QTq6Dr+JyK8tx2QwgYLKdVTyi5WezrtVxuH/g==
X-Gm-Gg: AZFdTZd/bdcROLbR+pJkcT5vZWdDsTCb3HrT+73IJYP9R/eiPG5n3hxdGaVa50erO+l
	pmWfCyYgfPgN652LVrXflX0HLFRnr6Ak/0ABGpdQj0VYGyIoaNYhEoC+lUKSDSKZ50HaNbsxRly
	En1inGsUSD9duERFcsZwmQStEQKHd2mZcQh6NADBQ0YsQuiKA6IcFexoUfzcInfsthuVBwnQLLr
	zcx7KSBd3Y8IyEU+NYRXAFNMScnAiSYH3g9HMCw/uNSLR7QU0Vi3xIz3DESHy/eYVhEHQhOkJn9
	Z2k21eoI2ZN+C144yz7iGXHy2UI5/x5eU0JStcocJFKxkrXmoYzlc8NZTPEUf1KQtwS3Tb5eymG
	8BCAk2zTPwtzdC6/PrJbG4idzi9Qs6XAl6kNu4mXa3JMQZLMpkVkXXvCm+7GKNp4SQExrRokCqT
	MbU7vuVxBnsRJhQwzMrjZYRufDXYqPX0DgPPLtNuYWAwX5JuCjlgct5wIg2fqE
X-Received: by 2002:a05:7022:ec4:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b614dea2aamr309651c88.34.1796925459144;
        Thu, 10 Dec 2026 09:57:39 -0800 (PST)
X-Received: by 2002:a05:7022:ec4:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b614dea2aamr309609c88.34.1796925458259;
        Thu, 10 Dec 2026 09:57:38 -0800 (PST)
Received: from hu-prajn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm101588c88.7.2026.12.10.09.57.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:57:37 -0800 (PST)
From: Prajwal N <prajwal.n@oss.qualcomm.com>
To: anup@brainfault.org
Cc: opensbi@lists.infradead.org, prajwal.n.oss@gmail.com,
        anup.patel@oss.qualcomm.com, Prajwal N <prajwal.n@oss.qualcomm.com>
Subject: [PATCH v2 4/4] lib: sbi: Add ecall handler for SBI watchdog
Date: Thu, 10 Dec 2026 23:27:13 +0530
Message-ID: <20261210175713.2777590-5-prajwal.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
References: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: wNyBpD8mSWQK94c1RvNctlqf7dHHX2-e
X-Authority-Analysis: v=2.4 cv=EvpHPicA c=1 sm=1 tr=0 ts=6b1ae814 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=-C7UwQzWU0aCVvUP-gMA:9 a=vBUdepa8ALXHeOFLBtFW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7MWIpJekySOO
 ztcXk+CRdhcbkR1Gi///GcWqxhW6UfhGTjVt9t6CBVcLv9T3GdFiBEF2CnBC6xssKJ7o/rz4E3g
 ab5ov/G3rHtwxKKVY6QUCk1KyN//BT8=
X-Proofpoint-ORIG-GUID: wNyBpD8mSWQK94c1RvNctlqf7dHHX2-e
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX1k4sFFXODKyy
 GWSzNig1VUBRzdmWoUT6xr9d4bZwvQWlGhf4lQ46pC+PIa6P0gIIxbAUYIMxaaA8wnJhvjW5FeX
 iFR3rjIqNNblnBJK1bo7eccYmxORCJfK8bUnD6sKqqTNJM4r8343v2GudYW3LXnct8JSaIc/m10
 Bgp8FxwWcXHG+g9seeqjBkVpVheWSajiCk8pOGZOXgEK+YDKXHap1PdOyYQFHlYYxmefdTaNCWa
 gcYXVcHmVoPuzmLbhzrZIFJNlH6iij6Sl05W9l2DRnYvq/vegn5mNA7MpYpmH26pSEbPrKm6OAM
 EYZ8j3eBGaRXo68vXlLnqN7Hqx3XvMuGvXtIHMKVVzF4x5T5RCLW7LLIQuE1QEXB1dMu7H7LwZk
 +j8dUGz6WaA8GNebFbLNjTlw1+BcXqe7W6WINY1tnF8OqBs7GZ6iWSBfTZ4OWmRuh/8Bb0LH+GV
 wvr4oB/EG2A3msipnvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501 phishscore=0
 impostorscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095741_646858_DD5EF395 
X-CRM114-Status: GOOD (  18.08  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Update the Kconfig and build infrastructure to include
SBI ecall handler for watchdog.

Implement ecall handler functionality to delegate the
ecall to SBI watchdog framework

Signed-off-by: Prajwal N <prajwal.n@oss.qualcomm.com>
---
 lib/sbi/Kconfig         |  4 +++
 lib/sbi/objects.mk      |  3 ++
 lib/sbi/sbi_ecall_wdt.c | 79 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 86 insertions(+)
 create mode 100644 lib/sbi/sbi_ecall_wdt.c

diff --git a/lib/sbi/Kconfig b/lib/sbi/Kconfig
index 24132eaa..6fd965d5 100644
--- a/lib/sbi/Kconfig
+++ b/lib/sbi/Kconfig
@@ -95,4 +95,8 @@ config SBI_ECALL_SSE
 config SBI_ECALL_MPXY
 	bool "MPXY extension"
 	default y
+
+config SBI_ECALL_WDT
+	bool "WDT extension"
+	default y
 endmenu
diff --git a/lib/sbi/objects.mk b/lib/sbi/objects.mk
index 28f1adfe..806bfa24 100644
--- a/lib/sbi/objects.mk
+++ b/lib/sbi/objects.mk
@@ -46,6 +46,9 @@ libsbi-objs-$(CONFIG_SBI_ECALL_DBCN) += sbi_ecall_dbcn.o
 carray-sbi_ecall_exts-$(CONFIG_SBI_ECALL_CPPC) += ecall_cppc
 libsbi-objs-$(CONFIG_SBI_ECALL_CPPC) += sbi_ecall_cppc.o
 
+carray-sbi_ecall_exts-$(CONFIG_SBI_ECALL_WDT) += ecall_wdt
+libsbi-objs-$(CONFIG_SBI_ECALL_WDT) += sbi_ecall_wdt.o
+
 carray-sbi_ecall_exts-$(CONFIG_SBI_ECALL_FWFT) += ecall_fwft
 libsbi-objs-$(CONFIG_SBI_ECALL_FWFT) += sbi_ecall_fwft.o
 
diff --git a/lib/sbi/sbi_ecall_wdt.c b/lib/sbi/sbi_ecall_wdt.c
new file mode 100644
index 00000000..81b3e174
--- /dev/null
+++ b/lib/sbi/sbi_ecall_wdt.c
@@ -0,0 +1,79 @@
+/*
+ * SPDX-License-Identifier: BSD-2-Clause
+ *
+ * Copyright (c) 2026 Qualcomm Inc.
+ *
+ * Authors:
+ *   Prajwal N <prajwal.n@oss.qualcomm.com>
+ */
+
+#include <sbi/sbi_ecall.h>
+#include <sbi/sbi_ecall_interface.h>
+#include <sbi/sbi_error.h>
+#include <sbi/sbi_trap.h>
+#include <sbi/sbi_wdt.h>
+
+/**
+ * OpenSBI watchdog ecall handler
+ * @param extid OpenSBI extension ID
+ * @param funcid OpenSBI function ID corresponding to the extension ID
+ * @param regs Trap registers for arguments
+ * @param out Carry the return value
+ * @return integer error value
+ */
+static int sbi_ecall_wdt_handler(unsigned long extid, unsigned long funcid,
+			                        struct sbi_trap_regs *regs,
+	                                struct sbi_ecall_return *out)
+{
+	int ret;
+	u32 attribute_value = 0;
+	ret = SBI_ERR_FAILED;
+
+	switch (funcid) {
+	case SBI_EXT_WATCHDOG_READ_ATTRIBUTE:
+		ret = sbi_watchdog_read_attribute(regs->a0, &attribute_value);
+		out->value = attribute_value;
+		break;
+
+	case SBI_EXT_WATCHDOG_WRITE_ATTRIBUTE:
+		ret = sbi_watchdog_write_attribute(regs->a0, regs->a1);
+		break;
+
+	case SBI_EXT_WATCHDOG_WRITE_NOTIF_MSI_MESSAGE:
+		ret = sbi_watchdog_write_notif_msi_message(regs->a0, regs->a1, regs->a2);
+		break;
+
+	case SBI_EXT_WATCHDOG_START:
+		ret = sbi_watchdog_start();
+		break;
+
+	case SBI_EXT_WATCHDOG_STOP:
+		ret = sbi_watchdog_stop();
+		break;
+
+	case SBI_EXT_WATCHDOG_PAT:
+		ret = sbi_watchdog_pat();
+		break;
+
+	default:
+		break;
+	}
+
+	return ret;
+}
+
+struct sbi_ecall_extension ecall_wdt;
+
+static int sbi_ecall_wdt_register_extensions(void)
+{
+	return sbi_ecall_register_extension(&ecall_wdt);
+}
+
+struct sbi_ecall_extension ecall_wdt = {
+	.name                   = "sbi-wdt",
+	.extid_start            = SBI_EXT_WDT,
+	.extid_end              = SBI_EXT_WDT,
+	.experimental           = true,
+	.register_extensions    = sbi_ecall_wdt_register_extensions,
+	.handle                 = sbi_ecall_wdt_handler,
+};
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
