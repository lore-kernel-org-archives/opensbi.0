Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FA5C606A327
	for <opensbi@archiver.kernel.org>; Sun, 13 Dec 2026 11:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mHux1QzW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z2gNMnBN;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y+IQhsVJ;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LhbNkGQj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=w3CwNt0U3/vTF5Bvl//Cg6rOgnQDbRtmJn5sKcUa9bw=; b=mHux1QzWDlogSojoBqV725S0CX
	3a6CESXrQDiFOkXvzZAqo1kku/dzhq9eRT35sAZoPjuUbNLro/qn7zpRhF5IywvScEkqwOoaa1j2l
	5Eqpi2hBfR3RpsahKZzO9hlEpCDhSmrfcbXLnIXtmX+iPi/OqxswgXbJRy+tGKNNnaDbHUUqM5kSC
	jvMQS9NasZUhvrTj7s2wmH21MB1MXbZabg7RiJsFVIix8CxeupT1B3Mmll76SlAEqseU4IskPgIpr
	bVOMm7IJu7znroA+Sihkc7be12EGmUb5YSEhUm3jvt1ftvssokAHq0mJuba3zuo262r9J3FbYy531
	RoO5AmYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht5-00000004lRL-0W3a;
	Sun, 13 Dec 2026 11:37:07 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcht1-00000004lOu-3gdv
	for opensbi@bombadil.infradead.org;
	Sun, 13 Dec 2026 11:37:04 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Transfer-Encoding:MIME-Version
	:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=4q2fmY+jdcA5YWQB+r+2AhGPassJkX1qRW7Evzz+428=; b=Z2gNMnBNSzOqhNiHffMHdzRzgn
	ihEFIpxN1Yjs1py/ylIMVnjvhsiN6xT0m0K3SeucrTecTvTmTBzpybSd9ou+CvX2ufs4xu+hdhvPP
	NAS0Dc/E/qJUhVeDmkQEwBTpaxjgM2Nilty7sTE1EgSrvI6iH7Hv9fFI4XDxcNmecM9DEQ5XJOelQ
	RSd71le9WMjp5BD0iaVtkGjaQ36XLXNgtWox4gp0fkk1CxtbCeu6f59y/7N2rApjb6s1nOArl+594
	MGJotTVzMNw+fOwVF2w+VJrXDO3btN483EwTUX1I2Ys4B6Z3VjRP06fgcdC1p2JpSzLe7bAtkx4JU
	Cv4VBxQQ==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchsu-00000003tQl-2Le0
	for opensbi@lists.infradead.org;
	Sun, 13 Dec 2026 11:37:02 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BD1SVMw4130933
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=4q2fmY+jdcA
	5YWQB+r+2AhGPassJkX1qRW7Evzz+428=; b=Y+IQhsVJTmoGsL+RuhDBEQG78Ui
	1i5+jQabhZVQtKnsaI1A8vUNfWp56CcjdTNqCcFCd3ksIUNuuh5pRr2csUG2evOT
	ZoPfKaTT2x5jTdtKpfbtXJJZfxz30wmD3bw5/lhJ/bmPuZ2i00f2kMgFY48bOCHz
	Acho3GDY1n2k1vIqK9e+BQPWH+WAaBjOSPVpkcTLmYJldFqoSZXfXolU4n4i8SHY
	Isn9JAVewvv1Sh2lXxQvJWotmYaCroPJyz27aB/r5BrCPIw5y4qAIYEys1wD1V6x
	KwYPLChHyu+NOJGC0KmEeqTnJwpFkqRaATyH2IUawaYDEB/xGuwyMfoAPsw==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjntk2s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 11:36:54 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f81059so487356c88.1
        for <opensbi@lists.infradead.org>; Sun, 13 Dec 2026 03:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797161814; x=1797766614; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4q2fmY+jdcA5YWQB+r+2AhGPassJkX1qRW7Evzz+428=;
        b=LhbNkGQjSIAXK4UB2YivlqUVJq9z4Rnz3cuReuB7D+136YCV3So8bKijOLlB4oUUfT
         TfgcyAB4J4t3fhlgGto7nOtCwjU42Mq1/sYK8Eg2+jGJCJz4fwV6CDMqrAUJZih/tiHq
         9+jxHK837NDT9Ip09i5AhEHCmGtArehHjoQZqPSOetWs4jhCmwwDL+moZanawGUM4f9A
         lq6OEdQYMMZZIWF1YLEAxddAEIA+l/nAjMjKJaLQzzAeCWOaUXnoblmjJ1D+xn9x+m6z
         1x9lTNPKx4lMqpN2w7nTfjS4wqsFcuaYGFtOsYbLUhS9Im7X3RuKvAIo9t43krRWC3pK
         9D9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161814; x=1797766614;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4q2fmY+jdcA5YWQB+r+2AhGPassJkX1qRW7Evzz+428=;
        b=HVfgeaOzPvoNmyoii/QlkJbPdTJLqR82sFD5ByhnGUg3/WaG6w0QiDbekHCfjfj99b
         dp84ftEdNk+SgSGbR9mI+IgmEkxp8M9krYhaOodOHyVTDO6c5v0p0l02j2ywyZLwCf0z
         Bk7GT3uUEcn78JVgAglwmyqiLtlt/8J/KwlYYnr28s5EyAs/dXBYzsduoS5AmBVJmNVX
         oZeFMGblLG56wgDIjQCz8MN7lIo6ms4hS6YofUdIKuaNwfw3vNOalKfY71dZL8tpsy/q
         kFPBwR/0t3/wqEIekc/jOKiPnVK86QY1AiTfJFF34flo94wDKzunFhySzdDa8ZDk68NZ
         GXvw==
X-Gm-Message-State: APuU4Z9hmRinb3kVID1RKSerONMfLBIuq0NPfVFtTFaPLPs11gTyTxQe
	t4X4wy3RjumH/x94ilAlcWtnkRuv+UBEIdjYc69m254owHUyVwiMLsh3TxL6Uy/FLrmxa3qnInU
	nuNaCPP6nN7w5EBUhM4Ktn9WpDi0NF5LO71+BgzVeLG4ol+cLRlE+zwa/IGGsrwpAUL/YrlciGA
	==
X-Gm-Gg: AZFdTZe+rctPA3R75Z7W7FDDKDQLOrD9kgf2MidljH1Fi8xSVTEtSsDpbu3Lu6QWB5C
	PtTTEX86hl8ddenMLmI1dWKXYvi2cYga15V+5rd/mxkd0iXlbv+Mc67TwpCmZY7bzA7Pz27SfOM
	KPuerxM3QZ4Ewx1tzAw2hqtW+6yrzws6OQm0CzscRa9PrKuim2dWmILo2zrhW6muZ8jqSfU3rfZ
	UBOhJaPwZZyo1WO8a1hRUqqpFD+x+99KBzbKpbZru5PSfmS54455zaXlASneIHyuAkzAwIhs/oQ
	NXtjk8TtGdNn6YeWDCBytqugIAqmKvDOiiq/ihBb222ZV1j87e39ponjYcKJsKalef5RHprAEqI
	q3c1c5Yi8ejqB7n1XpsjjS17IHWjKxt67islPALIH9BJfX0CnzQztSHi3dPlzcd4/GItWFbtycI
	psEZvVA5N/yvv30989fCYGIAAjd08T+XSj9JCTX7qAWMBi6PKZu4CjCiJkLYBqo7jB4Wet
X-Received: by 2002:a05:701b:451c:10b0:1b5:281e:1702 with SMTP id a92af1059eb24-1b621be01damr2777771c88.41.1797161813737;
        Sun, 13 Dec 2026 03:36:53 -0800 (PST)
X-Received: by 2002:a05:701b:451c:10b0:1b5:281e:1702 with SMTP id a92af1059eb24-1b621be01damr2777760c88.41.1797161813198;
        Sun, 13 Dec 2026 03:36:53 -0800 (PST)
Received: from hu-rahupath-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622170382sm14070864c88.15.2026.12.13.03.36.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:36:52 -0800 (PST)
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
To: opensbi@lists.infradead.org
Cc: rahul.pathak@oss.qualcomm.com, rahul@summations.net
Subject: [PATCH 3/3] Makefile: Use -Og instead of -O0 for DEBUG builds
Date: Sun, 13 Dec 2026 17:06:40 +0530
Message-ID: <20261213113640.828894-3-rahul.pathak@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
References: <20261213113640.828894-1-rahul.pathak@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX/YSl+1i062k4
 r2Yq0IXPkz5E7C2PLq7RxEL5UknMvrAi1uJr6y0veolPK4T2xdZ4MV1zvSQvz6YA2Y8zddaXkpU
 kOZJQfYCymHMfQWKLleg3eK2J5LY2ZBmDqQNrabLOFRLCd6GZZcyDJMZIGKj8qK/gITNLwKgwcs
 lMjAEZwBHFw8gtJmwC+g+ABXSeoAT1kFkfcE4352ViID+b2tHR05p7WeN3A5Z6GuXyL0/hlqzGn
 +KwnyVqh1JuV023wOZPxnSJ8Qk90IqnZ+1oBovvJu1OmpZM78vOnItRRvZdkNLe0NChKhASBIus
 VkB/WcWaITenLcIx5GKqAL+awIlDqLEdaARmR2+6l/jPVosD7TBn5aTSJu3CRTHyFK4FPBqEuCg
 qqlU0QGI+PO5RV6cZLXlG8zTK+FKxVXPDbvP19gK9mdhLL1frzvsoL9dbQSR0NTlB+ttEKCHx6q
 n84CiJQvrbWcLUHqEBQ==
X-Proofpoint-GUID: d8GZSxV9qKK1LV6WPQ5pu3u1sZqMoVIu
X-Proofpoint-ORIG-GUID: d8GZSxV9qKK1LV6WPQ5pu3u1sZqMoVIu
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1e8356 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=VfYxbiceUkbwqIgw1hsA:9 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA0NSBTYWx0ZWRfX7L7DbYZmYBia
 gneLBHSGOKoFOfQjOstQgA0AVb4jncd4iLcRTIblKPuQ5YLQr4oMN5pbH8cPsfZGBisDMb1Gd1B
 tStGPsFwReiTMzgzt0k9Y8XWkxXmJ3g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130045
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_113659_066932_3B18C444 
X-CRM114-Status: GOOD (  14.28  )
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
