Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80787606A31F
	for <opensbi@archiver.kernel.org>; Wed, 30 Dec 2026 07:39:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QInjauSc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=J4cJAAZF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DfNHxvJi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=YmSKTG1OHwpNQLmI0tSl75O9CGW2KtNn63sGopPaRPQ=; b=QInjauScNAQjRU+qPj2wqN4f2l
	tUIR4j4slECIlBpNYw1agyRk9i3mYmz20SEd/0YZ2Wgcpq4xcFL21I8+B8B76s4f9rt5TA1uFwvts
	q6PQCu6pULD++22Wb2hI5CNBSlzv2JSMaBPkTIRB+ex7dryVi8Uanxn7Ygut9BNpPUhTTtQYXyrrC
	3PiaJ9FlIQQEdUxkZB5Cz86LGq3prPjFjmT8BlkDyZmLMaaxaVN0UMVBcPpmXffvQprz8Pp/3zZ5o
	v3Hlyc2yZa/GjDCltyNMqdAolhj9VGgafJOReHo0bNr6KwsREYCJcUm7usKAnEQLDdM//eOddhiA+
	2q+CqMjw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioGx-000000059vL-1rhF;
	Wed, 30 Dec 2026 07:38:59 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xioGv-000000059uz-0ypv
	for opensbi@lists.infradead.org;
	Wed, 30 Dec 2026 07:38:58 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a8GU1467704
	for <opensbi@lists.infradead.org>; Wed, 30 Dec 2026 07:38:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=LVy7w0hzNq1S/9FB5BW2dORQPvsJ8ZWRNoX
	L9lwRZAg=; b=J4cJAAZF8e4E0yUXkJZbRGD2lRkWbdD1McJ6vMDN17uTtMveVNe
	HRqEwyVEtSISVCUUro28fX7Ackdn7BDQdFDBC3GGkTGU+LoE1wi1pJGOBAnEnYTn
	o9XarRKratrbGN6QBE2zDJpnqGCK3GIdmXZJ7uxlE8cv3T2VB3haFoPZThnkRBF6
	D03XkcyExDSmiYbxQQErf+vXNyI4dHZSbKRa0kXLGDLKjqZbY5puswC2+MBvVFi1
	uAvnXZwZhnFsqkGejpCAxBW8gEw17yBktjldywngpx7f330mrF+ZcdgPG+K1trkv
	HL/OlajVJuw6BRgtJoKAvUHdNp4k8QxNdRA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40uu2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Wed, 30 Dec 2026 07:38:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f250928625so6872465b3a.0
        for <opensbi@lists.infradead.org>; Tue, 29 Dec 2026 23:38:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798616334; x=1799221134; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LVy7w0hzNq1S/9FB5BW2dORQPvsJ8ZWRNoXL9lwRZAg=;
        b=DfNHxvJiKElMxicTElr18iiefMtPvGXSZH8GN4QiC5dF4rak944m1INQTbaLz6PReV
         2OZ65JU62fOuFvV37ZPtOWtOreSp0PIDlLevsZzfh8xNfjchBgXEZ0c9L9AxeHubhKlU
         qcxjDMmVbl/eh74HaMDNCA1QQFfEu3Bpj53LoFggwElBl5XJX33Bfq7vJyJT47UyabOb
         /lhbdaEzQQShsQm2INl3ql3OoOERSsHj95z3vLWyTJ+nWxtwdO/ezjvVjBtMgAtCH6Fa
         MlEJQdSCrzwIIajWckvEAKDsKK7Om3W8G63M0eNScVE3N2AMkYmppuX2g7AA3DSSAgTY
         ZuVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798616334; x=1799221134;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LVy7w0hzNq1S/9FB5BW2dORQPvsJ8ZWRNoXL9lwRZAg=;
        b=ClhZU0Y1jdfSZQOBltqXv0oLaVW3WzCQ8Jt3K71LjS45YoK6apJJ3u5UBur4RELBJF
         rTtMQpbEsE4RZ9chcWodItbpY0tp7aE89IfAOY81CW2iZ61CtYh94zs27SDYf4RaSgFB
         3AnkrXt+FlB2FP51QsgP027b2VBjAfRixe4Mgt4YTJCNDbitFPOGXOxXGmRCvIHptIri
         K7ScRXn3suNgpGlvHiff1a7mCk7QhDtwW4+u8Yuoyp1npHCu0nrQMka2e1Hct30JCq92
         CZzznEWEDw9+pRaT3+0tCKRuR9id8rqp3dUSHfbt6oOt673CgtJaC0QZoFnzDeeUn1AJ
         vabg==
X-Gm-Message-State: AB4q+uFOzYFTkfIdJ0HPAw8ZilQj9TQzvsfLz+xYXfM8iEPxx0/Z62+M
	uX4McesvJj/IEEPQJoTQrYtd/EKDDjvHpmldt+iXXVF2Nrt+Fr7bKLFsTGJcm2irCIHDEwK77Np
	PqccbAyFfUs78N91WAAadBSMl1UKIp96P3UJohuzi+DHAbZcAHM5BLb0X1n4y6GkKaxE2USupeQ
	==
X-Gm-Gg: AZFdTZdtHQdTOglaAoed7hhR3yziQ2e5c+IwCcwA9Gs4LmoQu3P5r7MFzQrmchTSDtk
	NKpxYRY7wqPAwiR31sEMcp6qvPpnD+MAiDZ5YFL0k73WZr1D+NJYj71mJhO+/cEvrbZ1RyHUxt+
	jrNcfM7NIImqAAiCFfdsqW66t9iBSEHIJDMrVpIlaElqbeWyTaJgEoseQJLRxA0iaL0McpZR8od
	76uCDy4agg/miqt8gCc/Gg8xLNEXEdZqvSvOQHQoSaZ1l6iIAwzXn0BTnGekNo/4Ho1e+wtS2bU
	KabeT3mhGA/ooUbLl2AppKbD+IRGw1+YlE6pLw5zxZKEueCXJdw42WLqWZXvVcQIdKXeZweZbNi
	OmCmq5fXwnOISjBztgH6YGjq03zHFO1zYEZMVEZwsypnY9ERzT/PqVd67ocESr31drKYwCnzizZ
	NdhWrneQWbFf3jQNoNIrWWeKud4bTT5b89+UZKcp6VLsE65RCdxqh60VuYOQlGkV2bX6owjCxWF
	EHGjCo=
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8f274da3718mr20115468b3a.17.1798616334211;
        Tue, 29 Dec 2026 23:38:54 -0800 (PST)
X-Received: by 2002:a05:6a00:2c86:b0:8e2:4cf:d44c with SMTP id d2e1a72fcca58-8f274da3718mr20115453b3a.17.1798616333766;
        Tue, 29 Dec 2026 23:38:53 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623bcfasm24019682b3a.18.2026.12.29.23.38.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:38:53 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH] lib: mpxy: Fix the mpxy timeout attributes unit
Date: Wed, 30 Dec 2026 13:08:46 +0530
Message-ID: <20261230073846.3160259-1-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX8VTtMF1yFfbY
 SvSh7xlp5zLTaOCgzsZgdQsGQudnyJCJnD3NWQXPj7OD3rgCgGCgTUqlbMZ+Y6a2bQ/hYOoF5wd
 WJ35a6hILCGH1hPrp3TtoLaumqupBT7amPjQERqFuQhtGcPNWlUXd0YILmjVpyXbqzzHyYD7j85
 wtSOogtnQaR6Brt5qfyWyAEBClqGl26T6YRkcc9HNzC6cd6AzqzEbrnjNu858gBCDzynvzBeKqz
 IVsg3Whho9uSnKYskKerdjamGo2r6jHPUBIhvPexM2IIFJraUrH719mLTsBEJAkX74y5M6P+WAi
 vGpfg9rjWA5FbJPNkzj2xNyhHmYtwRSGNzfyRPofYjmG7QOmciIjN6PfNNskQga6Qk2BWO1qJQd
 +AkDqtGp4fYwMMyGetMpv9WOPxrar+NOCMg8tgmSe0iokUTjjgEgxyw/ZzaSsIl8EtsL7TwT+vi
 FyGpBqBVxKKfMitTkgQ==
X-Proofpoint-ORIG-GUID: 3utiZk0xeXRi72gRGclv6NomrCp5fbuE
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34b50f cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=eg3pw4guCeLyxpHAFl8A:9 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX+QmgLthVLnTB
 hGa2MJL3F38R+YJ6Usd9WxBaBDdW2SzHmqFbg2n30Jv/p+4GUn4bryhEL/64cuLwRQPY3Mabwsu
 KEccjkRalhMpuiMdcjzv2t0bUqxR5ug=
X-Proofpoint-GUID: 3utiZk0xeXRi72gRGclv6NomrCp5fbuE
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_233857_417958_45AE9D0B 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The mpxy channel attributes msg_send_timeout and
msg_completion_timeout are in microseconds as per the
SBI spec. But the MPXY RPMI driver sets these values in
milliseconds which is incorrect.

Convert the timeout values in milliseconds to microseconds
before setting them as MPXY channel attributes.

Fixes: c5a8b15e398a ("lib: utils/mpxy: Add RPMI client driver for MPXY")
Signed-off-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
---
 lib/utils/mpxy/fdt_mpxy_rpmi.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/lib/utils/mpxy/fdt_mpxy_rpmi.c b/lib/utils/mpxy/fdt_mpxy_rpmi.c
index 7ee130b4a3de..6a96eab8ede1 100644
--- a/lib/utils/mpxy/fdt_mpxy_rpmi.c
+++ b/lib/utils/mpxy/fdt_mpxy_rpmi.c
@@ -357,11 +357,11 @@ static int __mpxy_rpmi_init(const struct mpxy_rpmi_data *data,
 	 */
 	rmb->channel.attrs.msg_data_maxlen = max_data_len;
 	/*
-	 * RPMI message send timeout(milliseconds)
+	 * RPMI message send timeout(MPXY attribute in microseconds)
 	 * same for all service groups
 	 */
-	rmb->channel.attrs.msg_send_timeout = tx_tout;
-	rmb->channel.attrs.msg_completion_timeout = tx_tout + rx_tout;
+	rmb->channel.attrs.msg_send_timeout = tx_tout * 1000;
+	rmb->channel.attrs.msg_completion_timeout = (tx_tout + rx_tout) * 1000;
 
 	/* RPMI service group attributes */
 	rmb->msgprot_attrs.servicegrp_id = data->servicegrp_id;
-- 
2.53.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
