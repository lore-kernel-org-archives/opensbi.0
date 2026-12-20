Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D9F606A31A
	for <opensbi@archiver.kernel.org>; Sun, 20 Dec 2026 19:43:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JejKcs44;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AD7QBXh0;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EbiLyD9e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oJKHFyXoMNrAqczDFuurkf7Q6d43m5VOcgqEIhELcew=; b=JejKcs44oOmsRSNNc0Lin6T3iF
	eVYrJqc5WBy5ZAFw3FtQgq7Ol6PJz+RFILLl7V/7aR+/pvN+ntI5T19cN46T5seGh9MKBdsh9pUWK
	YmesyyI8+aCJafyr8WIsaKMLbcBAl9GF8NVGeHW1Z8x8y5u0HR5uaEUyfy5mYs7UDnbACwEGPr5/x
	d0E6qBhejnqkvRmQOvSPFUNs9M0radXotJwtgFVe1axi3ruErescvauU/I+qq5zE49Hs+aSgV0dqh
	PUebg6wZoX8YT9Pb0xnpYlYsyFNOBt2mmZLPee0SUANFDVPutaF2Ib9p34NFAEg76J4IW33AXi2oZ
	2fvEc32g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMoS-00000006ke4-2LpW;
	Sun, 20 Dec 2026 19:43:20 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfMoP-00000006kdd-3Q95
	for opensbi@lists.infradead.org;
	Sun, 20 Dec 2026 19:43:19 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BKHpGRU3182002
	for <opensbi@lists.infradead.org>; Sun, 20 Dec 2026 19:43:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	QW6ib/78qt5G3nJF1z73l9EuJ0C5BlLF1MRD5ucTkQc=; b=AD7QBXh0SAbXZUOh
	8qIc+czph1vDF/ypmSKGfQGOtC9ZkU5q9x/GfsGPNVqTRBbGEsJmH6bKtYZBGESG
	Dc/7S9nJrJpuR5RhP+VMQEjjNm0EsU1rHWEOciBuBbp7E3b+B/V0X723WQ3yjAFV
	BKV0zloE+uczXP0Nf9kV0b8QXwGgTnbWu7TTJY+VLzXRVeULoQbizUKvO6hJJY1s
	PzXrGtnyFGrcNkexKfpWr0SsdIGaG2C8ze1KrrOOonoW9NOW0JTvBiH/XgjDzznP
	gYyCIEMnsXntOWrHIJKuuOWPOA/DRQQsMG0LDgR6W9RkbpHY1IWIEDB/7E905Zcp
	fspMWA==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79uhfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <opensbi@lists.infradead.org>; Sun, 20 Dec 2026 19:43:16 +0000 (GMT)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-72738a1be9aso4255332eaf.1
        for <opensbi@lists.infradead.org>; Sun, 20 Dec 2026 11:43:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797795795; cv=none;
        d=google.com; s=arc-20260327;
        b=i4oHQ1RdsKltKszD0wtVRG0puzCERXpENR7M2G0k6o6i6cmwOLh5TcJexeIKmKnCg0
         mwp9zyt71nlmX2HaUN89H8Z0ays+ZKijqUo+U7ZWk+OemNmPw/nRdNT12B9ha+4Umgfq
         DK9suPFhp72DfUlWknxY9a+jtpk8QI4lsZen/FgfIQyAHpEa+a8ZHQYRm6YJgXcxmaOO
         4plGdDc5Ns5pRMYN/gpCDwvruh5r+sl7Me56mm+XqSuOgmsTeRjaYyN9L8/0VNa1jY79
         mcT9wlCniu8kSeSdlADIQ7ABb3459WCX54JF1dRrlVRouI/JIK1ZXjdWtElD9Z7QJSB3
         YCzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QW6ib/78qt5G3nJF1z73l9EuJ0C5BlLF1MRD5ucTkQc=;
        fh=HAdGGVKnHARgIk37T8Q2pnxTS3sMk5kAREptPczSe40=;
        b=Y5a8gr0EKf0W3RckZrZWMn/83+XiiIkSifrrmHG0mHanExoMYs6Ap14jOMMGfTpMkf
         7JzCdhRYH9oWT+JSPrkIJ/hUIrzZ77jKaxltDDTpIUvASeS8/rafpcxZfIpDivMFZhg4
         BZX+Si0e3qrcKqBpzuEzWD++VlCRitWZSEmwM0631V38a9rlUKbfTmQdrbJcId9NbPn1
         MsB690AIkzDRlZVAIC2dV/J0Q/gkTto+Ym0JhT9xELACstCfnAbq78pJRcJIxpI85uXh
         Tflrw4CcixawXXy9uW8PYN7/hodEBilcCQiEcKEA2lYmHACAZPEQKqLxn11ptySSsrum
         PCqA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797795795; x=1798400595; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QW6ib/78qt5G3nJF1z73l9EuJ0C5BlLF1MRD5ucTkQc=;
        b=EbiLyD9erdsbC3iE9FuwZJgJIoNKAA81Da4Gwh7ZMWpevYucnepkamxBTDgjozn3q7
         z/2gtU2oJqEDw19Z8SLm/IBJzwDMxK5VX8kE5FT8OzoJKOCUm+31ykP2kIOWWu43YfdJ
         bqAwcPkZuxrlYwELvVgd8Lwbzqi1beh0wfimdG9QVlgEMN2/4QroNDneHFWXknCq5rbk
         Tlhlj3l7xFmiKYITU9nhYQSOwRDI7b5P7TJFwqq/KBG0u/tOjcbmmtujDn+EYwe8eR5h
         PH5mzHe01FkvYEg8V3ojdPzQFMeAVvfImZI2xebqHW2z0V3+HGRIsjaOi01cGdJmx9JU
         NABQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797795795; x=1798400595;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QW6ib/78qt5G3nJF1z73l9EuJ0C5BlLF1MRD5ucTkQc=;
        b=Qw4HtLBrk0MHfgQ2mD/9C40j6NrF1UuWvG66RowQIPNlm3t0nU0JMwtXUXNUW4kF3+
         zu88NI/127fUwTwUIb3fAJfahRy2aQubabZtmtgkoRZPBuSiHdGccTgt/2X2DmMcY3Pg
         FcH5kdpXGH4hxGdGlafhOzAF6JoliLEIKNOeiU0XDe4wV80+Qb9p68Q8Sf95Pnn3RVSR
         FqtYV5mCItbNmG/vGEnmOEdDGVA94Q+7Gy8IYXlofd9LeZt1AvD+xhOJhpFgZvW86ZhY
         TsKLcbARyfax6WnX4LxZFXdYyFrWhAl0sVdItuglG164HdL9vosKD5btSMt0y+U00u4X
         nQNA==
X-Gm-Message-State: AB4q+uETqeZjmjifHNUl/PzOZVla/VNlX8gtsAdQCsThmPhLrnIeTf/n
	rXCgE9hpuORfEZ/T3IGDEbtEp3D0aR12b9jzAn1dQlYe5FlTq5Q+RPcnDYqAcCvNKwMRrOqJ5Sr
	0nWD9p2EjLdGmFWx7rF3N/HAAGCrpdsLvf3lvFMAwTy5+Dns47ZtL8TpPHsK3n+nvCNC4nA/4Ey
	e3QfJAkQ5xSiGGR6rWGS/CxoX+0uqeZyJwx7IGjN1d
X-Gm-Gg: AZFdTZcRlQofi2B5M9PGRVlLWm4i/Zyji/FLG8pVEXHwkNA8l5LrbP+pBw6qxlFajix
	f55qTCuUqAfuIiwuv/ttFz766rzfuo8KOeqC4i+a21nAB6xOFyOEKcXeDXvxo0bqhNEFDojaN9q
	8KPve+A+o/vndnpUruRT8BVt0cXPVvDy7tIpPWMP4zqcAjyYtuOji4qfjDoipTCGj238vPkg==
X-Received: by 2002:a4a:e904:0:b0:725:34f5:39bb with SMTP id 006d021491bc7-72ec8f2171amr3709626eaf.55.1797795795421;
        Sun, 20 Dec 2026 11:43:15 -0800 (PST)
X-Received: by 2002:a4a:e904:0:b0:725:34f5:39bb with SMTP id
 006d021491bc7-72ec8f2171amr3709618eaf.55.1797795795036; Sun, 20 Dec 2026
 11:43:15 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218103043.6983-1-liuruibb0811@gmail.com>
In-Reply-To: <20261218103043.6983-1-liuruibb0811@gmail.com>
From: Pawandeep Oza <pawandeep.oza@oss.qualcomm.com>
Date: Sun, 20 Dec 2026 11:43:04 -0800
X-Gm-Features: Aa3M54r0t-FjE04CJZhfNkoFCkHPYOHw_NvOokfeZ9ie-ZWamgL-B-DuutjQ3k4
Message-ID: <CAAVgOk+bkp5A5oF55Tm7V-3C2EvMxKiP=oC47qhpAxwrhb63dw@mail.gmail.com>
Subject: Re: [PATCH v2] lib: utils/mpxy: Fix RPMI bridge source driver matching
To: Rui Liu <liuruibb0811@gmail.com>
Cc: opensbi@lists.infradead.org
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDA1NyBTYWx0ZWRfX1qEVHeDcr1fx
 i8t2LZ/4pFODtss/j6jCPikOnUiiL5D9b6+1T/sKG/LE3x67ESKpPNP5NDiD+R/PZKoorop8isv
 2tQI/iv7J+pEbK0cvzQpbixTmameH4c=
X-Proofpoint-GUID: fTGZyCRHWWHNCe-EasK4zuLYs8ellBXH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDA1NyBTYWx0ZWRfX1Goih6Z96k5v
 bO+RrcDY+/ulB6vnTPK4kGkZKTBU1GP1giOg3O4rn6L3OGYSvqx1H5/Cg1AIew391pHSLMgU373
 y+S1V3u5RMwphYwOAkxUUn0WzNYle8hxBp3WjudPsoiIyt4mPq3PRVis0Ex+LH/ozQYAYNy8C8T
 BDsUalNW8YYomXpMeYbeNnh+gFOstuU2GjmmzOlywATxxIlkCsMZnbGJyplXC6aHZKzj1gCvof/
 G7yP9HjyAzmHOO6HbKxE53aoAel38sJ6nG/QBUmOHcnjTYn6Kgy5PqowIDqi6W8565DmcPNvzNe
 yTPHr+Nl33ApWlSmdY0X7kT8dEkr67EiNajMTE0jlvzwu+Cm6WxKFzBYQYgf7g7SMz6fVeWB9Zo
 hRCuyZWSkcx2kSZoUdqDHC5Hvs+zir5PlQzU+6YBN16Kvsl8SpHT8sgjIZt5dY2xAdKbxrt2MED
 j3jkoY8ha0UqoDa4LzQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b282fd4 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=MbgV7UU9QXH-PGuGJz8A:9 a=QEXdDO2ut3YA:10 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-ORIG-GUID: fTGZyCRHWWHNCe-EasK4zuLYs8ellBXH
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200057
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_114317_905279_7B0BD6A0 
X-CRM114-Status: GOOD (  24.66  )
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpLCBEZWMgMTgsIDIwMjYgYXQgMjozMeKAr0FNIFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBn
bWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIGdlbmVyYXRlZCBzb3VyY2UgZHJpdmVyIGFycmF5IGRl
Y2xhcmVzIHRoZSBNTSBkcml2ZXIgYXMgYSBzdHJ1Y3QKPiBzYmlfcnBtaV9icmlkZ2Vfc3JjLCBi
dXQgdGhlIE1NIGRyaXZlciBpcyBkZWZpbmVkIGFzIGEgc3RydWN0Cj4gbXB4eV9icmlkZ2Vfc291
cmNlX2RyaXZlci4gVGhlIGJyaWRnZSB0aGVyZWZvcmUgcGFzc2VzIHRoZSBhZGRyZXNzCj4gb2Yg
dGhlIE1NIG1hdGNoIHRhYmxlIHRvIGZkdF9ub2RlX2NoZWNrX2NvbXBhdGlibGUoKSBhcyBhIGNv
bXBhdGlibGUKPiBzdHJpbmcuIFRoZSBtYXRjaCBmYWlscyBhbmQgdGhlIE1NIHNvdXJjZSBjaGFu
bmVsIGlzIG5ldmVyIHJlZ2lzdGVyZWQuCj4KPiBEZWZpbmUgdGhlIE1NIGRyaXZlciBhcyBhIHN0
cnVjdCBzYmlfcnBtaV9icmlkZ2Vfc3JjIGFuZCBzdXBwbHkgdGhlCj4gY29tcGF0aWJsZSBzdHJp
bmcgZGlyZWN0bHkuIERyb3AgdGhlIHVudXNlZCBtYXRjaCBhcmd1bWVudCBmcm9tCj4gbXB4eV9y
cG1pX21tX3Byb2JlKCkgdG8gbWF0Y2ggdGhlIGJyaWRnZSdzIHR3by1hcmd1bWVudCBjYWxsYmFj
ay4KPgo+IEZpeGVzOiAzN2JkZTk1YzhjMzggKCJzYmlfdXRpbHM6IG1weHk6OiBBZGQgTVBYWSBS
UE1JIGJyaWRnZSBNTSBkcml2ZXIiKQo+IEFzc2lzdGVkLWJ5OiBDb2RleDpncHQtNgo+IFNpZ25l
ZC1vZmYtYnk6IFJ1aSBMaXUgPGxpdXJ1aWJiMDgxMUBnbWFpbC5jb20+Cj4gLS0tCj4gQ2hhbmdl
cyBzaW5jZSB2MSBbMV0KPiAtIExpbWl0IHRoZSBmaXggdG8gdGhlIE1NIGRyaXZlciBhbmQga2Vl
cCB0aGUgZXhpc3RpbmcgYnJpZGdlCj4gICBwcm9iZSBwYXRoIGFuZCBzb3VyY2UgZHJpdmVyIGFy
cmF5IHVuY2hhbmdlZC4KPiAtIERyb3AgdGhlIGNvbnZlcnNpb24gdG8gc3RydWN0IGZkdF9kcml2
ZXIgYW5kIHRoZSBjaGFuZ2VzIHRvCj4gICBkaXNhYmxlZCBzb3VyY2Ugbm9kZSBoYW5kbGluZy4K
PiAtIFBvaW50IHRoZSBGaXhlcyB0YWcgYXQgdGhlIGNvbW1pdCB0aGF0IGludHJvZHVjZWQgdGhl
IE1NIGRyaXZlci4KPgo+IFsxXSBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMjE1MDA1
ODMzLjMzNDIxLTEtbGl1cnVpYmIwODExQGdtYWlsLmNvbQo+Cj4gVGVzdGVkIG9uIFFFTVUgMTAu
Mi4xIHNpZml2ZV91IHdpdGggdGhlIGdlbmVyaWMgZGVmY29uZmlnIGF0Cj4gNDI2YTdlMmM5YWUy
IGFuZCB0d28gUy1tb2RlIGFwcGxpY2F0aW9ucyBzaGFyaW5nIGhhcnQgMS4gT24gYm90aAo+IFJW
MzIgYW5kIFJWNjQsIEdFVF9DSEFOTkVMX0lEUyByZXR1cm5lZCBubyBzb3VyY2UgY2hhbm5lbHMg
YmVmb3JlCj4gdGhlIGZpeCBhbmQgY2hhbm5lbCAxIGFmdGVyd2FyZHMuIFRoZSBkZXN0aW5hdGlv
biByZXRhaW5lZCBjaGFubmVsIDIuCj4gTU0gR0VUX0FUVFJJQlVURVMgYW5kIHR3byBjb25zZWN1
dGl2ZSBNTSBDT01NVU5JQ0FURSByZXF1ZXN0cwo+IHN1Y2NlZWRlZCBvbiBib3RoIGFyY2hpdGVj
dHVyZXMuCj4KPiAgbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9icmlkZ2VfbW0uYyB8IDE3
ICsrKystLS0tLS0tLS0tLS0tCj4gIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlvbnMoKyksIDEz
IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3Jw
bWlfYnJpZGdlX21tLmMgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZV9tbS5j
Cj4gaW5kZXggNDNkZTg4N2EuLmM4ZjU1ZDlkIDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9tcHh5
L2ZkdF9tcHh5X3JwbWlfYnJpZGdlX21tLmMKPiArKysgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4
eV9ycG1pX2JyaWRnZV9tbS5jCj4gQEAgLTksNiArOSw3IEBACj4KPiAgI2luY2x1ZGUgPHNiaV91
dGlscy9tcHh5L2ZkdF9tcHh5Lmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvbXB4eS9mZHRfbXB4
eV9icmlkZ2UuaD4KPiArI2luY2x1ZGUgPHNiaV91dGlscy9tcHh5L21weHlfcnBtaV9icmlkZ2Vf
c3JjLmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pLmg+Cj4gICNp
bmNsdWRlIDxzYmlfdXRpbHMvbWFpbGJveC9ycG1pX21haWxib3guaD4KPgo+IEBAIC0xODUsMjMg
KzE4NiwxMyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IG1weHlfYnJpZGdlX3NvdXJjZV9vcHMgbW1f
b3BzID0gewo+ICAgICAgLmNvbXBsZXRlICA9IG1weHlfcnBtaV9tbV9jb21wbGV0ZSwKPiAgfTsK
Pgo+IC1zdGF0aWMgY29uc3Qgc3RydWN0IGZkdF9tYXRjaCBtbV9tYXRjaFtdID0gewo+IC0gICAg
ICAgewo+IC0gICAgICAgICAgICAgICAuY29tcGF0aWJsZSA9ICJvcGVuc2JpLHJwbWktbXB4eS1y
ZXFmd2QtbW0iLAo+IC0gICAgICAgfSwKPiAtICAgICAgIHsgfQo+IC19Owo+IC0KPiAtc3RhdGlj
IGludCBtcHh5X3JwbWlfbW1fcHJvYmUoY29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9mZiwKPiAt
ICAgICAgICAgICAgICAgICAgY29uc3Qgc3RydWN0IGZkdF9tYXRjaCAqbWF0Y2gpCj4gK3N0YXRp
YyBpbnQgbXB4eV9ycG1pX21tX3Byb2JlKGNvbnN0IHZvaWQgKmZkdCwgaW50IG5vZGVvZmYpCj4g
IHsKPiAtICAgICAgICh2b2lkKW1hdGNoOwo+IC0KPiAgICAgICAgIHJldHVybiBtcHh5X2JyaWRn
ZV9yZWdpc3Rlcl9zb3VyY2UoZmR0LCBub2Rlb2ZmLCAmbW1fb3BzLCBtbV9zcnZjZGF0YSwKPiAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgYXJyYXlfc2l6ZShtbV9zcnZj
ZGF0YSksIFJQTUlfU1JWR1JQX01BTkFHRU1FTlRfTU9ERSk7Cj4gIH0KPgo+IC1jb25zdCBzdHJ1
Y3QgbXB4eV9icmlkZ2Vfc291cmNlX2RyaXZlciBmZHRfbXB4eV9ycG1pX2JyaWRnZV9tbSA9IHsK
PiAtICAgICAgIC5tYXRjaF90YWJsZSA9IG1tX21hdGNoLAo+ICtjb25zdCBzdHJ1Y3Qgc2JpX3Jw
bWlfYnJpZGdlX3NyYyBmZHRfbXB4eV9ycG1pX2JyaWRnZV9tbSA9IHsKPiArICAgICAgIC5jb21w
YXRpYmxlID0gIm9wZW5zYmkscnBtaS1tcHh5LXJlcWZ3ZC1tbSIsCj4gICAgICAgICAucHJvYmUg
PSBtcHh5X3JwbWlfbW1fcHJvYmUsCj4gIH07CgoKc29tZWhvdyBJIG5vdyByZWNhbGwgdGhhdCB0
aGlzIGZpeCBhbHdheXMgd2FzIGx1cmtpbmcgaW4gbXkgbG9jYWwKd29ya3NwYWNlIGFuZCBJIG5l
dmVyIHBvc3RlZCBpdCBpdCBzZWVtcy4KeWVhaCB0aGlzIGlzIHZhbGlkIGZpeCwgYW5kIEkgZmV0
Y2hlZCBsYXRlc3Qgb3BlbnNiaSBhbmQgdmFsaWRhdGVkIHRoZQpNTSBhZ2FpbnN0IHRoaXMgcGF0
Y2ggYW5kIHRoaW5ncyBsb29rIG9rYXkuCgoKUmV2aWV3ZWQtYnk6IFBhd2FuZGVlcCBPemEgPHBh
d2FuZGVlcC5vemFAb3NzLnF1YWxjb21tLmNvbT4KCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
