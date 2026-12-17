Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15352606A32E
	for <opensbi@archiver.kernel.org>; Thu, 17 Dec 2026 20:49:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=i/tjkzG+;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P8H8N0jL;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LqhydOnI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8jilCV9+gyBIxrIfcWpFBGl9+nyotJ1iNcQDe3ix6ew=; b=i/tjkzG+Okgay9sqi5i5p6d84q
	tPW9kVWTI09xxsrYeztpvwBQfmDkkqkNc1XkUGwgiym9HjVr3xz6Z91fQDbJoT0M9Su0rmkf53xoN
	MibS3R/0b/tXos7DfBPiKgDPVF8HAWjPh+SCd3D4UWr4txg+mY5FMQ3JvtMG6cF6cER1t7vywQLPh
	7k6Mv7GHaZqTQwbAcxVvQQuWRT8M0kdFSHYRoK0KruhvBy2waHrSk7G05HPpuYvfE73Gjo4PZb3h6
	RJ842TTFT6lI1NsXa/bNf/mCD2DPNOKAyPUu+r3zmTCsz+R23LZd/IUPWTD8kYwbQllso4jKuAt9i
	SFyaj7XQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIPw-00000000OzP-1SvB;
	Thu, 17 Dec 2026 20:49:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeIPu-00000000Oyw-2Afu
	for opensbi@lists.infradead.org;
	Thu, 17 Dec 2026 20:49:35 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaGKt4040690
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 20:49:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GyHmzAh3heQHA5sN/8CLTSqLA2xrpdbr54Mp7i0eVr4=; b=P8H8N0jLBBeyqE1m
	juJ0acJ68AVVRDSPHOt8fal9etb2RA3xxQ/SIHJVAGq4DDwAWmQAz2miQtuKpgT0
	dxSYjzTohM1pW30yPbSCEQyxjftgqaD1N6Hw/MgbsTmVQB/d0QHgb5jaueB9SHqm
	LTlWZ0eG0gUyVEGoI4cqKfra9pvw5qKsZNhXV/K+DFB6VcR4Dp1j7jTc3dtW7BvJ
	2m9NZ4p6+I/fKcq1WEkuiTGxlijGJrEO7ijLot8ks3v8uQC+UlPGwjZKa8/c2nc7
	LB8m6wTjUn9062+7jzFPKg/Y7lqnxI2JT+aqSb94JuHfCBtJUsffjNCYhLl+nZna
	uANwQg==
Received: from mail-oa1-f69.google.com (mail-oa1-f69.google.com [209.85.160.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwsqyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 20:49:34 +0000 (GMT)
Received: by mail-oa1-f69.google.com with SMTP id 586e51a60fabf-4cf8e45c10fso1294669fac.3
        for <opensbi@lists.infradead.org>; Thu, 17 Dec 2026 12:49:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797540573; cv=none;
        d=google.com; s=arc-20260327;
        b=KbpyAyPNcPKhuaczQ/ZpUj9VTLFTSwrnKGTadtAx/DyupeBk+0ydc9AQtLXI4bE1RV
         +eRLdVJynp/znYDZSujO1HmfFbZig1M5Yo1Xy8rAykhpZjQbxjs1E0QaUOMMUMwqkmJz
         dkwl1KE/n61UpvcjoWCgJxQ0VVxIFma34crN8CdELJjHbQGWF1GZkz/8ihZIau4VPSli
         4j8EJmMTahzBbzljHdVQaMMufmbEgow/u41pSOM2pdhIbHmx14IjGCfc39L93sRfb6M6
         e7Rt5wEgq34X8+mJ4Mnd0LgsTwGiIU3noDnhqW9KAMIvYYk0d+IdCMHCwdePOBzvx7jH
         ewog==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=GyHmzAh3heQHA5sN/8CLTSqLA2xrpdbr54Mp7i0eVr4=;
        fh=HAdGGVKnHARgIk37T8Q2pnxTS3sMk5kAREptPczSe40=;
        b=Rz5vsgEAKoPYWH6OTszPtynygkm3tnU1GpyY6fetFhZ+qVzPyO5e/lmEgnzWI1+AJu
         4y7fhSJixNk0rj/766VEi6aG/Lur+XcOCA4qmNPe5UOjhMvkK544thVNOUSqLPLOgbRV
         dbAKOjpyWd6WSASTLBaq2Hje+zbuo/unM/4HdLF2vVE57wnjTJ6mmA9k6fS2hj2sFB1M
         9fjsM7V7snKYxOQ1u3sEkf38cWf7zW5n7qgpH7BgG4TzBbhssxxuwaMe8oNiLSn9TaD/
         +BgCtkpbBqrIoimCb/CBPpe3jWb7Hiqig99A5mm4bAYGvPocCMgPKtTem9NoHpaNoxD6
         JW5Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797540573; x=1798145373; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyHmzAh3heQHA5sN/8CLTSqLA2xrpdbr54Mp7i0eVr4=;
        b=LqhydOnIutHrskgtFl0Vp/dUqGzTdolOb3ZFISMKl0Xx6gdyhQJjYu4VUu+2bq5bEX
         c12toR7R27pfWhQ2//hEtT2BxH3rzwpNTS4obLequz/XvoPPyha+cFDnrJL5mItqWwis
         jF7VRsUvcPnmvTh731fhNL5HZtmvXnv49mAfI2IMNAS6NJRn9KKOcvYKtvdVKgh684eS
         8aoR8c/g/DzuCeUlxToOlHyT0TRtNhhHyrbkqVQjqSvYfN8o7pCbJhg5EIrJVFzZIVpL
         A6Z2Va0HyjUbh5kbKZp6oBEoW8kHjycP+mRcQMYeeHIp8bMxlYsWehfhh9gvuu7PfOVx
         fVVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797540573; x=1798145373;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyHmzAh3heQHA5sN/8CLTSqLA2xrpdbr54Mp7i0eVr4=;
        b=Do9YFW15PoyONbE9zOdhOZwQjf7pnba5VZb08eVqab6RZiqN48DdP0MJ23wed+DeVN
         dxpWFK44upZfyUFk6Hapy++ZwDJFbTRV3RfJi3/smfAuRUQh0N2nMfMhI+iM5nzmVs0N
         t5xVuAj8tRrw9TsNr4uxkYr3oKve7a6KX7qLqA7Mqn3T7UvBEf2YRSIaQu3r+N9JpwYN
         rYmN1mxhFM3AQU9GaIY8pthdJKqlKmOsnbeeCCbHab+wYf7rNp4UeLdnfBUmbA58pJcb
         4T52LWr0uieS+jG4HLFXAll5+MkMgsU2uTjUNh7auSmbJHL4bLtEPDSveerOyCLyeBhD
         ahDQ==
X-Gm-Message-State: AB4q+uE2QhNE08qk8e0mlQBobIzrQ18PL2EeViDPxgKN+qvYHwUtbT1d
	KT22Q3+LwYZ99vu6A1edykStlaQGuc4Ps/daMG5TAfU6+QY8WW1f6h+9GuW8RkP2gavncDc3x6e
	d9rbuR5zfvy60nA9wPpQJ5fzkxCwO0JCwjusVgDFZb3Vj1oH9oImWIRpiuBYVYMME0EnJL/SxMs
	dPjBczUoi2zflFduIKabheKYBY53YYzvKMsQu/9e6M9v7vbSaE
X-Gm-Gg: AZFdTZd5Ej8eIxAgL28MK3hfswK7isOtZYHY943GEw0AlqzLtOKboPgYw7HKPcIi12O
	Epmyvvjv2tKcnulxZ060CeHS3v2dQNqv7njzCR/AN39SYzOCDY7Dy+nVAl0aQOJGGhz9BpEdtYg
	6hrPhnUcZSuv+PA6TJJHN9fgtHuG+qM5En6aKNXV3DiUqSX9psJGOdudvwBUnVWSescJ06
X-Received: by 2002:a05:6870:d3cd:b0:507:af8d:9433 with SMTP id 586e51a60fabf-50c8dd3d640mr2347244fac.16.1797540573219;
        Thu, 17 Dec 2026 12:49:33 -0800 (PST)
X-Received: by 2002:a05:6870:d3cd:b0:507:af8d:9433 with SMTP id
 586e51a60fabf-50c8dd3d640mr2347230fac.16.1797540572745; Thu, 17 Dec 2026
 12:49:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215005833.33421-1-liuruibb0811@gmail.com>
 <CAAVgOkJR3yYRN_Bqo2jaQAAATQBEQxBbQL3YHY6nUaDV56abUQ@mail.gmail.com>
 <20261216100414.170208-1-liuruibb0811@gmail.com> <CAAVgOkJradO7Dd0sMn0OZDKDRNn_y1mc5sp-pKhDRmLGsuz-Tg@mail.gmail.com>
 <20261217101703.9424-1-liuruibb0811@gmail.com>
In-Reply-To: <20261217101703.9424-1-liuruibb0811@gmail.com>
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:49:22 -0800
X-Gm-Features: Aa3M54qJyAb3puMLwJNPe60vpWNeUOWL9YZNiR35oITb_FJG4qO3HCJnjfj9hZ0
Message-ID: <CAAVgOk+64qjB3mwmOevR2WKD8EwjqPiCGBfgdKi=635oZQVMNg@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mpxy: Fix RPMI bridge source driver matching
To: Rui Liu <liuruibb0811@gmail.com>
Cc: opensbi@lists.infradead.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX+zJOxmV7IVnk
 VX5HlZUo0OiS3nEzaIojFm/FZNKS2+Kj+rOmkx2YooncvUzErZPG9W929gUKAXvfiDdEZpintsl
 4xvB/kwdtG6PokB+8jYpNqdMnsQm0AU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA4MiBTYWx0ZWRfX5LTov1fjz+PU
 WH7lD46g9RP3CrMhtV1tT3gD66x6I+n3nKtMs8mDG17EKuzSkV5k9LknEGpal1cz2EZJ+SDW60P
 UnAfaOQqoni7CD5H5x+4/NFxzETXMMa6JoeaWckb9tJRZOtX6o99zwhu3iOtye2tH25qjBliH7h
 /IfQqD0hMDtabvwfQ9g8iC/GmTpy/gWLMskGx3UjIzsU/j7uP6FZfvZT9z8HWefWEm5+etI/Nhf
 Z3W29NupvvSwAm9kN3hGDmB+6fYrHIeZSyB+Umjxm3YAmsKo50VP1tTY0E4nS57ashKHVhW/Eiw
 B6nTkZJmduujCJzc8xXqN9k/zfqquu1eDNs9r9XapJst3afpWONRWubKcySS4nYxOmY02sZpkdA
 PahLvmat+LUWoTbNFf1PzyEfZdVOhwlxOYoq/nLAm2ExFVUA3d6mRDceZugO4WHIUcHJEn5yjNj
 LuO2wTk0QDriUk9NsVQ==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b244ade cx=c_pps
 a=zPxD6eHSjdtQ/OcAcrOFGw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8 a=SzKnSd2bqfUFqrL24ccA:9
 a=QEXdDO2ut3YA:10 a=y8BKWJGFn5sdPF1Y92-H:22
X-Proofpoint-GUID: LchSSRg4SDl8qtFNyqT49OkylyInoQzV
X-Proofpoint-ORIG-GUID: LchSSRg4SDl8qtFNyqT49OkylyInoQzV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1015 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170082
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_124934_557481_1990F24C 
X-CRM114-Status: GOOD (  17.82  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMTcsIDIwMjYgYXQgMjoxN+KAr0FNIFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBn
bWFpbC5jb20+IHdyb3RlOgo+Cj4gSGkgT3phLAo+Cj4gVGhhbmtzIGZvciBzaGFyaW5nIHlvdXIg
RFQgY29uZmlndXJhdGlvbi4KPgo+IEkgcmV0ZXN0ZWQgT3BlblNCSSBtYXN0ZXIgKDQyNmE3ZTJj
OWFlMikgd2l0aCB0aGUgZ2VuZXJpYyBkZWZjb25maWcuCj4gQm90aCBicmlkZ2Ugb3B0aW9ucyB3
ZXJlIGVuYWJsZWQsIGFuZCB0aGUgTU0gc291cmNlIGRyaXZlciB3YXMgaW4KPiB0aGUgZ2VuZXJh
dGVkIGFycmF5Lgo+Cj4gSSB1c2VkIHlvdXIgYnJpZGdlIG5vZGUgb24gUUVNVSBzaWZpdmVfdSB3
aXRoIHR3byBiYXJlLW1ldGFsIFMtbW9kZQo+IGFwcGxpY2F0aW9ucyBzaGFyaW5nIGhhcnQgMS4g
Qm90aCBzdWNjZXNzZnVsbHkgc2V0IHVwIE1QWFkgc2hhcmVkCj4gbWVtb3J5LiBPbiBib3RoIFJW
MzIgYW5kIFJWNjQsIEdFVF9DSEFOTkVMX0lEUygwKSByZXR1cm5lZCBjaGFubmVsIDIKPiBpbiB0
aGUgZGVzdGluYXRpb24gZG9tYWluIGFuZCBubyBjaGFubmVscyBpbiB0aGUgc291cmNlIGRvbWFp
bi4KPgo+IEkgY2hhbmdlZCBvbmx5IHRoZSBNTSBkcml2ZXIgdG8gdXNlIHN0cnVjdCBzYmlfcnBt
aV9icmlkZ2Vfc3JjIGFuZAo+IGl0cyB0d28tYXJndW1lbnQgcHJvYmUsIGxlYXZpbmcgdGhlIGJy
aWRnZSBhbmQgaXRzIGNhcnJheSB1bmNoYW5nZWQuCj4gVGhlIHNvdXJjZSBkb21haW4gdGhlbiBz
YXcgY2hhbm5lbCAxLCBhbmQgdHdvIGNvbnNlY3V0aXZlIE1NCj4gQ09NTVVOSUNBVEUgcmVxdWVz
dHMgc3VjY2VlZGVkIG9uIGJvdGggYXJjaGl0ZWN0dXJlcy4KPgo+IFdvdWxkIHlvdSBiZSBvcGVu
IHRvIHRoaXMgc21hbGxlciBjaGFuZ2UgZm9yIHRoZSBuZXh0IHJldmlzaW9uIG9mCj4gbXkgcGF0
Y2g/Cj4KPiBSZWdhcmRzLAo+IFJ1aQoKSSBhbSBub3Qgc3VyZSB3aGF0IGlzIGdvaW5nIG9uIHNp
bmNlIGl0IHdvcmtzIGZvciBtZS4gYnV0IGNhbiB5b3UgcG9zdAp5b3VyIG5ldyBNTSBwYXRjaCA/
IEkgd2lsbCB0cnkgdG8gaGF2ZSBhIGxvb2sgIQoKUmVnYXJkcywKT3phLgoKLS0gCm9wZW5zYmkg
bWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5m
cmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
