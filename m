Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3803606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:22:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W2VlXYcj;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=HuxpK8H4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2z9ENvkPfKRLik0PG4o6S7k1EB8SaKwTU2RF6m8zprY=; b=W2VlXYcjnBW+gHu930dp1lzknv
	u3YhKyyH1RF2bGoJbvv25TWnA7wS6sF923nxXa0w7FoOZLArHx3QCTEvdXdU0Ht5KhpqIBrTFo1Cr
	urmEQ1yH1TzDdoG7FV9ciA9VQVyR+IkOH9oEvWbqv0ZXSPSglgCHJWYYzkm4QU27LKHcI+1udKy7z
	qs1/AyXo6/tDbNome7+EJcLe5GrDb+BtZWNWsANvoXF/7dtLQt6drp4xyGJJEWMKXyTQAN65Ivzxk
	xhIE0iCPFyFAylEPyY+NCRpfiN482asQ2yPTxNzhufSdaDuqnzOuBPqMxXINOZisWzDCCM2VxfAZv
	ImyI7yfg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3NE-0000000GIAZ-3VT1;
	Fri, 25 Dec 2026 11:22:12 +0000
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3NC-0000000GI9u-36dm
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:22:12 +0000
Received: by mail-wr1-x430.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2170482f8f.1
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:22:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798197729; cv=none;
        d=google.com; s=arc-20260327;
        b=Osm0l/tDIv7B4AWFEaV4Yqxi4quRGX03LnyKs++wjZVjJ25uRkOid1ppDSrk3DAH6u
         WzZDPB0djS7wscoVgzbLFyKqZGBBH9xs94RdiqCNl0f8ESVzFeUWWTTtcrIQ8VwWwBvr
         qHLLGiMPEVHUFrlMUSnAUjSx04mE8EjM0uieh2EV67UrW3O/yIOmXODF77dt48y9BuwT
         cjMDIN5YZUcARIDyh6CaroDehHe5mmVnSE5/jXpm08IBnEeOsU5BELvrDGJxStu9y+Zq
         6EQMIew0Hcnwv31TBGbpHK1sh7cFSuvANGSh37PbRDn88C7sg3z8F2cIfQ/+ZfAmPURT
         P2PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=tw3IvlCV5ZAf5tYpF1+TpLo31OxmZa3e178oTLoW5Ac=;
        fh=lj7hwFqLRep0NFIb7VQp6dyz04Ug+altadCpqKR03Bc=;
        b=hYrlRHPpEu3NuKs9ZOCybK+b9T2LF9VYGma7NvXFteI/kei0VXVmBadv60Qo7havuf
         oQvkcbwTKmKbEDSXF/tPyV7R9U0CyH8UmkdW8t82Y7/hv52kPSxEdnznTPeWoX+usqmf
         +eX51hJp2TH7OTiProWIOVSGgAxwDjf7JsLZjSkZcuLlsWVsR+OClVXe2Bm9o0Y0GMCR
         oEKHYY1Yq7/mwxMOed96Aakb4UNavcRL1Qm6ALPOWJUoz2vLzWqpNjahQmSApL0FS0kc
         8fh5w/QQ8Mfah7LEFokfsftby/uScZZkPAmeoAoRoPsJd8HAntHz/pOjSap85vDZXcGw
         Aa/A==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798197729; x=1798802529; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tw3IvlCV5ZAf5tYpF1+TpLo31OxmZa3e178oTLoW5Ac=;
        b=HuxpK8H4C603aox5ngbfKufP6+qb9fglPIN/OH9Og4qC0XOLGO3mCxd3A+aBSQIc0i
         IfdxLLqU9o3pEDsty3VhA8b+ogFteeJHyk+DFJlXIC6czI0gpoHX5TlVCgwX8HAz3HZm
         VWUWZk7zl256RxG9nSRDhreD0XZXvBnBp3nMtSNy7saoAu3g4brb0+4MpOD4ZQCk9Ex/
         yeHPM4lfMsBwdKlinNcVomhhT6vh5uPNgklYKS0drY99Fj6D6QFGaBHDPWWWuscAPgho
         R9Dyup+7UpRegbcwuCwZwV7aUGzWNCgWwG83WWx4IMlH4py7NV07UFcg9fOXsw3ZACUt
         ncuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197729; x=1798802529;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tw3IvlCV5ZAf5tYpF1+TpLo31OxmZa3e178oTLoW5Ac=;
        b=ZcrFiyeP1kEMF4b+Kzz0cZ0GOSU/WnbEwpF2VQqebQrNiGylbtdVEGR4U7WtuMdJmq
         59COTxu84W7nS/yemfe6JcPkcpgzOTbVwLSK3kw3/0JscotG09nxlCT6yJH2SGPA9RYv
         wTgZxvqdYLBsmpKFcfwJ5D1JtOqJLowxB+s5rayMZYCOSB0tACnNcX+pu/+ziYMUhZck
         0KrkBfRK8yUm1vNKdHe+HxhZaCaxQr99UueJPOxW5admE+gw2FLf3d05UqhiySJLkXn0
         p3bC5kNFcl4R2ILrae+/jvpyU/Xx0lpBgBSLFfK3GoXYfwnoHrnCR4bvNxtOXAPj7siN
         YVpA==
X-Gm-Message-State: AB4q+uHtN0FDA3PG6wAxmobQ7Gt5ovw3ZDZIu6+fcASQEoUNkeb63++k
	RDqFATakqMp0Dg4opuTQHemLj1ePiBz71JcoPeU6hHwx1WRaHINpT2zDhShd7X1fgpZPuycZV1J
	0Unt53esFqJEstvcPObqIn6KbCYgOpx7hQhj1bLYd8w==
X-Gm-Gg: AZFdTZceVx+qvS4WVYrd/7R98Uyd953oQa0AvM5cV2r6+0YKIWFAHzSbeZ8Lnj4jBqk
	UE0xJwvstG3HHTPk3O1lL7GI/vdTyPdMwXASdfdU4NUS/g+6UeTYIYA4aMaD2DJsaPjdRVBDGYQ
	qV9hTYGP0yifThbgMxex63u9uObuqlm38kq45ZwjlVy4WFtQcCgae1XZfkxB4x5eX8UlceqiE+n
	RlOdVaoUAAzhWkulgtzPr9h9R8g/h099kzrH2DqKaVZ7Z2u0cdVLHJ5l4nBONGZbq0R8YtudIFA
	QOphV32ALzRvHlHgZNkA8hPvF8PyECSiZAQbV2lwNUkGSAiDpOJQQ08HffbwX2Z3PM4iE8b0KQr
	+zlPYJFXPAZ0Pr/6aU8IF8Cv89CLARPaGcKG9J/n4miJ/5+5N/e8+IUjRrueYXYgkKNjjXJcG+B
	uWg9Z5iDF82CiJ0Xa6ylOHEaEYxKD8bdXOy6euOESiQIHt3JmMve2ZwfWq1pq7WonwieAMHT9mv
	1BO
X-Received: by 2002:a05:6000:2511:b0:4f1:4fa6:62a1 with SMTP id
 ffacd0b85a97d-4f14fa66314mr7205849f8f.29.1798197728729; Fri, 25 Dec 2026
 03:22:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <opensbi-bridge-m1-0-30071c04ed76@gmail.com>
In-Reply-To: <opensbi-bridge-m1-0-30071c04ed76@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:51:57 +0530
X-Gm-Features: Aa3M54qLPaZJBA_thQmEvXkEvfevv64jSHz_zhqdVk7XTIRlcCGck0wch8lYqWo
Message-ID: <CAAhSdy1FuYdawYw3UNo+ueytQ39Sc2H5cD1o_LBtfJ5C_Q8i0w@mail.gmail.com>
Subject: Re: [PATCH 1/2] lib: utils/mpxy: Report RPMI v1.0 versions from the
 RPMI bridge
To: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_032210_827287_D8C647CA 
X-CRM114-Status: GOOD (  22.62  )
X-Spam-Score: -2.1 (--)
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

T24gVHVlLCBEZWMgMjIsIDIwMjYgYXQgNDoyNOKAr1BNIEpvw6NvIFBlaXhvdG8KPGpvYW9wZWl4
b3Rvb2ZpY2lhbEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIFJQTUkgYnJpZGdlIGFuc3dlcnMg
UlBNSV9DSEFOTkVMX0FUVFJfUFJPVE9DT0xfVkVSU0lPTiB3aXRoIDEgYW5kCj4gaGFzIG5vIGNh
c2UgZm9yIFJQTUlfQ0hBTk5FTF9BVFRSX1NFUlZJQ0VHUk9VUF9WRVJTSU9OLCBzbyBpdHMgTVBY
WQo+IGNoYW5uZWxzIHJlcG9ydCBwcm90b2NvbCB2ZXJzaW9uIDEgYW5kIHNlcnZpY2UgZ3JvdXAg
dmVyc2lvbiAwLgo+Cj4gUlBNSSB2MS4wICg0LjEuNiwgNC4xLjgpIGFuZCB0aGUgU0JJIHYzLjAg
TVBYWSBNU0dfUFJPVF9WRVJTSU9OIGVuY29kZSBhCj4gdmVyc2lvbiBhcyBtYWpvciBpbiBiaXRz
IFszMToxNl0gYW5kIG1pbm9yIGluIFsxNTowXSwgc28gMSByZWFkcyBhcyAwLjEuCj4gQSBjbGll
bnQgdGhhdCBjaGVja3MgZm9yIFJQTUkgdjEuMCByZWZ1c2VzIHRoZXNlIGNoYW5uZWxzOiB0aGUK
PiBSRVFVRVNUX0ZPUldBUkQgZHJpdmVyIHByb3Bvc2VkIGZvciBPUC1URUUgT1MgZmFpbHMgdG8g
cHJvYmUgb24gdGhlbS4KPgo+IFJlcG9ydCBSUE1JX1ZFUlNJT04oMSwgMCkgZm9yIGJvdGguIFJQ
TUkgdjEuMCBsaXN0cyBldmVyeSBzdGFuZGFyZAo+IHNlcnZpY2UgZ3JvdXAgYXQgdmVyc2lvbiAx
LjAsIFJFUVVFU1RfRk9SV0FSRCBhbmQgTUFOQUdFTUVOVF9NT0RFCj4gaW5jbHVkZWQsIHdoaWNo
IGFyZSB0aGUgdHdvIHRoZSBicmlkZ2Ugc2VydmVzLgo+Cj4gRml4ZXM6IGFmNDMyMTczMzI3OSAo
InNiaV91dGlsczogbXB4eTogQWRkIEZEVC1iYXNlZCBNUFhZIFJQTUkgYnJpZGdlIGRyaXZlciIp
Cj4gU2lnbmVkLW9mZi1ieTogSm/Do28gUGVpeG90byA8am9hb3BlaXhvdG9vZmljaWFsQGdtYWls
LmNvbT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFpbmZhdWx0Lm9y
Zz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBvLgoKVGhhbmtz
LApBbnVwCgo+IC0tLQo+IFRlc3RlZCBvbiBRRU1VIHZpcnQsIDIgaGFydHMsIHdpdGggYSBSRVFV
RVNUX0ZPUldBUkQgYnJpZGdlIGZyb20gdGhlCj4gdHJ1c3RlZCBkb21haW4gKE9QLVRFRSBPUykg
dG8gb25lIE1NIHNvdXJjZSBvbiB0aGUgdW50cnVzdGVkIGRvbWFpbiwgb24KPiB0b3Agb2YgUnVp
IExpdSdzIHYyICJsaWI6IHV0aWxzL21weHk6IEZpeCBSUE1JIGJyaWRnZSBzb3VyY2UgZHJpdmVy
Cj4gbWF0Y2hpbmciLCBhIGxvY2FsIGhhY2sgc28gT1AtVEVFIE9TIGNhbiByZXR1cm4gdG8gdGhl
IGZpcm13YXJlIGFuZCBhCj4gYmlnZ2VyIGhlYXAuIFRoZSBSRVFVRVNUX0ZPUldBUkQgZHJpdmVy
IHByb3Bvc2VkIGZvciBPUC1URUUgT1MgKG9wdGVlX29zCj4gUFIgODM2OCkgZmFpbHMgdG8gcHJv
YmUgd2l0aG91dCB0aGlzIHBhdGNoLCBhbmQgcHJvYmVzIHdpdGggaXQuIE9ubHkgdGhlCj4gcHJv
YmUgcmFuLCBubyBtZXNzYWdlIHdhcyBmb3J3YXJkZWQgdGhyb3VnaCB0aGUgYnJpZGdlLgo+Cj4g
VGhlIGJyaWRnZSBhbHNvIHJlcG9ydHMgSU1QTEVNRU5UQVRJT05fSUQgMCwgd2hpY2ggUlBNSSBU
YWJsZSAxMSBnaXZlcyB0bwo+IGxpYlJQTUkuIEkgbGVmdCBpdCBhbG9uZSBoZXJlLCBub3RoaW5n
IEkga25vdyBvZiBjaGVja3MgaXQuCj4KPiAgbGliL3V0aWxzL21weHkvZmR0X21weHlfcnBtaV9i
cmlkZ2UuYyB8IDUgKysrKy0KPiAgMSBmaWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgMSBk
ZWxldGlvbigtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5X3JwbWlf
YnJpZGdlLmMgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRnZS5jCj4gaW5kZXgg
NzE3YmMwODIuLjljYzUwMjE5IDEwMDY0NAo+IC0tLSBhL2xpYi91dGlscy9tcHh5L2ZkdF9tcHh5
X3JwbWlfYnJpZGdlLmMKPiArKysgYi9saWIvdXRpbHMvbXB4eS9mZHRfbXB4eV9ycG1pX2JyaWRn
ZS5jCj4gQEAgLTQwMiw3ICs0MDIsNyBAQCBzdGF0aWMgaW50IGJyaWRnZV9ycG1pX2dldF9hdHRy
aWJ1dGVfZ3JvdXAodm9pZCAqY29udGV4dCwKPgo+ICAgICAgICAgc3dpdGNoIChhdHRyX2lkKSB7
Cj4gICAgICAgICAgICAgICAgIGNhc2UgUlBNSV9DSEFOTkVMX0FUVFJfUFJPVE9DT0xfVkVSU0lP
TjoKPiAtICAgICAgICAgICAgICAgICAgICAgICAqKCh1MzIgKilvdXRfdmFsdWUpID0gMTsKPiAr
ICAgICAgICAgICAgICAgICAgICAgICAqKCh1MzIgKilvdXRfdmFsdWUpID0gUlBNSV9WRVJTSU9O
KDEsIDApOwo+ICAgICAgICAgICAgICAgICAgICAgICAgIGJyZWFrOwo+ICAgICAgICAgICAgICAg
ICBjYXNlIFJQTUlfQ0hBTk5FTF9BVFRSX01BWF9EQVRBX0xFTjoKPiAgICAgICAgICAgICAgICAg
ICAgICAgICAqKCh1MzIgKilvdXRfdmFsdWUpID0gU0JJX01QWFlfQlJJREdFX0RFRkFVTFRfTVNH
X0RBVEFfTUFYTEVOOwo+IEBAIC00MTYsNiArNDE2LDkgQEAgc3RhdGljIGludCBicmlkZ2VfcnBt
aV9nZXRfYXR0cmlidXRlX2dyb3VwKHZvaWQgKmNvbnRleHQsCj4gICAgICAgICAgICAgICAgIGNh
c2UgUlBNSV9DSEFOTkVMX0FUVFJfU0VSVklDRUdST1VQX0lEOgo+ICAgICAgICAgICAgICAgICAg
ICAgICAgICooKHUzMiAqKW91dF92YWx1ZSkgPSBlcC0+cnBtaV9kYXRhLnNlcnZpY2VncnBfaWQ7
Cj4gICAgICAgICAgICAgICAgICAgICAgICAgYnJlYWs7Cj4gKyAgICAgICAgICAgICAgIGNhc2Ug
UlBNSV9DSEFOTkVMX0FUVFJfU0VSVklDRUdST1VQX1ZFUlNJT046Cj4gKyAgICAgICAgICAgICAg
ICAgICAgICAgKigodTMyICopb3V0X3ZhbHVlKSA9IFJQTUlfVkVSU0lPTigxLCAwKTsKPiArICAg
ICAgICAgICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgICAgICAgICAgZGVmYXVsdDoKPiAg
ICAgICAgICAgICAgICAgICAgICAgICAqKCh1MzIgKilvdXRfdmFsdWUpID0gMDsKPiAgICAgICAg
ICAgICAgICAgICAgICAgICBicmVhazsKPgo+IGJhc2UtY29tbWl0OiBjY2E2ZWU0NGRmMGY0MTI0
OWZkNjZkYjg1ZGUyN2NmNTA5YWViOTVlCj4KPiAtLQo+IG9wZW5zYmkgbWFpbGluZyBsaXN0Cj4g
b3BlbnNiaUBsaXN0cy5pbmZyYWRlYWQub3JnCj4gaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcv
bWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNi
aUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4v
bGlzdGluZm8vb3BlbnNiaQo=
