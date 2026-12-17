Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82A4606A31D
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 16:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fXL3oV8+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nnLj6uJm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a3HoKYq5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=J+qc5IDHfzdwJ6iNgtqQer88HFsY9m53Gc5NOyKmU9Q=; b=fXL3oV8+S/RRSHY/VY6QlgDap4
	N2A30Pr1GJelwB9NPBsVvTEfktxyZIcpWjiha1fM52F3RrrXXs8ESoIfbww0vojp8eM1R+t+vvpsr
	nT9WkP6jwQr7ySJ5Fv5Qi8yUoBjnJ7NfvB+UgGG4VtP1FXKUc+5V1nYTg3iOEU0dYcUriyJZ6c0iI
	pQ1nn3w/HSziIl2m+bo4kUeGU4nJacx664FHL7kJ7nvntrgmPuv+esf6+DExuEq7WGtfdB+HaC/ju
	aMCkjIUFyiXCPWqMkp4LqaRRPcNeeyvxFWELifTtehczRLhwQz8Hcn8BBSDt40Y9W+/q3TDQNrR/i
	miJi3iXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKn-0000000HNOm-00vY;
	Thu, 17 Dec 2026 16:28:01 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEKk-0000000HNNZ-3RhS
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 16:28:00 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHFccAN4027840
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:27:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=xyjj5ilRppjPoJnz1a7TMQeT6t0Q23azA9o
	XXPiQ1Mw=; b=nnLj6uJmN5HVfqmPCAyXJapFQBSClyLCk3KqWetjRJKlJxT195a
	JwGOmg7irT/P6fk7pWOQtU2NafseoESCRvAEY2j0lEhxeLXCgSAH+1u7MIplJBGB
	Vhy9K8HC2htHo7/Z1bkCIJG5VT33lG5FgerFiclMlAPDdhGkvn8i8w+CxxqcrTgO
	1U1GNwP6Pc3PxbLDiN/VGoKl9zQriKtCnsi63vL3Z8jR58Nx6dIJWq1HgUNHwIDa
	+Guk+DXRuNpKfbZucGV4Jc2NMp/HYi6n4L7uZYkLWZG2mrUAycWJQ9C2ej+1c9Rj
	FLLRWPgq6nVyO7KGRrLCpYer2no1UxZyQ5Q==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgk1n4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 16:27:56 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b966ac19f5so868955a91.1
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 08:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797524876; x=1798129676; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xyjj5ilRppjPoJnz1a7TMQeT6t0Q23azA9oXXPiQ1Mw=;
        b=a3HoKYq5BlNUI66pswhnw5wZRpY0qL/tsFmE0RXgu3O259oKe/lgL3P5Ak6MqlrAiD
         T8mXwZl/2I38+pctyGLj4bfYfLbN0KlQo9AXkQwGvcsXCA8Cfj2zV/eJoVWo6SIWgbXX
         x0rZ/tXNXGaRn80r5sxvrOgNi5guxxOzJSa0IAfrA87pUuM+PXILnwv/Mkyrc0mEUv9H
         Sr+LLz18w7yeXpDSjNjoY/qy4zesRNL2LU4JmBn05sQ+UYT942b3tCUsC2vudKE38QpW
         Gwtr9dZUbOXbmsA6tcGn0YmxVrdumGOtJBaDrUtUWRMADpi8VdNuxJsCX56hjRs0Evz7
         WOLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524876; x=1798129676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xyjj5ilRppjPoJnz1a7TMQeT6t0Q23azA9oXXPiQ1Mw=;
        b=jHPz3DaN5KmyDKUQYdwDED3uiC4qN7rxai4/TV2t0+EnKk97b6tcuTqeB2xYLUoSvL
         6uRBrP8ez9rxKzlau6q6zl+VwUpyumFT3Na8eZldB8RCpJRU6YF6wiwQ4F7FZ0JAn9te
         Hz2u0OnMFFMU78lscZyQAXe7DYxPctqF1gvhrLm0CUV74I+fLumCFWhpj6xZMK22h8i3
         Gbn7K80xWp5cc4kBw8gcJVaxWQm6Dr+tdSbYPHpcUW5abITxxvHP55hIP7ZnU95Q8Cbb
         T8Jag2PPqaey1GkYpand0hF7s62UZa8vcofTFUzdlXwYLX8ZZk0KSw3QLJLWBg3IveiL
         1R1w==
X-Gm-Message-State: AB4q+uHfLKNUo0Df38xlmUMkoOfY/+0zO4mr8xQcqokvLhPNC4S3U40y
	FwmJYImeWM6raYNCijvnLiy0V8Y0sS0nXts0H/8CqLcH+ABKl3IfD+Z42R/Bj0YQ3zWjFmqBeFK
	BoRcQ9VrC3Qg1NvkqV1RRsGIgvDt5mF1UpzkeSSNhTS2XF72sqIfXcli8RtD4/uLyajRkwuZMGw
	==
X-Gm-Gg: AZFdTZczFpQdQw3FqV/tabaEj7Z2I8t2wtdbkqCqhyK1sL+BPbpGRYRAD5Rd2rmt7d4
	6tTQCZIIpznXcmZyGE+PWaB+LP22S8n7HPGUUbbIR/iILTBCbQ6Nbew5u50d2mXfAPJQR5L6ZYz
	X/UR3d+osXlSeCyH3/cOOMfIJ6B1PRPUe10NyO9XvAHnW4WyOhE83ouIT0ualAFsw1SJWnPh3zK
	iijxKunGUgTu/ECy9oy5BQzCqmyNHBcXVKoJfBpXxoX7f0E8M/f3gfWRkdDvvYU4wRHflsAJkVA
	qWW5jXUFhJYE03N81W7m1b6tgv8FfWAKOdwVpM1A6R0OyLZoNjYqiR/YfBriEbTx/pCVLnzRAjz
	VOhUSEo38hbT7T3+nhSeWxE3u7/rIlhgcUpqkUjJbI7iA1rRpYs0Sa41RBC2O7hyFSwyjTJ9kgU
	kTPFNs0zJRbfHt4FoqDCBb5oN6cxncEPJvtEKRAeQaZKljPDkGPA5bwZyvZYEY8q/3jH1HqTdE9
	mHos7Sf
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b97013dd5bmr1355552a91.21.1797524875581;
        Thu, 17 Dec 2026 08:27:55 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b0:9bfa:72ac with SMTP id 98e67ed59e1d1-3b97013dd5bmr1355537a91.21.1797524875019;
        Thu, 17 Dec 2026 08:27:55 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b970a5a0dcsm4515391a91.3.2026.12.17.08.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:27:54 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH v2 1/3] lib: sbi: init the ret to fix error due to maybe-uninitialized
Date: Thu, 17 Dec 2026 21:57:47 +0530
Message-ID: <20261217162749.1391158-1-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-GUID: OwL9Ig-F2DDhnk9uy_D97QSppryuTQkr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX2FTw0f9tJWVe
 PQ0dUBvyV+FYlBc05xFUs5SJQ5SvLCTHso/g+mdVbJRkOLVnewGgEQ0Rud16Bm4MbvaHHXj8VVc
 YGnH3Kw1Z7D2OBr1ccZS3mLLK6lxynaLh1vUSvHZ1+YigOMgc3e1NF4jGp9SUwo/u0rJSJlu3uy
 P3MTucY4N7kLr1+fhLEAuWgbSmrEB3nZbYRygng7r+Pr8tpcIiFa9KyNCIrqSWFqYhP2DECs97+
 ljx0jvoIcIDoIpyEE1jhzrnnfDyRNxpuHBUqxbntToPxtPFOdjkloiRoQJ+axvBC4hmecAU6JXM
 0pk1RFvFg2zGYniTAwypI9cWS6LYhn9AINBzi5raR5Txm++8LqIP70OJFljHalfgOXarZbfmWG6
 woT2wds1BRPPaV17pH0fA6zofdWdndydQzdZiyk5luXspshpWDJHl4xGUknQnav3Somg4Qp7vjA
 G5KJbPVEhJlAQ4Ft3Tg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA2NSBTYWx0ZWRfX8KbW+xZwP+ek
 e5VhemqTUPksd3nkmJ6LWLPaiyXxskA+oKgBfUv8INze1p6yetqzJUdDrTJGqNM3+Dkcjkm06jO
 QFe+Hb4bpu1L9mOqWVnt51wfKolvQcg=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b240d8c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=mGKgKqkGBMVMjypEp_AA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: OwL9Ig-F2DDhnk9uy_D97QSppryuTQkr
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_082758_977136_ABB55F85 
X-CRM114-Status: GOOD (  11.91  )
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

Optimization level -Og returns into warning and
build failure due to uninitialized ret. Set ret=0
to fix the build.

Fixes: da354fef96d8 ("Makefile: Enable warnings for excessive stack usage")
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
