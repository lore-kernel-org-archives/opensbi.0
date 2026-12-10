Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79267606A31A
	for <opensbi@archiver.kernel.org>; Thu, 10 Dec 2026 17:57:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q/K8qcak;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QOZiXncp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mi349CtZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=DK7aphb7d46bo7K4x9DnCUG7+/TEdwBNZaOxiZn3sqo=; b=Q/K8qcakyfm4EB4MLc7/skNnH3
	jEZgwX7TKsJDdHzTV0zfbX6PbDmdw5yG6+T5u0yxBWGbr29hm8XCckLhTwbZT87dAf7qllog2skFD
	XrJCNp2qhU6ycWMCJfjNXV3QXuD5vVSbH5PGR1kHxtQRW89NGNFMGZ3+9YDuUnyGgYKdLHPuMfUFR
	xSx0ONROKGOcwWOC8EN+e2PMCs+TcQS9LPkvSRA69TcVH790WMG44Ji69U+umMJcadwXsEwyhhrFm
	/bs5gqLdj/Oj1fsRLcWusJr9I2Y1o0uOutjGY9jOZNadRNPvXY1qeLOAS0UG8uo3wbNOtrU6nomyW
	ePu9BqWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOd-0000000GCCD-3rOm;
	Thu, 10 Dec 2026 17:57:35 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbiOa-0000000GCAm-3qkD
	for opensbi@lists.infradead.org;
	Thu, 10 Dec 2026 17:57:33 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADVEEm1284907
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=YrQiWGAjwaX
	96rfPUtJXRX9iYCOfcMUgjQ6y0NinGcU=; b=QOZiXncp4O89s+fS6SDC8rfa2Kl
	8peH97rmjUAvDLaDWMR/5VDTdsanYFcryAJcVdzrE+nLpVtbL3iOg68/rcQ3lCjh
	3381lznmpawcV2/myj22qtrCY/W7o1L81roGpomrYrSN0oloNrJVFK9a+DzN2ieR
	BMouCyrf8IjI7WyBUXDIEzxGNI1PiYeA40Zt/VNrFIEF0K8cqxHqM27PFK2TvgQa
	L3N1uL6Y/e3t9zwQseT/tDBJDSjXTqFkZFjewlDXpa2Cji0MktdvtDJEkYK/FLmc
	yUaP4TCLKldasGy95jiknbPBSCep8bW8W1nUrqQwdDsJW0ooaL2lvDpe7Fw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw169fyd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 17:57:32 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386c3309469so3885229eec.0
        for <opensbi@lists.infradead.org>; Thu, 10 Dec 2026 09:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796925452; x=1797530252; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YrQiWGAjwaX96rfPUtJXRX9iYCOfcMUgjQ6y0NinGcU=;
        b=Mi349CtZEcuI8MPiY8dSym07myjomGnMO3jBaJrI8NBKzioefLzYlrQEkRoHrYxSEf
         iaw4Pv0w3OUnlY8zuB1yTB8Gy+fcTFFAY54kuChCj00pv+v9laT2FHB3akHJ4EsnFJlX
         1SbJpk9jBIHJd5OZtkTXM5R7KA28pbeHFZXVn/JbjfIAT8fdvI4dMWediP4X+yui5C8k
         wkV1w/v9pRKnoOIyUiawYBKAvRmkYxe2pUr86JRq2Tia6RMVexIqYNplfw5Evb+Y46fX
         PYT5bctC0lGScPvYen4ikL0G+In6ODtLDFVUSOoLhQzYYjyOdVkp/kyBYmlWnaA5s1na
         T5kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796925452; x=1797530252;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YrQiWGAjwaX96rfPUtJXRX9iYCOfcMUgjQ6y0NinGcU=;
        b=r7hlH6l6K7WcTDKcriu8ooXQHMaltloc97qpjRZj1nPDEnk7ZhBqOla5mxW9FstfUt
         yFmxWBb6YkBYC98y8gRCGPFktupE/fxaAexh6YdbAaP9ZJi5dFdOxb7FAKmQn1wI0zkM
         jatbv1VTf19/yAV52gT4TabrggDHJePI9f8HUlCYechc48koUvOHArx3jMUN1YAuT5WP
         UPU7yx2XHtv+yynh8nmBwIzvfysFMxSVcdNeAKEdKHAwTdc29ZqOiAhb1zhpx4twF5uB
         3fqrF8ixDY9M/vn0BYuxVG/7dGRnrKX/rjOwjGgwKiws3358LQyOGv4JuLqWAt2gWnIf
         7ybQ==
X-Gm-Message-State: APuU4Z+nWuSFscbl12IG+CGqxzJDoQRzSAYZNyJuF9j1s8AXPyeLUjVd
	6nlWGeKUNUTMdHGM6xhaILaujEoqOjoX3GnM5CZzIwE2zQvVJl9UbA5TbptImLv2U0C1KezVOz1
	EGf8QHgFS/J7y/tO8sqB+B6vPs2LyD0aoqlS+wZFlD4P6Yt1rtEm8iYkoz1cVgYt/kw==
X-Gm-Gg: AZFdTZd/dZUc/6IYXr3IsjOyjDx794l4rOULhKQRomo0g40F5vkZznu9noPfWp6erxn
	SHhXvDuNHJ8kOdKmUBA7ez6/odi3Wyw/Kt5NieXlplt3jEa8Vm9k+lZtsTbD7HDtj1pcpKjW5Pm
	khezctwr9n55ANYJZu9bkYEMjE8ZX4YhxWAnm3TQ+BNzMWxtc6yWq5LonqnmFuORb+8VlDQHvJQ
	7XxQyJp9OdR7xHSTZPNQjieMHMcqpcjHCWQjT9SeBtD3ZliIyXgyH7ys3GK7HjgUeOwUTHPzpsk
	ZvLrwA+E8H/oo7GtATpKn4LjzfTJHBR7qVqy0fMvBvnAy7923Ur8BBztyGMaXdRGq5QdSyFymBV
	fU1yUCV7t+26x388hEVplpI5ZOODuBwRNuLegowvD0MlxkWCKPZmRyA44DFWMfBgS+LzWqChz6c
	5bjY66UXEpfGXZVBUapj38UNvZWOxjR0p85Iwy3qk2yRo2JEoD2SzyJgCjTkId
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr272016c88.10.1796925451527;
        Thu, 10 Dec 2026 09:57:31 -0800 (PST)
X-Received: by 2002:a05:7023:c9c3:10b0:156:6676:d0e2 with SMTP id a92af1059eb24-1b614dadcb4mr271982c88.10.1796925450727;
        Thu, 10 Dec 2026 09:57:30 -0800 (PST)
Received: from hu-prajn-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b61570253csm101588c88.7.2026.12.10.09.57.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:57:30 -0800 (PST)
From: Prajwal N <prajwal.n@oss.qualcomm.com>
To: anup@brainfault.org
Cc: opensbi@lists.infradead.org, prajwal.n.oss@gmail.com,
        anup.patel@oss.qualcomm.com, Prajwal N <prajwal.n@oss.qualcomm.com>
Subject: [PATCH v2 2/4] include: sbi: Add SBI watchdog extension definitions
Date: Thu, 10 Dec 2026 23:27:11 +0530
Message-ID: <20261210175713.2777590-3-prajwal.n@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
References: <20261210175713.2777590-1-prajwal.n@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX/Fus/Puoe8NX
 L7JRl7+Za+MEWTI6DPKX4Aogd2xCtwLjWYTczRHN3M2DQH2ddinlVl52uo7lNHVeFQBeL2o1xDB
 VDudVbjOAHg0QGh4nKnDbpx+zJV9htQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3MSBTYWx0ZWRfX7/+bXPPHmQ4G
 JcXfSitwCtIOZzthbI89INtm8SYXtb3z2BUk5Hmo5FVfEKJ/aGiUQV3uB98e2P7P3uosvDzMABD
 g3ZTvTOP+YSUg2YVUpJzqsrHxCyrW+DqEj3m+H4VqbC9D3Hsdk48Jg7t2zN3u05G47S+OWvzXb5
 +CH0gH/qSzn3Fb7k9e09mqZudTo9U2Rq4qLPRZwikhn1aMGh59GXFa2Rz+zmLDntmi3iO9iseiR
 xDqKS44kn7KTFlqHUDv2fnm/sZ/0lxvvHWyuEm5wblukPtl6lV5panx0cUtzTsQXYti5SnM1tdw
 OqaTF3iGyDQ5e42C6EJacMKWi+vbWDzAR6R/fFmOlw+gLKn4yK84neog8AZMM08TIZ4Kwsvkmnr
 myPvMOv6MpfA8M994w0ZVhuFRks3saqWX5MKESb6rF1tZa629n0qVXwzlJiMIGDAcFwKVb9ly4G
 L9itO11p+wjY5bHZqHA==
X-Authority-Analysis: v=2.4 cv=bNqDs/+Z c=1 sm=1 tr=0 ts=6b1ae80c cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=k1SuS2GwAr6InA9BYjUA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: 9V3EbWeQhcSOGbo4c2JHQNuEAKEmqHeH
X-Proofpoint-ORIG-GUID: 9V3EbWeQhcSOGbo4c2JHQNuEAKEmqHeH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 malwarescore=0 clxscore=1015
 lowpriorityscore=0 spamscore=0 bulkscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100071
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_095732_968411_7A5A919E 
X-CRM114-Status: GOOD (  10.82  )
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

Add the SBI watchdog extension ID and function IDs
for supported operations, including start, stop, pat,
and attribute read and write.

Define the attribute IDs exposed by the SBI watchdog
extension, including watchdog capabilities such as
MSI support and configurable watchdog parameters.

Signed-off-by: Prajwal N <prajwal.n@oss.qualcomm.com>
---
 include/sbi/sbi_ecall_interface.h | 33 +++++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)

diff --git a/include/sbi/sbi_ecall_interface.h b/include/sbi/sbi_ecall_interface.h
index fd4e77ca..338395fb 100644
--- a/include/sbi/sbi_ecall_interface.h
+++ b/include/sbi/sbi_ecall_interface.h
@@ -38,6 +38,7 @@
 #define SBI_EXT_SSE				0x535345
 #define SBI_EXT_FWFT				0x46574654
 #define SBI_EXT_MPXY				0x4D505859
+#define SBI_EXT_WDT				0x574454
 
 /* SBI function IDs for BASE extension*/
 #define SBI_EXT_BASE_GET_SPEC_VERSION		0x0
@@ -492,6 +493,38 @@ enum sbi_sse_state {
 #define SBI_MPXY_NOTIF_HDR_LOST_OFFSET		0x08
 #define SBI_MPXY_NOTIF_HDR_RESERVED_OFFSET	0x0C
 
+/* SBI function IDs for WDT extension */
+#define SBI_EXT_WATCHDOG_READ_ATTRIBUTE			0x0
+#define SBI_EXT_WATCHDOG_WRITE_ATTRIBUTE		0x1
+#define SBI_EXT_WATCHDOG_WRITE_NOTIF_MSI_MESSAGE	0x2
+#define SBI_EXT_WATCHDOG_START				0x3
+#define SBI_EXT_WATCHDOG_STOP				0x4
+#define SBI_EXT_WATCHDOG_PAT				0x5
+
+/* SBI WDT Attributes. */
+enum sbi_wdt_attr_id {
+	/* MSI and SSE capability flags */
+	SBI_WDT_CAPABILITY		= 0x00000000,
+	/* Watchdog state */
+	SBI_WDT_STATE			= 0x00000001,
+	/* Minimum watchdog timeout supported in us */
+	SBI_WDT_MIN_PERIOD		= 0x00000002,
+	/* Watchdog timeout period in us */
+	SBI_WDT_PERIOD			= 0x00000003,
+	/* Time left until watchdog expiry in us */
+	SBI_WDT_TIME_LEFT		= 0x00000004,
+	/* Watchdog pretimeout in us */
+	SBI_WDT_NOTIF_TIME		= 0x00000005,
+	/* MSI target address low 32-bit */
+	SBI_WDT_NOTIF_MSI_ADDR_LOW	= 0x00000006,
+	/* MSI target address high 32-bit */
+	SBI_WDT_NOTIF_MSI_ADDR_HIGH	= 0x00000007,
+	/* MSI data */
+	SBI_WDT_NOTIF_MSI_DATA		= 0x00000008,
+	SBI_WDT_ATTR_MAX		= 0x00000009,
+	SBI_WDT_ATTR_RESERVED_MAX	= 0xFFFFFFFF
+};
+
 /* SBI base specification related macros */
 #define SBI_SPEC_VERSION_MAJOR_OFFSET		24
 #define SBI_SPEC_VERSION_MAJOR_MASK		0x7f
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
