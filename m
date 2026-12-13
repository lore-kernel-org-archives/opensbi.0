Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 286A1606A327
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mIY1dnb3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=c7bkybIV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K+/7E8wa;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ls9pSyoz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=FqOhB1qtbVW87NPgM4pvF6BbyMrkckKZsBab+zQSPuY=; b=mIY1dnb3TWtPVHMsvp0eQCGD36
	CSa3AtXsKkL0lI4zw+8S/ELfRNceZTaCtitGpNnKejtmOP+36S/ntkytFL4chN0h8VdaC7nHVcX3h
	htlN2U9Mw0l0iIxT7L4wnHmCkBiDJkmJM4vCAg5B4eiPnEGWv8t4kQEZmOUycva7AYvODcWDvEUFF
	oFrpSZl7byh9/CpRJvRxduj1Yzv07rTN9DCZJEjuz0odRQPgrSLkSd5kytk296swt8XRDP8TXy/pa
	mExuIbYYhZlxvD5wYLj200IY9tD7Lele0DUghyVfpJNd7+DctLTuDe0I8EozcswutCHwdpiYSQWqv
	Rdi6cAUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht2-00000004lPK-0hq4;
	Sun, 13 Dec 2026 11:37:04 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht0-00000004lNP-2x7r
	for opensbi@bombadil.infradead.org;
	Sun, 13 Dec 2026 11:37:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=upakWU0w01jP3EZfVb1vb0Ww8xluANxFmN4WfqxWF9w=; b=c7bkybIVZamsSbr4ER4Qhvo/uL
	5qbOY3Dj3KJiFxx+8CxBqfrrZwgyjd7GbGGCwPu9jdynh6tFwoNUrHFyvrE2QQvpVmRq5Cg2xBupw
	4tQZ60+sOf0sbbfMIzaW2eLldMpJhekK9eBWAW1D5sU8CtzPI5C/QxrzWX5Lr3Mo19Q6jxAqmToLv
	iOxJow8PPGjfTRUxgdw+wtOPtrhs9j+NiKce0VQxWKrC6ZEZHkVG57TcDixNPUwcuzYJlC7Vbz4J2
	mIn5NxX0p3ibosxiKK30QouLWztOTDZMqn/7rl80WyUXHM5bFukJU2B89dYRCdO2YhN7Gi7EJIMMm
	Zcyl0b6g==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchss-00000003tQG-3VLX
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 11:37:00 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaLXC3693225
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=upakWU0w01jP3EZfVb1vb0Ww8xluANxFmN4
	WfqxWF9w=; b=K+/7E8wa4oPJuhOQakarm1wyjvBH0HjuvIQn7QqcuEfq1kkJ2+4
	Wvy5NINm0bEW42m6pgJ+SsBPCxFYuOn3e2DBL+Dk4JfJ0BPp6HWDcXGX/eynz6V7
	VwD24j99gIEbf0+Vb3pEsT2I+/HCGzwsxTNeEYkPQQI11NY9IOweg2d2Oqo7GnN8
	yxszQQ9MWi+ts6wZx1P3b2JKuKFOFa6bSk2aYkC+3Vf+CGWG+523ISmPCxSW9k4T
	oyhtkGe0uFp2mffqT8Zpo1NRszMMQDyYfFeW9SFTorTz1uoJzWBojOiBdkx3UQW8
	YihbR3i/nFD6dNPF6M39Oi3alg+yXyff0/w==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygtampf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:50 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b56c696405so4041191c88.1
        for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 03:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797161809; x=1797766609; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=upakWU0w01jP3EZfVb1vb0Ww8xluANxFmN4WfqxWF9w=;
        b=Ls9pSyoziUyzL1x1zN1lsb7UG0ToQYwa1uRR8OYuC1tPvDriU8S5XrlkqqLUhBeNK5
         9rLXnhwp/7IRZiZBhy6RQDTmIHcq28G8z7NM3Zrf5Cd7WpOJ0ezbEBstOz3JZwmMSstd
         gOJdmyGt+pnaZFIQDdD1w+zyf487DC8cAW8unrf0Fza2XsL8NXMt3C7RcM681vXWdBJw
         9rJ1X+v/nR/T2kGLCP6LXZk8GJv76ZZmpAi+0o7SNPry5qt9rhl+zOV4dHLTKUIiWKHf
         49wrcxb3CcY8VGxcxzuegj5nKGgFSBaSF5jMmOeGCyg/1ufeqyYNPXHTGpC0l5+f6w9/
         a/1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161809; x=1797766609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=upakWU0w01jP3EZfVb1vb0Ww8xluANxFmN4WfqxWF9w=;
        b=wTlkdo4MnB/fRMfrAapSjmRutDSdfFTDyf4zuhg5+gr8j9mOy8SF3ickJhAa30VFGh
         JtVA2TZ09QuEACp6W7SYkMdUvuYsk9bO6PmGhHxETZBfuQIFAiy4MKoC5mG0A8/p272Y
         Q1UgejXNf+yoKa8bgYBjt98d73IH8ElOcsjPVPF4hIyUM9yEsoob957llRcgb5Ih4xIa
         JOMxu/Eq/tseD9zLO3+kKeYdFBbrP29NtEtO+unCAIIUetNRT4kj9nxGRKiVbmwU2sBS
         lq3qNThosHZQBBfdLtsdoO4gAJM8wQwm5g+ztFdHzuorUw8YpFZW3JDHEeLW6Rl52e4q
         veDQ==
X-Gm-Message-State: APuU4Z8S5SPEiHVAgTpJJhqm4WZAtTRum7bbPPb4vflMtiIrOiiHNFOu
	xVTuesl6kCKAA28GNMoqNK1jhAJXTIep/YNlU1UOD+AGSRCGq0QhEA0GQUk+mnWCSbLeDcec1fp
	uCOIcamn05anGsrjg8jgOrjX89aDJShdF7M/MEYwnZSEUfvtz+jPf7ThxQSDAhlTJwZSYOvN/3g
	==
X-Gm-Gg: AZFdTZeqNAPqtjzReeEVAci52z/GIXRwdLzqzrpHwp0kD6M24QxYcX/WhUuBgtxQ5Qi
	pb614dLEq+ligaWacVTl6JuT3GYhfJRz35iVjXtDsB/1wGNsyOPjDKsrI9z4DN3XE51AIyXJeNP
	ADpd3rPrAawI8Rmy9k9zR5JsBRAUDPme+7cdcWwRmyJtuwvhT94cDg+lwIQZ7qSfk9ldohRSRuN
	k/6GgzCBJp1tOV6wLTFbBDCSTmxmZqZWaBcy0joL8YkmkiSiY8P0yNeaWk1u+Z92gqXmVMGkxuC
	PEApzwCyY1BK1X+UNMnKs/QRxp5ivQxU/YiYE3tDznlQG9ewIWpAIy5+7CoKlsL3YRAPYBjwmM9
	EIryogX9jMOhbkfxY8oaeqivJaLhc4ti7zGlaeyfTzM2LysXHPDX14CSh1Tx3BIppH1lPy6xrrs
	qt6OvqzIqb5SR+FXxGH3ncyA8WSyBSbP48vEumfuIaUX1CJ/itjJaC6JvxGj9DkKykSHFk
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr3135696c88.14.1797161809188;
        Sun, 13 Dec 2026 03:36:49 -0800 (PST)
X-Received: by 2002:a05:701b:465f:10b0:1b5:d483:8351 with SMTP id a92af1059eb24-1b621bace37mr3135679c88.14.1797161808701;
        Sun, 13 Dec 2026 03:36:48 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm14070864c88.15.2026.12.13.03.36.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:36:48 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH 1/3] lib: sbi: init the ret to fix error due to maybe-uninitialized
Date: Sun, 13 Dec 2026 17:06:38 +0530
Message-ID: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1e8352 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=mGKgKqkGBMVMjypEp_AA:9 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX51ajv97Q8Zg/
 Ut5SjjEy7EELjSzPG4bWJkLq4MyNHk54pNsria5EI7/o6Ih8pJt+2y0HE7h6jgF5bgYONO9WTP4
 pKJyNkgCI1CAWQvpUItvQDpFJJZXaPLpaFB4El9sEAOzUNAHwwDoj9jJwv78578AuQWdNsuaAfJ
 2D68aX9qh43a1eqG8JGIrGTc/T/9kpFj8AJcuu7xja6WeBDIh1T68OYE6KcDXz5h/s5t04k8Wsi
 gMs/qRABHqpUFyZPIw44b+aY/bwLsjzZXP6n07HhooZAu8nV/BzdX4C285CAki6CVGJXdGnzQPC
 c+lrifj6FxRjfyZL6budyA3vpcW30V6+sj8YtCdseeg3AnQu9As6BXMmVqczDM2fmHBIBpoclRU
 iYXZqvBoAK4NTGeewtOGYz5oq6SE6xi3M4hNETfWXsy8fAW9lraumPpAK/g5h6m+OlLjhlktEuM
 IUIziIOCwjyFYXkyoWA==
X-Proofpoint-ORIG-GUID: hsQWBQiaVWeTVwGSWokgvRBAVMndLkWu
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX78DSQZR9jmbj
 N51Cbhe2p8kFCJjeqSG70R4glK127p9m+cRC/hDAyat1oDyvbB9sG7dYiVmCUOOD3nemoxCfRef
 y67eM4brOgKz6dSF3fx/smZHLiHGzLs=
X-Proofpoint-GUID: hsQWBQiaVWeTVwGSWokgvRBAVMndLkWu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_113657_628749_97931BD9 
X-CRM114-Status: GOOD (  12.70  )
X-Spam-Score: -0.9 (/)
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

Optimization level -Og returns into warning and
build failure due to uninitialized ret. Set ret=0
to fix the build.

Signed-off-by: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
---
 lib/sbi/sbi_mpxy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/sbi/sbi_mpxy.c b/lib/sbi/sbi_mpxy.c
index a09a09dc..56039f15 100644
--- a/lib/sbi/sbi_mpxy.c
+++ b/lib/sbi/sbi_mpxy.c
@@ -629,7 +629,7 @@ int sbi_mpxy_write_attrs(u32 channel_id, u32 base_attr_id, u32 attr_count)
 	struct sbi_domain *dom = sbi_domain_thishart_ptr();
 	u32 *mem_ptr, attr_id, attr_val;
 	struct sbi_mpxy_channel *channel;
-	int ret, mem_idx;
+	int ret = 0, mem_idx;
 	void *shmem_base;
 	u64 end_id;
 
-- 
2.43.0


-- 
opensbi mailing list
opensbi@lists.infradead.org
http://lists.infradead.org/mailman/listinfo/opensbi
