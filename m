Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF602606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 02:29:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y9+JWkep;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hvj1fJv8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=THHTziUv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jNH2MqL4aq9rmgq1Aeu3L9alRwVsJEyEdQYDmuZ9T/E=; b=y9+JWkepNjV0diQmuBoeQxj3+r
	kyss5JV7sf8IhxXR6QuQcuYbvNmoPlom5s0AJSzR1mxGpUK+J6N02ESVd/sT/8LSd7Xp0AbMOvSIr
	UfMJdWITHvmsKmIy7+RkcQytXBn+yozy4febL/kM/Yv6v00ME9+0ojTsb4nYHHzh8jc6+Z5fEnovH
	DQzF22dusKU4DzElKGOfPWJT8lyGNmP0V5oxGfjlkjkEcw1NidPdr9FFEywCMzvXbzWJH8gsCq/bJ
	Jlk0PzCCzns7qMnfVAsaM+/G/hXFpFM24d5DgVW6ZL2UNPTbKqaJamPUqmMqoIZuJqTIj/yj0hocQ
	ung1DAjQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv3B-0000000FuNs-15Ek;
	Fri, 25 Dec 2026 02:28:57 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgv37-0000000FuNX-3Db9
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 02:28:55 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP0RSp42130585
	for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 02:28:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K+OOwL95wow/OeUmYswk9rx38UFq9LPLC/CHNtY5fws=; b=hvj1fJv8OZwY9KpW
	UMTR3sZM6kmv/71tUltj+PuIpyU0usyuzuWVsn3BUQTbErIuhzQLyjRHldA6b0pb
	Y29SjRNxMrBRDtOurQCMnEqrXLzWNhxBUwZJm1y/u2qWLL/rGUwEhRutjR1s5CVu
	Zz5ZOoknFF4tsTbTa6/a2tSrGJ3e66o7G7wmyDo2pt1T9ZUK2xl09nhpnIrltykj
	PP4Cw2stTT02n3Zmnawe/te2ThdRcpmrc3/WTGFUCHdiKLlWvm9ix3aDpJ6peOna
	WL6WCNflQJ1ftqts02uAsCZvN0By7PwsnH/8Ct5aEZrBV/Oah25bPL6I6xFRxxM4
	H0EWkw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsbug8cx0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 02:28:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9249f94fccfso50917966d6.1
        for <opensbi@lists.infradead.org>; Thu, 24 Dec 2026 18:28:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798165731; cv=none;
        d=google.com; s=arc-20260327;
        b=DQPTaTMrOCndkKlPw31FzWymCPGwJ+z6xG3skm0vQkaawVacf1dbTtR3n7cp+e/Wt0
         2L94ZpzkJaTfBr+KHc82TYmIhitHZ6+ov3gASuvmg/vh3NP2HPX87ClsNAOVZw+SkMGi
         YL6/cuVRQB+9aYQ8KiWdIFg8NxTejmKRh8gZE/N7b3lCYoTSobt2nRTHdz3mjVjBoTow
         Wp4zLDDcZoSSsNCDDDkYE0Nm+x+S50DcGq0caxgQqJKcw+jLxXzs9JILk77J6IC3KubF
         BT+YZaS5rLsH8S0p+oM5YXcSe11Ns6hdHPgrCheQD1TUx/FrkfZgEjQZq/DET6YbqNIs
         ulTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=K+OOwL95wow/OeUmYswk9rx38UFq9LPLC/CHNtY5fws=;
        fh=PUvbNwyjqN5T7MO8Qom9/XCHFtv3ok3h9bMJeOTbmqE=;
        b=mZnFHPAqHkGwDmZR7e4LbT2mRb1+raOE5AXIDu0MNXG8nqNPpi/FlNw0d6SrudKIS8
         pk33jvHuSsxdK24p5n+7yqjU5ZWQEqF1Q3DJgCa9B3mMURJx8Xj1ksBmmMtf704yB9Dj
         +8Yg+EMGk8X7c4m9AGwZCO5VArplefi0W6esxUusyZFaGRtaOnpboKmDC4Kwj7BG3yTQ
         FmEjsCFYttZY3mFsqFgFywe4yMXLvBAmKRSH+whoX7za/iKWlhB9bNhSJUVrX/+whTAg
         JIdZZTYIb7s+XLWaF173ddHYvC0266/f8FyflNnyD9/EAV+wdxF29AUL0tM6644toh52
         mS3Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798165731; x=1798770531; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K+OOwL95wow/OeUmYswk9rx38UFq9LPLC/CHNtY5fws=;
        b=THHTziUve04YmXgSI/UJroQ5SjludFfgpfULMc8pwnUOkyc4Bxsaw7vvqbed1Vihpb
         e61s4IeevboQkOd84t++zIE5jcckECzEtV37Exgx94rtNZOxjDCtb2wHjHVCStBd++Xk
         bijvaf2y7RpsAXJRVwbtjCv+NaDxrAre+9ZL/fj/Dha9FuBzjJeJ1BuaLPEEFKmSFtxt
         aLaB1DnxMo+Ji85eib6edmC22xUWvoN6Y/RBDZyNu1vpy5t978eD+XANoFGo64LPA2t0
         PekDs01p+ALNWhl0o9X0QDGsRWNzIffreHFtq6UejGxwkZr7IO6jsHukGlytioZ/2YcF
         +TCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165731; x=1798770531;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K+OOwL95wow/OeUmYswk9rx38UFq9LPLC/CHNtY5fws=;
        b=AI7vxiUVuP0NhQ9MmxYx1LHqBgiQe2azwoHQ3ULeMCt78gaYA5kHWz/adoZi99OHbT
         igWrjG7up59be5/oosLBq2MswS7SPoBGOuiLxOivdS/jDfivX0XlxlJXbiN8x55WLAH6
         lu0MuO5NJAl1TmgDSVna/WqIEeeBCqztdecm5rSYFaYDbp5gMaJ8bR+IIC8g6LrK4fqY
         JLCUbV+u0IGaUj0v9heA2c6BZMVuyYAwkzGm8woUPxv0dh5z1wSLvbnb5I9bQflUYCXs
         cBVEELRSkzHQhsB9J8cRZa8jWDIBZg44DQyKJxGqX/f4CZqHuGN8z3vUEjyaG1k40Dvz
         bVCw==
X-Gm-Message-State: AB4q+uETTcKFa2pA4NhtVg19/y+TOmDw4EJWFFUx+RMx3Ac6pS2qUFF4
	Cb4rCDwYeQIVr+wwXgrIhZaaltZQtGg5385xp7I869k1sniQ1cFaBilN3X2GTzy3/6FDX0jgAGQ
	Ln7H7lHRcSEaVfJvzEPxoUiWvtaY2JKa6K2Q834rhRmFPpgkoJwgs1o1z5Wddm6+SNBRGPInieZ
	8Z+CDT2gKxcqQyvRfTjNTCCakbuJKuLsUN/Loxt454+jNnjway3ww=
X-Gm-Gg: AZFdTZerArwneAf9p80Sg0jtQhF9X/C8p+WA8q+pjunsyixadKIdXP+zGj0elMfH0sW
	wU2ABFTDiakEkYze8VfJMmwt/n5Icxi1S2dSCMiLySuyA/FqTM07vCnGbxGCzmsJ2TPvBA1TqHL
	/p+J5EBjukAFyBBbpBFTU/hvJzP/U31avTFWQDgU3zHYd3QQGABH5Mq8pAF4dwaE/B6kJNkrhtV
	7FnXsyvDLNXLahD4j9RHU2JX/f0
X-Received: by 2002:a05:6214:5008:b0:924:968d:7f2e with SMTP id 6a1803df08f44-9249fdc870bmr193055946d6.14.1798165731313;
        Thu, 24 Dec 2026 18:28:51 -0800 (PST)
X-Received: by 2002:a05:6214:5008:b0:924:968d:7f2e with SMTP id
 6a1803df08f44-9249fdc870bmr193055806d6.14.1798165730854; Thu, 24 Dec 2026
 18:28:50 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223062305.2958817-1-joshua.yeong@starfivetech.com>
In-Reply-To: <20261223062305.2958817-1-joshua.yeong@starfivetech.com>
From: Rahul Pathak <rahul.pathak@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 07:58:40 +0530
X-Gm-Features: Aa3M54qF0duFR0OzOaCBPD189KCCzc_M0xgAxMBdeZr11QVRASNL_ZFSgCPrWr8
Message-ID: <CAFR3w37P29q0HwBnbVwB2h8jDaUa9fK2-ex2j1ZfjmZCTcLMXQ@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mailbox: Make the RPMI message timeout configurable
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: opensbi@lists.infradead.org, anup@brainfault.org
X-Proofpoint-GUID: dxPPNbMyxxwIpZGQKxCJjhhDQq--1n5F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX3DpK/n2vcG54
 s9Rlv2TO3RVAO4nSsJEb66bVjcua3sNAfupipZPcBDtgAjTTwq799Va+yec2o1cLxWMPmmuAiqo
 dMaUA5KXn2um6n7AZcjALL1H2HgAvC4hN0/5wIbuPyZeQjm/HmgT7UEetpUhELMCbKlUnKGX0uN
 2P0BB620j2hStQ0Uo0+B2GIayZ8JeKt5J2bcYp+VHh1SJSIN1b8N3EnZye1T4vZ0wWke7ZXOP1u
 x3+q0+Y8O444JhFB15RGBxRdI5o9mOWL0sSZcTLvMnlQq6POGMieqiCSLhzAeOj4GNCZ/dZE+/m
 JvUDecHcLmZ7NDE2v/zLKJdhcyA+tM/KsDeD5FFtFxm/hzLQESl3nE+F2lW/7ich9xGb3ZRdtMS
 G6Y/j5f4Z6WDCpowZ2JIxQAeOdYC2j7oJ/yb74gfObZ0VtD/+sPbhvAGuGlsxmY+ExBnSt9JBwA
 F1kZJ7WYMla0lHTxEpA==
X-Authority-Analysis: v=2.4 cv=Yq+a1IYX c=1 sm=1 tr=0 ts=6b2dd4e4 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=Bq6zwJu1AAAA:8 a=EUspDBNiAAAA:8
 a=LBR0_YtuLpxDtAIxsrMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
 a=KQ6X2bKhxX7Fj2iT9C4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAwOSBTYWx0ZWRfX2wk32aJqXI2D
 onvOSnlSzK7HBQSkR52+CdM86yvdFAQ8gg749rg7dDk0gdxeLL3kbgLyFJBE2PhauK+cuMsR1s9
 KztaRYTvTZFOdwkvz6i9HloLgMuVM7o=
X-Proofpoint-ORIG-GUID: dxPPNbMyxxwIpZGQKxCJjhhDQq--1n5F
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 clxscore=1015 priorityscore=1501 impostorscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250009
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_182853_944022_0760023B 
X-CRM114-Status: GOOD (  19.72  )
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "opensbi" <opensbi-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgMTE6NTPigK9BTSBKb3NodWEgWWVvbmcKPGpvc2h1YS55
ZW9uZ0BzdGFyZml2ZXRlY2guY29tPiB3cm90ZToKPgo+IEFuIFJQTUkgbWVzc2FnZSBmYWlscyB3
aGVuIHRoZSBwbGF0Zm9ybSBtaWNyb2NvbnRyb2xsZXIgZG9lcyBub3QgcmVzcG9uZAo+IHdpdGhp
biAyMCBtcy4gVGhhdCBpcyB0b28gc2hvcnQgZm9yIHBsYXRmb3JtcyB3aGVyZSB0aGUgY29tbXVu
aWNhdGlvbiBjYW4KPiBiZSBzbG93Lgo+Cj4gQWRkIFJQTUlfTUFJTEJPWF9USU1FT1VUX01TLCB3
aXRoIHRoZSBjdXJyZW50IHZhbHVlIGFzIGl0cyBkZWZhdWx0Lgo+Cj4gU2lnbmVkLW9mZi1ieTog
Sm9zaHVhIFllb25nIDxqb3NodWEueWVvbmdAc3RhcmZpdmV0ZWNoLmNvbT4KPiAtLS0KPiAgaW5j
bHVkZS9zYmlfdXRpbHMvbWFpbGJveC9ycG1pX21zZ3Byb3QuaCB8IDQgKystLQo+ICBsaWIvdXRp
bHMvbWFpbGJveC9LY29uZmlnICAgICAgICAgICAgICAgIHwgOSArKysrKysrKysKPiAgMiBmaWxl
cyBjaGFuZ2VkLCAxMSBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdp
dCBhL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9tc2dwcm90LmggYi9pbmNsdWRlL3Ni
aV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oCj4gaW5kZXggOTg3NjY0YzAuLjVhYjE3N2Nm
IDEwMDY0NAo+IC0tLSBhL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9tc2dwcm90LmgK
PiArKysgYi9pbmNsdWRlL3NiaV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oCj4gQEAgLTg0
LDggKzg0LDggQEAKPiAgI2RlZmluZSBSUE1JX1FVRVVFX0hFQURFUl9TTE9UUyAgICAgICAgICAg
ICAgICAyCj4KPiAgLyoqIERlZmF1bHQgdGltZW91dCB2YWx1ZXMgKi8KPiAtI2RlZmluZSBSUE1J
X0RFRl9UWF9USU1FT1VUICAgICAgICAgICAgICAgICAgICAyMAo+IC0jZGVmaW5lIFJQTUlfREVG
X1JYX1RJTUVPVVQgICAgICAgICAgICAgICAgICAgIDIwCj4gKyNkZWZpbmUgUlBNSV9ERUZfVFhf
VElNRU9VVCAgICAgICAgICAgICAgICAgICAgQ09ORklHX1JQTUlfTUFJTEJPWF9USU1FT1VUX01T
Cj4gKyNkZWZpbmUgUlBNSV9ERUZfUlhfVElNRU9VVCAgICAgICAgICAgICAgICAgICAgQ09ORklH
X1JQTUlfTUFJTEJPWF9USU1FT1VUX01TCj4KPiAgLyoqIFJQTUkgTm90aWZpY2F0aW9uIGV2ZW50
IGhlYWRlciBjb25zdHJ1Y3RvciAqLwo+ICAjZGVmaW5lIFJQTUlfTk9USUZfRVZFTlRfSERSKGVp
ZCwgZGxlbikgICAgICAgICAgICAgICAgKCh1MzIpKGVpZCkgPDwgMTYpIHwgXAo+IGRpZmYgLS1n
aXQgYS9saWIvdXRpbHMvbWFpbGJveC9LY29uZmlnIGIvbGliL3V0aWxzL21haWxib3gvS2NvbmZp
Zwo+IGluZGV4IDZlN2YyY2RkLi43ODg2NjNmYyAxMDA2NDQKPiAtLS0gYS9saWIvdXRpbHMvbWFp
bGJveC9LY29uZmlnCj4gKysrIGIvbGliL3V0aWxzL21haWxib3gvS2NvbmZpZwo+IEBAIC0yNiw0
ICsyNiwxMyBAQCBjb25maWcgRkRUX01BSUxCT1hfUlBNSV9TSE1FTQo+Cj4gIGVuZGlmCj4KPiAr
Y29uZmlnIFJQTUlfTUFJTEJPWF9USU1FT1VUX01TCj4gKyAgICAgICBpbnQgIlJQTUkgbWVzc2Fn
ZSB0aW1lb3V0IChtaWxsaXNlY29uZHMpIgo+ICsgICAgICAgZGVwZW5kcyBvbiBNQUlMQk9YCj4g
KyAgICAgICBkZWZhdWx0IDIwCj4gKyAgICAgICBoZWxwCj4gKyAgICAgICAgIEhvdyBsb25nIHRv
IHdhaXQgZm9yIHRoZSBwbGF0Zm9ybSBtaWNyb2NvbnRyb2xsZXIgdG8gYWNjZXB0IGFuCj4gKyAg
ICAgICAgIFJQTUkgbWVzc2FnZSwgYW5kIHRoZW4gdG8gcmVzcG9uZCB0byBpdC4gSW5jcmVhc2Ug
aXQgZm9yIHBsYXRmb3Jtcwo+ICsgICAgICAgICB3aGVyZSB0aGUgY29tbXVuaWNhdGlvbiBjYW4g
YmUgc2xvdy4KCkkgd291bGQgc3VnZ2VzdCB5b3UgdG8gYWRkIGEgcmFuZ2UgLSAicmFuZ2UgMSAx
MDAwIiBmb3IgZXhhbXBsZQpzdGFydGluZyBmcm9tIDEgYnV0IGVuZHMgYXQgYW55IHN1aXRhYmxl
IG51bWJlciBhbmQgbm90IGp1c3QgMTAwMC4KCldpdGhvdXQgYSBwcm9wZXIgdmFsaWQgcmFuZ2Ug
dGhlcmUgbWF5IGJlIHNpZGUgZWZmZWN0cyBiZWNhdXNlCnRoaXMgYWxzbyBnZXRzIHJlZmxlY3Rl
ZCBhcyBhbiBNUFhZIGF0dHJpYnV0ZSBpbiBMaW51eC4KCgpXaXRoIGFib3ZlIGNvbW1lbnQgLQoK
UmV2aWV3ZWQtYnk6IFJhaHVsIFBhdGhhayA8cmFodWwucGF0aGFrQG9zcy5xdWFsY29tbS5jb20+
CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQo=
