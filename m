Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57CC606A339
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 22:20:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYLVeiFM;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cjwdQndP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CUiOnZFz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J7ZOqEjcVbXRVfFS06CAk4mq9SFLxmSQJ2ryI/1cL/8=; b=yYLVeiFMUHjGLYJ+MWzCh/cl9V
	v6/VgXW09WIl577zyFJL5GNMzcSFU0o9hkqkn6AViKZWbegoH42i29J92xbGR4Tazlh/QeIwpJ8sh
	YWgZjF5DXRzXS/hdOdnW/7ONO3/rALn+J8kKYkz2Cn9BDjoJoh0i/wSsdORjsV6vLnWQJzl/aUiBG
	EjHXteEwk7G+ZG0yW9xA1Te/fjZyx4ctjVLd3afMXZc66333pluttJFp1k2npYu9rOQ98l6hj66XF
	rdvYO3HRGM6g0qWZw2rwBxrNTkM18XXoOIrT7bE3A9Q37Z26fOTWD1TlgAdSYPht8zKfC8zaN9Vge
	bOVOu8Lw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxMB-0000000FHPi-08tf;
	Wed, 16 Dec 2026 22:20:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdxM8-0000000FHPK-2fp7
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 22:20:18 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fJ11238298
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 22:20:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n+PQ8XN3lj7SiEnh1Ee5Rb+DSl1QSFJQYlptwEAtiYw=; b=cjwdQndPaCI7xVMd
	Xq/mqLJsD0+55YWsNT4TUUfgMfs/C1TuyoG5BxG/VRbm5ng4bUwwjEZ4ifW4YXMk
	BSLw3znfCqP9r71CDwyKw7WI1oNXw67u+ghGuQkMYLpovM4dDPfulr5IXQr2Vo9+
	z3j/1ATfHZWplZXTFOjLg881v7yitCAftvAb64dBhKaofonwaQKioD1PLxRYQgyw
	2U/8iNjNqm5ZqjdxYBnU+0Ii+N0g0U5MzfxZIOYovhlmo6M4zWSS0UCi4L89HJja
	JLTK6MXWiQ4KOIAW29WDx7vH98P5zsbpexFlPHlXcMQj5dwMjaYfRZvm4Tzeo/og
	Patntw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e0w3x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 22:20:15 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4e778acdbc6so138980b6e.3
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 14:20:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797459614; cv=none;
        d=google.com; s=arc-20260327;
        b=PDxUU63foTbdp1sqVkYZZ13Fa/F4B7Rr/hYrSLnNqzuQIaGL7eHRDEk8+EF70DvceC
         ALnJuerPdnytRp8HaqgKl2+9EkG5FVhuwn2+MKsKvgDoFayGBjtkTExzfx5ZsyugMmFJ
         a3M2A5M3Vm3gJ186t3oDllfQInEomnaZ8+IyFdP6pqp+sA817y+viPjs6lu78o4zUs77
         sdEqGZ4u7eH/bO5nNFfgwDtXadqnlkj01mvO881nWlS+8rKnyNTnfyfK4XUvMXWSvIbo
         mtXs53yHpeK5ZWUuqUG5mplB3rxxl0YnWp2OHCIuw3uIKltEWzVrvAFfJTFy2v8yuR2l
         pkkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=n+PQ8XN3lj7SiEnh1Ee5Rb+DSl1QSFJQYlptwEAtiYw=;
        fh=YEXLPWp4QAYVZxaR0n/neSiw6VCeSxj8kr70zCyMh8w=;
        b=ouLiqSAlyXdKGddHisXpaVJXZm2EDmicFtTSBA5zVO/7PW9AnWhHovMU3nAhlDcxsx
         Z9oF6R3RNZ4Lcy4gWxVKOngYfilegufSghCrtLcVP1N3ohnXhooDJqtEoTCABjzn14KE
         EvGVhqeAdHpTGt6Fw0nNCrEDH4tbA++xV/IvUczsWZV++ZnIuk2ryMiVuF9WHlySe9/3
         /L6WCBM3CA9cQfOPkRi3nBgcMlfpcpHK4G54W15XwbKRF1TzzDiwS3UEyMLLbuNcboGT
         amtWjAIn8VAcLKLAk11VtYLYMfngAiUQbhE8dTeqk3ZLoACWycuCnX+7gOOvHaT2gSZb
         abVw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797459614; x=1798064414; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n+PQ8XN3lj7SiEnh1Ee5Rb+DSl1QSFJQYlptwEAtiYw=;
        b=CUiOnZFz4T6mUU8d5mlVdhY5HJC2mJ2AnYWyXVo4m4rdiVC6IqsXQUSj2eMfsoNjrD
         S5DtPrio2fVXd7msYo6v9lHdb5LUiR4r+pneb80mIz3Szwzmua2QMqjBVN6QtFyzE91M
         0XsQQNTZfzHGxaqevPBP0/zYoeB0/INzeNOJGGS6YNRl1dhAuv8a2lfkl+W7rKeMALTp
         up+n9ar48kmrms0+Q8fexp8fE6796z86rJPFWtyLNG5JFAwvqdU9EHdlLuaZa/WDkG+O
         v77s9r+3PRim1vjht9tXSL4gV2P3WOEaEkIJRFx4gzHHrik1qC/2vghXMeZ7DZEAkIu7
         WmlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797459614; x=1798064414;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n+PQ8XN3lj7SiEnh1Ee5Rb+DSl1QSFJQYlptwEAtiYw=;
        b=BUcRviLtul94U90P8WYjT+LCpd6CI/G+S8JXTM/NKlXV75MqV6hPzEQPQnRrVQfjBt
         4dH5ddL/OVgFtT2chomt1id69BpBWK/QMDajlUtSP7K4qrWS6D2u8vfOUdPtyEQ9ImoD
         EKvUd/TS7bzL1BRGilpCAsYw+hs4wdLinYZcDzRg/pLuEm9P4eiWqM0bmi6oGPMC1RuX
         akRpFEohaOId/yxDH7rSBkQuclC9zIP4KCvp/+Y55VaxDystlFcOrg1tcNpSo2CmtECL
         c0kRpZ0Z1q4VYPGgoKq+VTgK+TnSxr4xCCwqcijpJMfs5T39mVX4KMCS3eTTKtBNEAOj
         DgOA==
X-Gm-Message-State: AB4q+uFnMOaCrJ6qbehzhnW+uCMYQrCRDczB+xi6x8o/wWTz+AXw1Jxb
	yHzIWeaOkT21hNkmcjgaqATAT1w/oVLVGEMSFNhQGNpRmUrFOz1cS0O6HB9Vhgngs7oDBm/RCD3
	3VN12neZ20Z1cvhdgjqt8mj1jWnlef411qgAab8nVLAJLLSMTl5NMhB4pDlasN1xVV1W+5bbaQ0
	LPlAc6qUWuiJup9X6keIEapQTe63cH/Ck8vZXaGMFK
X-Gm-Gg: AZFdTZfBcLJyPjRCGQJpKSypy/5y0XvQOBpPuL8Y5SX6z6y2KJCPjqrT9KNWh0JpLWa
	h1GwKHr7pi9Pd4crPf4jqn7zPaah5b6eo+Ro8H2IvCs9XzKAtcLfZlvIYns7iFrghZyZ0ZZyYko
	3JFVNhnYH3uleQi+aPUhM40voE8FcgMwhCtSMMwRMlBjnk7B00E08Mnzk3FWgoE+Aza2x7
X-Received: by 2002:a05:6808:4fe7:b0:580:4716:df93 with SMTP id 5614622812f47-581f1ea17d6mr3942176b6e.37.1797459614346;
        Wed, 16 Dec 2026 14:20:14 -0800 (PST)
X-Received: by 2002:a05:6808:4fe7:b0:580:4716:df93 with SMTP id
 5614622812f47-581f1ea17d6mr3942157b6e.37.1797459613805; Wed, 16 Dec 2026
 14:20:13 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261203024246.30872-1-pengpeng@iscas.ac.cn>
In-Reply-To: <20261203024246.30872-1-pengpeng@iscas.ac.cn>
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:20:02 -0800
X-Gm-Features: Aa3M54oqGOTrRWFsdY6cPUnw3yS5Bm16xCh3Z98BNK-tn0Fuw-QsMSJCG__OWeM
Message-ID: <CAAVgOkKDj6GPEkZ59Dr6LET0oFpe9vQdFJyjcxsUXY9RdqHKVQ@mail.gmail.com>
Subject: Re: [PATCH v2] lib: utils: irqchip: handle IMSIC mask boundaries
To: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: opensbi@lists.infradead.org, Anup Patel <anup@brainfault.org>
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b230e9f cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8 a=JfrnYn6hAAAA:8 a=EUspDBNiAAAA:8
 a=z-fFh3cM4ca2k5jh6IUA:9 a=QEXdDO2ut3YA:10 a=TPnrazJqx2CeVZ-ItzZ-:22
 a=1CNFftbPRP8L7MoqJWF3:22
X-Proofpoint-GUID: SmH_47CSZkx13OXPoO8w16s88yFdP4vk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX7scf8a1MNUG3
 9DYCMmeMibywlaOZjL8M6nd5ycBpjOvp82IE34k99INtUme7Wfa+pMK5L3uSmvMFt7CI5DMHe1h
 zSyfproszch4EsUTk5InC/oKTWc4rB0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4OCBTYWx0ZWRfX/AdwoCttKbfO
 qmbRu/2rnTvtiHQ4oZBUyqO9+LX+QFnemPdGC+jTblPANQ8P4m6xJ/rSME2D50HV/OSt3FMtTdg
 SBS3IJRksAl0rm255Mrax4+7NIH51EKOJGOQ7J+YMXtVJl00PWk4wZNYZOWXjK0y+/dRXCUonaA
 +WyDIVpwLER87aTm545zfEpQN+FU7AL80hbBFSoHqHK4cChP2HPFl2ukq3e+RiXN5BNPvwkcSJt
 9EgquZT6MqCbmHqpxPpRk8wdxz2C+rCKyImB5NE+fazs9hA8Sw6FfAcm2lSlooxnfvYYhX3kIX6
 jWE3uTGB/tNnU++B5x6ithaR3gtZYwc47lyNlCa+Z4LTYsyGNmEm3/WfoJdwQhrilJeXrVOTBQ6
 lanHrSiVY+tSDA9thgy3bJeJgVL4zO64UGpnpQaqOKWkgaSnuQAuu8cAxcx7hHdjR3X5GD69K8O
 9LASeWxVRhtwXjvl5tQ==
X-Proofpoint-ORIG-GUID: SmH_47CSZkx13OXPoO8w16s88yFdP4vk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160088
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_142016_818839_DE2B325F 
X-CRM114-Status: GOOD (  29.65  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMiwgMjAyNiBhdCA2OjQz4oCvUE0gUGVuZ3BlbmcgSG91IDxwZW5ncGVuZ0Bp
c2Nhcy5hYy5jbj4gd3JvdGU6Cj4KPiBpbXNpY19kYXRhX2NoZWNrKCkgY29tcHV0ZXMgYW4gYWRk
cmVzcyBtYXNrIGJ5IHNoaWZ0aW5nIGEgb25lIHBhc3QgdGhlCj4gdG9wIG9mIHRoZSBmaWVsZCwg
d2hpY2ggaXMgdW5kZWZpbmVkIHdoZW4gdGhhdCBzaGlmdCBlcXVhbHMgdGhlIHdvcmQKPiBzaXpl
LiBJdCBhbHNvIHZhbGlkYXRlcyB0aGUgZ3JvdXAgc2hpZnQgd2hlbiBubyBncm91cCBmaWVsZCBl
eGlzdHMuCj4KPiBGb3JtIGd1ZXN0LCBoYXJ0IGFuZCBncm91cCBtYXNrcyB3aXRoIGEgY2hlY2tl
ZCBzYmlfbWFrZV9maWVsZF9tYXNrKCkKPiBoZWxwZXIuIEEgemVyby13aWR0aCBmaWVsZCBoYXMg
YW4gZW1wdHkgbWFzazsgbm9uLWVtcHR5IGZpZWxkcyBtdXN0IGZpdAo+IGluIHRoZSB3b3JkIGJl
Zm9yZSBHRU5NQVNLIGlzIHVzZWQuIFJldXNlIHRoZSBndWVzdCBtYXNrIHBsdXMgcGFnZQo+IG9m
ZnNldCBiaXRzIGZvciB0aGUgcmVnc2V0IHNpemUgYWxpZ25tZW50IGNoZWNrLiBFeGNsdWRlIHRo
ZSBwYWdlCj4gb2Zmc2V0IGZyb20gYWRkcmVzcyBjb21wYXJpc29ucyBhcyBiZWZvcmU7IHRob3Nl
IGNvbXBhcmlzb25zIGlkZW50aWZ5Cj4gdGhlIGZpeGVkIHBhcnQgb2YgdGhlIGFkZHJlc3MsIG5v
dCB0aGUgYWxpZ25tZW50IG9mIGVhY2ggcmVnc2V0Lgo+Cj4gRml4ZXM6IDlmNzM2Njk5NTlkZCAo
ImxpYjogdXRpbHMvaXJxY2hpcDogQWRkIElNU0lDIGxpYnJhcnkiKQo+IFNpZ25lZC1vZmYtYnk6
IFBlbmdwZW5nIEhvdSA8cGVuZ3BlbmdAaXNjYXMuYWMuY24+Cj4gLS0tCj4gQ2hhbmdlcyBzaW5j
ZSB2MToKPiBVc2UgdGhlIHNoYXJlZCBiaXRvcHMgaGVscGVyLCBmaWVsZC1zcGVjaWZpYyBuYW1l
cyBhbmQgR0VOTUFTSyBhcwo+IHN1Z2dlc3RlZCBieSBBbnVwLgo+IFByZXZpb3VzIHZlcnNpb246
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL29wZW5zYmkvMjAyNjA4MjcxMTU1MzQuNDk1MDktMS1w
ZW5ncGVuZ0Bpc2Nhcy5hYy5jbgo+Cj4gQ29kZXggYXNzaXN0ZWQgd2l0aCBwYXRjaCBwcmVwYXJh
dGlvbiBhbmQgcmV2aWV3Lgo+IFRoaXMgT3BlblNCSSByZXZpc2lvbiB3YXMgbm90IGJ1aWx0Lgo+
Cj4gIGluY2x1ZGUvc2JpL3NiaV9iaXRvcHMuaCAgfCAxNiArKysrKysrKysrKysKPiAgbGliL3V0
aWxzL2lycWNoaXAvaW1zaWMuYyB8IDYyICsrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tCj4gIDIgZmlsZXMgY2hhbmdlZCwgNDIgaW5zZXJ0aW9ucygrKSwgMzYg
ZGVsZXRpb25zKC0pCj4KPiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9zYmkvc2JpX2JpdG9wcy5oIGIv
aW5jbHVkZS9zYmkvc2JpX2JpdG9wcy5oCj4gaW5kZXggZDc4MjVlODFlYTA1ZmIxOWEzN2E3NDkz
OTQwYTNhZTMyZGJkMTIxZi4uNTE5NzhjODQ2ZWI0NzJhNzg3YmMxNzYzMWI2MGFkODM4YzI4NmE3
NSAxMDA2NDQKPiAtLS0gYS9pbmNsdWRlL3NiaS9zYmlfYml0b3BzLmgKPiArKysgYi9pbmNsdWRl
L3NiaS9zYmlfYml0b3BzLmgKPiBAQCAtMTAsNiArMTAsNyBAQAo+ICAjaWZuZGVmIF9fU0JJX0JJ
VE9QU19IX18KPiAgI2RlZmluZSBfX1NCSV9CSVRPUFNfSF9fCj4KPiArI2luY2x1ZGUgPHNiaS9z
YmlfZXJyb3IuaD4KPiAgI2luY2x1ZGUgPHNiaS9zYmlfdHlwZXMuaD4KPgo+ICAjZGVmaW5lIEJJ
VFNfUEVSX0xPTkcgICAgICAgICAgKDggKiBfX1NJWkVPRl9MT05HX18pCj4gQEAgLTM3LDYgKzM4
LDIxIEBACj4KPiAgI2RlZmluZSBHRU5NQVNLX1VMTChoLCBsKSBcCj4gICAgICAgICAoKCh+MFVM
TCkgLSAoMVVMTCA8PCAobCkpICsgMSkgJiAofjBVTEwgPj4gKEJJVFNfUEVSX0xPTkdfTE9ORyAt
IDEgLSAoaCkpKSkKPiArCj4gKy8qIEZvcm0gYSBzaGlmdGVkIGZpZWxkIG1hc2sgd2l0aG91dCBz
aGlmdGluZyBieSB0aGUgd29yZCBzaXplLiAqLwo+ICtzdGF0aWMgaW5saW5lIGludCBzYmlfbWFr
ZV9maWVsZF9tYXNrKHUzMiBiaXRzLCB1MzIgc2hpZnQsIHVuc2lnbmVkIGxvbmcgKm1hc2spCj4g
K3sKPiArICAgICAgIGlmICghYml0cykgewo+ICsgICAgICAgICAgICAgICAqbWFzayA9IDA7Cj4g
KyAgICAgICAgICAgICAgIHJldHVybiAwOwo+ICsgICAgICAgfQo+ICsgICAgICAgaWYgKHNoaWZ0
ID49IEJJVFNfUEVSX0xPTkcgfHwgYml0cyA+IEJJVFNfUEVSX0xPTkcgLSBzaGlmdCkKPiArICAg
ICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4gKwo+ICsgICAgICAgKm1hc2sgPSBHRU5N
QVNLKHNoaWZ0ICsgYml0cyAtIDEsIHNoaWZ0KTsKPiArICAgICAgIHJldHVybiAwOwo+ICt9Cj4g
Kwo+ICAvKioKPiAgICogc2JpX2ZmcyAtIGZpbmQgZmlyc3QgKGxlc3Mtc2lnbmlmaWNhbnQpIHNl
dCBiaXQgaW4gYSBsb25nIHdvcmQuCj4gICAqIEB3b3JkOiBUaGUgd29yZCB0byBzZWFyY2gKPiBk
aWZmIC0tZ2l0IGEvbGliL3V0aWxzL2lycWNoaXAvaW1zaWMuYyBiL2xpYi91dGlscy9pcnFjaGlw
L2ltc2ljLmMKPiBpbmRleCA0MWNmYWRlYjk4MmQ5ZjA0YjAxYzYyMzU5N2Q1YjkxZmUzOTJkZjA5
Li5lMjRkODBiMmY4N2ZiZDI4MjU5NDA1MzY1OTVkOTUxYTZjYzU1MGUwIDEwMDY0NAo+IC0tLSBh
L2xpYi91dGlscy9pcnFjaGlwL2ltc2ljLmMKPiArKysgYi9saWIvdXRpbHMvaXJxY2hpcC9pbXNp
Yy5jCj4gQEAgLTExLDYgKzExLDcgQEAKPiAgI2luY2x1ZGUgPHNiaS9yaXNjdl9hc20uaD4KPiAg
I2luY2x1ZGUgPHNiaS9yaXNjdl9pby5oPgo+ICAjaW5jbHVkZSA8c2JpL3Jpc2N2X2VuY29kaW5n
Lmg+Cj4gKyNpbmNsdWRlIDxzYmkvc2JpX2JpdG9wcy5oPgo+ICAjaW5jbHVkZSA8c2JpL3NiaV9j
b25zb2xlLmg+Cj4gICNpbmNsdWRlIDxzYmkvc2JpX2Nzcl9kZXRlY3QuaD4KPiAgI2luY2x1ZGUg
PHNiaS9zYmlfZG9tYWluLmg+Cj4gQEAgLTMwMiw4ICszMDMsMTAgQEAgc3RhdGljIGludCBpbXNp
Y193YXJtX2lycWNoaXBfaW5pdChzdHJ1Y3Qgc2JpX2lycWNoaXBfZGV2aWNlICpkZXYpCj4KPiAg
aW50IGltc2ljX2RhdGFfY2hlY2soc3RydWN0IGltc2ljX2RhdGEgKmltc2ljKQo+ICB7Cj4gLSAg
ICAgICB1MzIgaSwgdG1wOwo+IC0gICAgICAgdW5zaWduZWQgbG9uZyBiYXNlX2FkZHIsIGFkZHIs
IG1hc2s7Cj4gKyAgICAgICB1bnNpZ25lZCBsb25nIGd1ZXN0X21hc2ssIGhhcnRfbWFzaywgZ3Jv
dXBfbWFzazsKPiArICAgICAgIHVuc2lnbmVkIGxvbmcgZml4ZWRfbWFzaywgYmFzZV9hZGRyLCBh
ZGRyOwo+ICsgICAgICAgdTMyIGk7Cj4gKyAgICAgICBpbnQgcmM7Cj4KPiAgICAgICAgIC8qIFNh
bml0eSBjaGVja3MgKi8KPiAgICAgICAgIGlmICghaW1zaWMgfHwKPiBAQCAtMzExLDI3ICszMTQs
MjQgQEAgaW50IGltc2ljX2RhdGFfY2hlY2soc3RydWN0IGltc2ljX2RhdGEgKmltc2ljKQo+ICAg
ICAgICAgICAgIChJTVNJQ19NQVhfSUQgPCBpbXNpYy0+bnVtX2lkcykpCj4gICAgICAgICAgICAg
ICAgIHJldHVybiBTQklfRUlOVkFMOwo+Cj4gLSAgICAgICB0bXAgPSBCSVRTX1BFUl9MT05HIC0g
SU1TSUNfTU1JT19QQUdFX1NISUZUOwo+IC0gICAgICAgaWYgKHRtcCA8IGltc2ljLT5ndWVzdF9p
bmRleF9iaXRzKQo+IC0gICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZBTDsKPiAtCj4gLSAg
ICAgICB0bXAgPSBCSVRTX1BFUl9MT05HIC0gSU1TSUNfTU1JT19QQUdFX1NISUZUIC0KPiAtICAg
ICAgICAgICAgIGltc2ljLT5ndWVzdF9pbmRleF9iaXRzOwo+IC0gICAgICAgaWYgKHRtcCA8IGlt
c2ljLT5oYXJ0X2luZGV4X2JpdHMpCj4gLSAgICAgICAgICAgICAgIHJldHVybiBTQklfRUlOVkFM
Owo+IC0KPiAtICAgICAgIHRtcCA9IEJJVFNfUEVSX0xPTkcgLSBJTVNJQ19NTUlPX1BBR0VfU0hJ
RlQgLQo+IC0gICAgICAgICAgICAgaW1zaWMtPmd1ZXN0X2luZGV4X2JpdHMgLSBpbXNpYy0+aGFy
dF9pbmRleF9iaXRzOwo+IC0gICAgICAgaWYgKHRtcCA8IGltc2ljLT5ncm91cF9pbmRleF9iaXRz
KQo+IC0gICAgICAgICAgICAgICByZXR1cm4gU0JJX0VJTlZBTDsKPiArICAgICAgIHJjID0gc2Jp
X21ha2VfZmllbGRfbWFzayhpbXNpYy0+Z3Vlc3RfaW5kZXhfYml0cywgSU1TSUNfTU1JT19QQUdF
X1NISUZULAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICZndWVzdF9tYXNrKTsK
PiArICAgICAgIGlmIChyYykKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+ICsgICAgICAg
cmMgPSBzYmlfbWFrZV9maWVsZF9tYXNrKGltc2ljLT5oYXJ0X2luZGV4X2JpdHMsCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgSU1TSUNfTU1JT19QQUdFX1NISUZUICsgaW1zaWMt
Pmd1ZXN0X2luZGV4X2JpdHMsCj4gKyAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgJmhh
cnRfbWFzayk7Cj4gKyAgICAgICBpZiAocmMpCj4gKyAgICAgICAgICAgICAgIHJldHVybiByYzsK
Pgo+IC0gICAgICAgdG1wID0gSU1TSUNfTU1JT19QQUdFX1NISUZUICsgaW1zaWMtPmd1ZXN0X2lu
ZGV4X2JpdHMgKwo+IC0gICAgICAgICAgICAgaW1zaWMtPmhhcnRfaW5kZXhfYml0czsKPiAtICAg
ICAgIGlmIChpbXNpYy0+Z3JvdXBfaW5kZXhfc2hpZnQgPCB0bXApCj4gLSAgICAgICAgICAgICAg
IHJldHVybiBTQklfRUlOVkFMOwo+IC0gICAgICAgdG1wID0gaW1zaWMtPmdyb3VwX2luZGV4X2Jp
dHMgKyBpbXNpYy0+Z3JvdXBfaW5kZXhfc2hpZnQgLSAxOwo+IC0gICAgICAgaWYgKHRtcCA+PSBC
SVRTX1BFUl9MT05HKQo+ICsgICAgICAgaWYgKGltc2ljLT5ncm91cF9pbmRleF9iaXRzICYmCj4g
KyAgICAgICAgICAgaW1zaWMtPmdyb3VwX2luZGV4X3NoaWZ0IDwgSU1TSUNfTU1JT19QQUdFX1NI
SUZUICsKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBpbXNpYy0+Z3Vl
c3RfaW5kZXhfYml0cyArIGltc2ljLT5oYXJ0X2luZGV4X2JpdHMpCj4gICAgICAgICAgICAgICAg
IHJldHVybiBTQklfRUlOVkFMOwo+ICsgICAgICAgcmMgPSBzYmlfbWFrZV9maWVsZF9tYXNrKGlt
c2ljLT5ncm91cF9pbmRleF9iaXRzLCBpbXNpYy0+Z3JvdXBfaW5kZXhfc2hpZnQsCj4gKyAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgJmdyb3VwX21hc2spOwo+ICsgICAgICAgaWYgKHJj
KQo+ICsgICAgICAgICAgICAgICByZXR1cm4gcmM7Cj4KPiAgICAgICAgIC8qCj4gICAgICAgICAg
KiBOdW1iZXIgb2YgaW50ZXJydXB0IGlkZW50aXRpZXMgc2hvdWxkIGJlIDEgbGVzcyB0aGFuCj4g
QEAgLTM0NSwyNCArMzQ1LDE0IEBAIGludCBpbXNpY19kYXRhX2NoZWNrKHN0cnVjdCBpbXNpY19k
YXRhICppbXNpYykKPiAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FSU5WQUw7Cj4KPiAgICAg
ICAgIC8qIE1hdGNoIHBhdHRlciBvZiBlYWNoIHJlZ3NldCAqLwo+IC0gICAgICAgYmFzZV9hZGRy
ID0gaW1zaWMtPnJlZ3NbMF0uYWRkcjsKPiAtICAgICAgIGJhc2VfYWRkciAmPSB+KCgxVUwgPDwg
KGltc2ljLT5ndWVzdF9pbmRleF9iaXRzICsKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICBpbXNpYy0+aGFydF9pbmRleF9iaXRzICsKPiAtICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICBJTVNJQ19NTUlPX1BBR0VfU0hJRlQpKSAtIDEpOwo+IC0gICAgICAgYmFzZV9hZGRy
ICY9IH4oKCgxVUwgPDwgaW1zaWMtPmdyb3VwX2luZGV4X2JpdHMpIC0gMSkgPDwKPiAtICAgICAg
ICAgICAgICAgICAgICAgICBpbXNpYy0+Z3JvdXBfaW5kZXhfc2hpZnQpOwo+ICsgICAgICAgZml4
ZWRfbWFzayA9IH4oZ3JvdXBfbWFzayB8IGhhcnRfbWFzayB8IGd1ZXN0X21hc2sgfAo+ICsgICAg
ICAgICAgICAgICAgICAgICAgKElNU0lDX01NSU9fUEFHRV9TWiAtIDEpKTsKPiArICAgICAgIGJh
c2VfYWRkciA9IGltc2ljLT5yZWdzWzBdLmFkZHIgJiBmaXhlZF9tYXNrOwo+ICAgICAgICAgZm9y
IChpID0gMDsgaSA8IElNU0lDX01BWF9SRUdTICYmIGltc2ljLT5yZWdzW2ldLnNpemU7IGkrKykg
ewo+IC0gICAgICAgICAgICAgICBtYXNrID0gKDFVTCA8PCBpbXNpYy0+Z3Vlc3RfaW5kZXhfYml0
cykgKiBJTVNJQ19NTUlPX1BBR0VfU1o7Cj4gLSAgICAgICAgICAgICAgIG1hc2sgLT0gMVVMOwo+
IC0gICAgICAgICAgICAgICBpZiAoaW1zaWMtPnJlZ3NbaV0uc2l6ZSAmIG1hc2spCj4gKyAgICAg
ICAgICAgICAgIGlmIChpbXNpYy0+cmVnc1tpXS5zaXplICYgKGd1ZXN0X21hc2sgfCAoSU1TSUNf
TU1JT19QQUdFX1NaIC0gMSkpKQo+ICAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBTQklf
RUlOVkFMOwo+Cj4gLSAgICAgICAgICAgICAgIGFkZHIgPSBpbXNpYy0+cmVnc1tpXS5hZGRyOwo+
IC0gICAgICAgICAgICAgICBhZGRyICY9IH4oKDFVTCA8PCAoaW1zaWMtPmd1ZXN0X2luZGV4X2Jp
dHMgKwo+IC0gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgaW1zaWMtPmhh
cnRfaW5kZXhfYml0cyArCj4gLSAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICBJTVNJQ19NTUlPX1BBR0VfU0hJRlQpKSAtIDEpOwo+IC0gICAgICAgICAgICAgICBhZGRyICY9
IH4oKCgxVUwgPDwgaW1zaWMtPmdyb3VwX2luZGV4X2JpdHMpIC0gMSkgPDwKPiAtICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgIGltc2ljLT5ncm91cF9pbmRleF9zaGlmdCk7Cj4gKyAgICAg
ICAgICAgICAgIGFkZHIgPSBpbXNpYy0+cmVnc1tpXS5hZGRyICYgZml4ZWRfbWFzazsKPiAgICAg
ICAgICAgICAgICAgaWYgKGJhc2VfYWRkciAhPSBhZGRyKQo+ICAgICAgICAgICAgICAgICAgICAg
ICAgIHJldHVybiBTQklfRUlOVkFMOwo+ICAgICAgICAgfQo+Cj4gYmFzZS1jb21taXQ6IGQwMTM5
ZWRmMzE2OGJiNjNkZjliMmE0OTllOTAzMWExYThlZGQ2NWUKPgo+Cj4gLS0KPiBvcGVuc2JpIG1h
aWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0dHA6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKTEdUTQoKUmV2aWV3ZWQtYnk6
IFBhd2FuZGVlcCBPemEgPHBhd2FuZGVlcC5vemFAb3NzLnF1YWxjb21tLmNvbT4KCi0tIApvcGVu
c2JpIG1haWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3Rz
LmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
