Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E73606A323
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 16:28:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JUZQBL/9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cBEyJZ03;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gVZUskze
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nRCeruyZTvYuM3S5YB/iM7nuYjqu4sVufyQqpoIZS9w=; b=JUZQBL/9SGSJHSjrVIFjpYDQU2
	UFbC1Y7r3IdNrzEXcmAwS8GDnlMr6dODmoe00MOozXKoOkC1Dxa24VPPSaIgKs/ZNDlkNyJYwIBlI
	nceDgGDc54QLploJovSe0OIkYs/pU0W/QnLStS/kSwMlZ26+PLxdOLUhgosOH7D9SuB8AZTaVXKpd
	CPNCgo30ec1qJeNpcoKFT7W3Vg+O+aKb/G+hDCofBm1v1wlY9oqhU6YyvSLbf1PHWjxjZUeTwq4aI
	fJM9GhFa0biwxGKFT3KAuEwJfDz1+3KCtLfgXGHTxg7zfjP73jQDAiYKhRNikjG2UwZSlI6Ph0uZ2
	RaRhu3PA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKo-0000000HNPK-0KkH;
	Thu, 17 Dec 2026 16:28:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKl-0000000HNOH-46cF
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 16:28:01 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFcceR2944997
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:27:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/mnoA8UQWAV
	ndj45xo2jXGobIubrWdD1hF12ZmzkSf0=; b=cBEyJZ03wHPTvcRU+7LEik9mYZd
	0wBaCeX2346i6V1Qe3QJErYgVoIAXFLfJm/r0F069vmDtayPtj2W4/JaJaSU4V9A
	y8g+w4/owtg8Q5/V+pGkqag27NJQWgSW+1XU7pCphnvBejiQJjlOWxEb32VuWN8t
	vBbPiofl27fmgJLpRcz+T6kGUAHBBVoj20L2CXPdq32eFYkMHNY0NDXXSHW0N8Mo
	yadHpaLODinsQHj9Bi17NQ9SL3aAZBkuw5nkjxN4iK3qHNhr9NRq3H4xGtx7RaSI
	ohkUMKJ8iJeiXn09z/N0mH1gdo89GTY6a6+4TTMh76UhTKkZ6URE6UHd/hQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51ckjt8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:27:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4b76a2b95so1229299a91.1
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 08:27:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524879; x=1798129679; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/mnoA8UQWAVndj45xo2jXGobIubrWdD1hF12ZmzkSf0=;
        b=gVZUskzefToofjGKFsBwIf8pjy//UwX3C9oV7yUt/Kob6lDmE4e9UMnZ2VptElpSay
         6G5qPgWe0Za8sS0ubkWMT0tlP9+PYhBz1juxv3DAafgEsSnrojdUb0SMEtFd1rChbQ8Q
         J5tpnN4e07Hr/ngvBKMGnDgwK0FwN4dDPa/iSB3s96ycPFsaCsCxPQ5PO2Aqi8U877+c
         9qgXQPc0T+p1cTSV0W2yA5qxL17N58uKGbdHoIHJiL/O4Ok1Ke/9lzMl+WDX55TzbP+a
         6aBFbLbS/8UR126vVFSFnRYL+FH4L4psGhFGjDY4sBm+X4fXez2Xbgr7QRa5Tm9uPAo8
         FmOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524879; x=1798129679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/mnoA8UQWAVndj45xo2jXGobIubrWdD1hF12ZmzkSf0=;
        b=T8NQMhvMNv/0Mud6/p53wtkOcyNm89UvlwPFpMaD0c7Zk5E8YDHChU5i6tZzh1yLSl
         KdA9TWLf3fwi9HFGlY2ytCaD8ADauABrPe/LvkByRiB3VBPeV40TwkymkSWAAFRc+QAj
         M4fzE/WPAzhuOK5+BomqT7+FZ5Jwqsc6ww/Mo64H+K5sk9yQhkiwe0IcQyOvkH9GjF8x
         ZVOk2u1QGKSDu9/+xjmH31bQlSKP1y7jhAFphXwV5XBfRmO4xBT6+ctPLRp7l7CiKBBN
         BM/qNc1+MLWANH0NLZYNZfL5l99diFTK2a5o+ZdslrK4QSdqgfA2wljHN+4np+xrHA5U
         LU0w==
X-Gm-Message-State: AB4q+uFrvm/tNsqAWGIJZLmF8Fl+zMml5gx5PQ4jWkdHm9V/3XVkqVV0
	PIhGJ/r9nG2Bn5lb1RvMCgkBS0ZHporuW3x5ewTc85G7xyuoOu0p7otAY3X+4ADsneiBQXFf9pg
	rvmkrG8jLyBQNPBCXbAG1h5ssTLKtK8Lo4PJQYKuTv13lS1jPNghDWJLeumFSRJbw6Qfm5yvRtg
	==
X-Gm-Gg: AZFdTZd7KSAtmL2W6EXalnd5PuFlLbndwQA+j1m0j3exMcNtLP1pfx3CV9djIK2FLt5
	0GrCs/rXjIT0udMA5UJvn0L1SKaseBXPEYnjjryyVqJgvwc2fgeLAr7MIkytSAL1TziSSrZd239
	xvX/8wq176c9ngsjWtyQrGNdxiW97p11zPFQT9gPpp2aoHYmE5jJiTjOR4Vd2V8OgW269Asm3VF
	sgaIFFca+0q6r6KWWKPeQFGvBKRY+syRg28Hq/zyHUc8WwJk48aA0hjGJW6tbJMcer2ULM/OtJ9
	nPk6wJBHBtj2Hqb2Co9RI1C6NX3tKq6a+3K8O3wuPkxLlktInZMvvEZVpfA8lyaP+m4j3sQAuVl
	+0a5+wn+sSLLii8boDOhu4APxHA0bwPSEuZD4xees3303lbkFltx0LofetW4On3fxuP7iQmvOVd
	u2mzLuQ2CSymBPcPOH+NZrsx4J9gXJbNOoBv2KADKLN7EODKIED6dn7hjZutV/Y4k2SxC1qLgm3
	Icb35zZ
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id 98e67ed59e1d1-3b96ff96affmr1626348a91.30.1797524878838;
        Thu, 17 Dec 2026 08:27:58 -0800 (PST)
X-Received: by 2002:a17:90b:278f:b0:3b9:5c8d:25a8 with SMTP id 98e67ed59e1d1-3b96ff96affmr1626329a91.30.1797524878294;
        Thu, 17 Dec 2026 08:27:58 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm4515391a91.3.2026.12.17.08.27.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:57 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH v2 2/3] lib: sbi: evaluate fault_only_first once in vector load emulator
Date: Thu, 17 Dec 2026 21:57:48 +0530
Message-ID: <20261217162749.1391158-2-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
References: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX+xzdwIUmfat+
 MCCTJPVLDvrdDXzRdn2/dB4s7v4RzznPy1vcDi60PhO/zWWCu2xdWkdfvKIqPhIOp26DJcl6JLO
 OsVkAgXqn/5peS0G9jP89ofiJPgWWfM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX5IEeprS2wNNe
 54pf5+8xI73NyJcFLLLL/sp6+fUry/OXjdEOd3qf4kHGbjDr2gynUCJpnl5FtKX+lYKFowUv2yp
 P+R0uZ8AQCdmdOek+c2Kk0/GU4/frHHIBhoC+7GuPmf/bAaRfQulJB8Lf5EzQCKpQr5ajKL/E3x
 RfaMYt0rkt1kgGHo5JsMp9VJLlfcyFCQu2esXnc0eInEWY2y5TTXvGEBLbjsMmu5DV9NPaEuucV
 YV1M03BHYLjs1L5ttP/xcYmMxVzUUTGJyCiSA8UIgrcfThPt4E6tKsg1oLUWQQMx1+6gXE+AitO
 c+DU8aXMJIIeAYe13Tno/afapT8Didndv0QWzPEvWdTsd3ERIIUj8E9eVvK91lTzER0Z6KSydtu
 y/GMzQZ+/UXY3zy3PRTFUvHkJ5juQr02pPp8sBkIIAEjdQHdIUnRrZMnZVrkyACtPGtufcmnxy3
 Zopg72IyyWCzN2zIoGw==
X-Proofpoint-ORIG-GUID: X6FTdHoA2euAsZxKH8R2SOz__sAbZaeZ
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b240d8f cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=fOmH_3nM0TPMt1Af74kA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: X6FTdHoA2euAsZxKH8R2SOz__sAbZaeZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082800_022294_7463CD54 
X-CRM114-Status: GOOD (  13.79  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The sbi_misaligned_v_ld_emulator calls
IS_FAULT_ONLY_FIRST_LOAD(insn) for the fault instruction
which is always the rvalue and never mofified by the function.
This function when built with LLVM=1 and -Og causes stack frame
to exceed the limit of 1024.

error: stack frame size (1136) exceeds limit (1024) in
      'sbi_misaligned_v_ld_emulator' [-Werror,-Wframe-larger-than]
int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)

Evaluate this macro once to reduce the stack frame size.

Fixes: da354fef96d8 ("Makefile: Enable warnings for excessive stack usage")
Signed-off-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
---
 lib/sbi/sbi_trap_v_ldst.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/lib/sbi/sbi_trap_v_ldst.c b/lib/sbi/sbi_trap_v_ldst.c
index 9f1c312a..c0e72803 100644
--- a/lib/sbi/sbi_trap_v_ldst.c
+++ b/lib/sbi/sbi_trap_v_ldst.c
@@ -185,8 +185,9 @@ int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)
 	ulong nf = GET_NF(insn);
 	ulong vemul = GET_VEMUL(vlmul, view, vsew);
 	ulong emul = GET_EMUL(vemul);
+	bool is_fault_firstload = IS_FAULT_ONLY_FIRST_LOAD(insn);
 
-	if (IS_UNIT_STRIDE_LOAD(insn) || IS_FAULT_ONLY_FIRST_LOAD(insn)) {
+	if (IS_UNIT_STRIDE_LOAD(insn) || is_fault_firstload) {
 		stride = nf * len;
 	} else if (IS_WHOLE_REG_LOAD(insn)) {
 		vl = (nf * vlenb) >> view;
@@ -241,7 +242,7 @@ int sbi_misaligned_v_ld_emulator(ulong insn, struct sbi_trap_context *tcntx)
 			if (!uptrap.cause)
 				continue;
 
-			if (IS_FAULT_ONLY_FIRST_LOAD(insn) && vstart != 0) {
+			if (is_fault_firstload && vstart != 0) {
 				vl = vstart;
 				goto done;
 			}
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
