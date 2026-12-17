Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFBC606A31D
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 16:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I7cM8aVs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z8dKDlS1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vc9DQMZe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PbQNv3391/sqCzknvHmZ1ELjBeKnjKuS2uCAazPmGCg=; b=I7cM8aVsm+SnnykCB/1oYDW04u
	isWnYwG/23OYQxwEqZMiDBbQMirBRpr26jYv2ZkfJ7fkvJmW4jPFSiLwaPFRLwFPKM9GvdbKEkAvj
	VpQTrw52o6aon9Q9dqz27AGMeZOWSBJaKX5Gcct9aOMb2BAr0AVKFGKJH2stgICbx8aTc1DuU6Fgm
	ElhPCl3Xg5r/Llxhr6/p4U7Cwq6Vt4bqMg/b53x4tHBOtaC9gOiA/Dtj42UK2HZ7504uO3i/S8ov0
	ERS+rIJETmoWptOpdIb9kqk4t1BuQDedfgKn6zbArD13vVuY1jNaJFATDFlAEcLt4AEhPVTCOMbCp
	sm0vcCAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKr-0000000HNQv-1SLa;
	Thu, 17 Dec 2026 16:28:05 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKn-0000000HNP6-3t0r
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 16:28:04 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFconv2945487
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:28:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=iaebd1IWQWV
	jHa5FqQSiVVY04u+U4qn2prUnyhws5vA=; b=Z8dKDlS1vvCIwAbqvi4J6rKUTTR
	0GHDsClUWpctdntJASq6/y4LFw89vzv8KXwVgT8mlALJqY6MnoyHU1kIIjV4FPYg
	/UVg7o2rGvZ94vGSCE4DSM8rArdM2hB4M9Ks49+tU36Dj62W94wfOZ4REEPI+i3K
	J3O8FyeTJRDe0Gd0sel7CCQ+cyDIf1dx4WwuMZonjtnAVrAAxq7wFouTbvm/du6K
	kwmFMIEOBTf8XM/gPoBuWKDV6ebYUgx/3uXoNRh7UQ0a2uOaHehRtoIaPYOteppC
	gi9n1nz8FSCZoRkznh+bvYCMzsFjHqfwop1M6vimpCgqJ8uV0r1ZL1JRknQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51ckjta-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:28:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b44bcdb096so898082a91.2
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 08:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524881; x=1798129681; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iaebd1IWQWVjHa5FqQSiVVY04u+U4qn2prUnyhws5vA=;
        b=Vc9DQMZeGzeuP41nLk1l0HoZJibwFXm6pzy4KF6FJpJIX4gIZJqUNancnX6cPDrvjQ
         CVqValCmYd/yGA6phYtQh3e3vOIWFCrM6FgUoKDOHBCAnyryhfxI9nCOfgUdJzYPz2C5
         4NypHWhSs8sAB0DlfA/mXvQeUCgEc/NPAx7cwn5QQ/9KXaU0r84MjaN0jotviEgj+Bjp
         ww0PqDmCz4CYgO1wVdBq98uqKKG3yD6av5zPun4wUdyWEWGBN4d9a7Ibw0p4rnrXpQ4G
         WlAoFNKsMut2F7DrHBNppkEGKq42FUyLgIdHcVblXXunp3rnLMcOW+guhE7IjxuuT89B
         2Qdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524881; x=1798129681;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iaebd1IWQWVjHa5FqQSiVVY04u+U4qn2prUnyhws5vA=;
        b=Rm+rEb+0NU6Ld/CI8g7n0nzHmC4ufzGTjjjgaLpWvjRJ0HeX+3nMaaJPShZw1yytBA
         F1TbR6OkjCtE/YuFrSVWHIWNC1uyV1mZTVt4q0W7bNdbZxirVbYo9eK75cPZA+7E6hw5
         fcwy1L8ue9VWzn8fVpPGXtTzuUlSfSU+KLYneUORLeJUVDw6IxQnJN3H1bAraMTcDIDU
         ee5Zk5RJUTPPKZHhhEaA08eF6jBCFLkBq/xzv67W3CyiIroQZbFm9P4eOFVYbwbVt2sv
         ln0i7DzL0s2zSrafhhJXB14LaB0dF9Mh+fyGHJu4cu3wfGpQIe/Ra+xOol56CR9vXWrm
         6TgQ==
X-Gm-Message-State: AB4q+uFP4w3b94WXGqMUwB8VaEfkvdxPJqsiJcvziyMwhJAaEER7f7am
	WOyTFm+FA/zLmmL2OM2N8ibbsMuc8he5GvixknaApmq6ly6Z0LeFh3h6ipWe2awo+hE52fa13LS
	SNTcf8cBBbthhUsV46SF4jIdnUZB3TJnTTbtY7YJCU7wQZdD5ZGcYsmTjYKsKjG+DaXxCNgrWiQ
	==
X-Gm-Gg: AZFdTZfM1aurYXXlBdcEWnciY6mLL6GE2uBOVB5Pk0G66/ALxI8SxAm0UcMe3wMBNYK
	AvcVnazKpBvFOS8UdogKxfteN5jofUmY6ReQdwuEFTT10CKtbqvObSC8xQEc8dptMePSE8ghq4b
	IorLqOmOkCjNDS9iVgLpox5I93QwnTZzY162HDfSEaiiv9OeDksikQg+i9H3y6Qb0RTjkBSYZZQ
	CgFBPP9styz2w/2vJNQ7RiKTjVRk5gJE8whLy77RfmcPnKxVl2+XB6xggsBwQJ053W3NHFtqr2S
	LpBtrXC054YvBqJhLq1p7oL0RFiny8I2ukDJZ7SwM/+ye6DEGh7hierc8CTGi/0YGpT6CQytsBm
	TyVGucv3261AfsT0OrmdcSbr5N1l4njtVxQXwM9BBSIlkq449lPdFTUV6oA3kczkhvyWIM8Ps8c
	0siEoYF3hiZJnaCWKrRsoGlV7Uo1aYVffN4UV4st4Zd+EcnC4byXRvNiTFoYha1smlQ4RZKgoXz
	eLXS0IA
X-Received: by 2002:a17:90b:3881:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9701b0833mr2018009a91.49.1797524880771;
        Thu, 17 Dec 2026 08:28:00 -0800 (PST)
X-Received: by 2002:a17:90b:3881:b0:3b9:5c7c:d492 with SMTP id 98e67ed59e1d1-3b9701b0833mr2017990a91.49.1797524880209;
        Thu, 17 Dec 2026 08:28:00 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm4515391a91.3.2026.12.17.08.27.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:59 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH v2 3/3] Makefile: Use -Og instead of -O0 for DEBUG builds
Date: Thu, 17 Dec 2026 21:57:49 +0530
Message-ID: <20261217162749.1391158-3-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
References: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX71zVDANIFWzn
 RkpBsKmMFHWdba0mEHkF0UQY6DwIIiGivskXZkWHeQILBhWUdPq7223zYJa1Dwy4y43rsktZ4lG
 PbqSXeFh3t9COmZcqPWMbj3fwkRDSqI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX22qvfKvHQRa0
 L7vaSg1DGqJIifvGrB/dwbtnlRmZ/XhpgJ1TppIdbSiF09buH0pNlMch+NxSnTNg0hhGRrxw3fw
 3F5TW54vkvqt276k1TTUPIyRljQkmamg1qsdAbY9acWhnfjBu3kzttGO4dJ6ItJMwActnH+MnJ4
 bE4QQvIDCQtonI2Cvq9lSDhXSv7D4YC/z9EbvibY1g7jVCZyk5IbyB/eFmcgaoRHDAanXnzzJFH
 LAK73kQIZtSfy6DVTN510e+xhAfAfeqwtxFxJeBIMSFvh8Gwy5s0BM++UjGGliu/F1Ccw5GCykV
 HJr5eMyFdKtJVFeHEPxcbPKk3TyVx6OsrdaZLiMPm7xyTaLuRu+SfFIYz5pVpwRmTgZCoe3PvT8
 is6kc3ahVXUMa566f6iGNXyZJhwhaet2L+0LUR2zL2UGVr1i4ATDEoEXHIibXgb6LJgRJ2pSCr/
 gL3Q4cDl5/nUD2iz1aA==
X-Proofpoint-ORIG-GUID: Tbc-n3055UX_tGy9LikImPMF7G62YH_4
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b240d91 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=S8wk-zKo9VmG77lT6UwA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: Tbc-n3055UX_tGy9LikImPMF7G62YH_4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082801_968499_94F9164B 
X-CRM114-Status: GOOD (  13.82  )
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

Due to the limit on the stack frame size of 1024, the
-O0 optimization level causes stack frames for few functions
to exceed this limit causing build failure with DEBUG=1.

This is important for debugging with gdb where without these
the compiler can optimze the variables and does not show
the values for variables.

Change the level to -Og which when optimizes to
an extent and not let stack frame to exceed the
limit and also preserves the variables values from
optimization during debugging.

Fixes: da354fef96d8 ("Makefile: Enable warnings for excessive stack usage")
Signed-off-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
---
 Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index 2c5a6f3c..7cd0d57a 100644
--- a/Makefile
+++ b/Makefile
@@ -458,7 +458,7 @@ MERGEFLAGS	+=	-m elf$(PLATFORM_RISCV_XLEN)lriscv
 DTSCPPFLAGS	=	$(CPPFLAGS) -nostdinc -nostdlib -fno-builtin -D__DTS__ -x assembler-with-cpp
 
 ifneq ($(DEBUG),)
-CFLAGS		+=	-O0
+CFLAGS		+=	-Og
 CPPFLAGS	+=	-DOPENSBI_DEBUG
 else
 CFLAGS		+=	-O2
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
