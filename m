Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AE3C606A682
	for <opensbi@archiver.kernel.org>; Mon, 28 Dec 2026 08:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jKim+A83;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Q+FkxKTi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hg/wTdUgrBP6Qhhlg9NqFEjDwqiwb9TLe18YWwHOMbs=; b=jKim+A83+DRaz5En01J5JlGqxW
	JnJlL8rpXjfIuQCnlSqCm/fEK54/L389iNjtOnFUB8dUYaqncZtcEAaAzp3nRr6minChnUjTpPDSo
	F0Aemth+qvDtZdR78Q5dgJAd24sv0LhVGmpoTckA8WBv8Qq+b82NJgscnSwtKLkYLKvNbRKG9/U0d
	+xwpjiSTOV3VzxJ20SgyXHO1cBk7aWHooA27SqmzQXkfQCMVzG6IZRXUNGb4kQcDm4p8IOjjmk6wS
	Gcai155myEr9fCqbAPha4aCjuF4UOyE2Zw84pS0nTd39jcwIC/TDmPNvJbWvstPa1oG7ZmTaFPveB
	HESSntcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5vT-00000001oLt-39xL;
	Mon, 28 Dec 2026 08:17:51 +0000
Received: from mail-wm1-x32a.google.com ([2a00:1450:4864:20::32a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi5vQ-00000001oLS-1OVj
	for opensbi@lists.infradead.org;
	Mon, 28 Dec 2026 08:17:50 +0000
Received: by mail-wm1-x32a.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so43115465e9.2
        for <opensbi@lists.infradead.org>; Mon, 28 Dec 2026 00:17:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445866; cv=none;
        d=google.com; s=arc-20260327;
        b=Llnlv2JA4EF7gdmo7xa8wCFoDhYFlU80iAHcuFOaja9sEcWujE20SVLAsq9+SxhVrL
         ZD2U6sQbFYjJUvq0WH1j6FayTDusBpk+Lw3DyQ6WIN9dXBYA1c0UnV36HhfDwIL0vInH
         IefesX8g+dEUR4e5EO0QaFUaP3AOR8IGrdxBV5T5jT7ySRIsJ2Nz9EUPv/DCxvKdExxb
         K194l7s03hXZ9wKOChf5bVUZxBrIUOPqceVT3GYnTdyKbd73Z7BeMOipCcTyTDD1mkVi
         vIv8YvangYEarDvBUWAM2DOJhgnxdkVcNqArAzXWsBMTxcfOPXABkp0mQi6P1RMbOnQf
         /HJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=miTcZWjfUsFcxqzEBKw9cUtINly7w+6/NbIf76W4CA4=;
        fh=3ztekjfH5oUWiugpqjovWaCCG9XSzL6KnjAPlI3t0gM=;
        b=XEx2rSf5/eGsdfYYWmMqJh2e7zFp8uMUT0E3ibRD+FeGvnM0RhescMXRC0VUyU8+WK
         mN4gToagxj9NwOiRgoJ08mNPMfdhFpN6gwwMJFPcgxW2l3pvmGfSI0hqweyvoxWZBB8/
         TSpLB5DCfqrm2wK2mgoFPnsZG4jZ559T3pP48xACkX2F98vUEbqGlG9eGCsTDZOWo4kj
         jpG6OdViuzUZG0wfjSwcgoxSfLxPRtisupolDikfb2+q4f+sNtj3Of+0cvq2cKW041c7
         26NzwFyHR/I7moY3xQgQ4tFk35y4Y5C3AYuG8TNRgTR4lw/WjLhH9XOxXqZs5MV93lcD
         h8Qw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798445866; x=1799050666; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=miTcZWjfUsFcxqzEBKw9cUtINly7w+6/NbIf76W4CA4=;
        b=Q+FkxKTiitz4oWJMDuHAul3cgSxSnYiTYOdyYHZbYyCcbvFeJYtHYb/oG9dUURNAq2
         ngqmCa6mWyz85UdXCJAJukHmHhc4oVBfrxufXbqmCf30lCdUBT8F8brM76Vwrt55IOA3
         kwqXkZVuc9dWR8RZYJxn4IwU6ll0HsJqy5BCfHHim6wCZRqO1iDsCNMkoIx91GHG5gFG
         bVRyGSUiwwBcgSUK4E8RQ8p3ue6T7NX/Ox6U4lH8+v/RI7HznTxh4n2RaYmHyGq4tIly
         6ERd4JumTxb0noJNh4aijwAmPakDyhm118I6h49eJHnfc5vm8G0L294w1q8HHOOGb76f
         +6nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445866; x=1799050666;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=miTcZWjfUsFcxqzEBKw9cUtINly7w+6/NbIf76W4CA4=;
        b=v5jjowf1EQKLc8Omaj2NiXjD+jH11DJ0sJVE3SFtveKHu5pvH70oLD/FbR4+ttvO3j
         R2SWjCigYUgcr4cp7as/7nj+7A96Ekpr3ripS9KYhgx14fVkzCP2KhgzwRsEQtxggPmO
         xr1ZH7eQssNNxtMxSMHTXqLuf9iywkxZwCO3KbKEZNCy/youGTcjsplOFSqH7sellS4e
         mNsNqYge8Ayj5o4Y8j5RQFoefIxA1roOrSosud60keVW0yBpqfvEMXefU2pPEIYz1MEP
         W1KHHWPXu03mYIB921KVGPKZVIEiP9jT8Rp4rs/NRKE8GNLecXUGgcqkTAA4KjH6Jxms
         u6ng==
X-Gm-Message-State: AB4q+uHXyTDwucz7lqJwLcRemTAE0u6VNjIrUvVd+QcfRa/AZU6Pi4iG
	Mnp622ep4fnkjbaWS+Chf8YRQI3UEqrGFW4137V9ME7SjSiAA1yUuYpTUnrxFGVbr+51a/tqDnC
	6Ys62yh/An1sIiPMunPXdmDMIplzY7Vwu7Xw/ZjHnDQ==
X-Gm-Gg: AZFdTZeve5ksfhcMN7albzuAYwB9E8ATorU3EvW44FkY8zmbFJ3kN5beoY/jst4jQRf
	1SJMfXX14mveGsdjPmHYxV+f0atbxLFpoia77pA8GDnp51Wk0ppIOaySmAbiB0tuixK6MUZXd96
	/3mQEUAJChPxLNL8aDO9+CsQq/Pw8gSCJKviZwtxevWvFi3fp2IQ+Y7dRoqv1HA0COFWTU3u/B4
	/vs/CxxsE1Lqo+h2kWLEd++oPv5X6fHh/8zO72jFh7+342xM2YkFrVzc9SViarpYxi3PrFmlhjh
	A5Y/Efau781jKqeyxILvVluCiU4cB+OOdrbgSfrOqZ1nHwF3qA1GJL6o+N4Vi5yBfAW+C54Tkcf
	c9Bd/7xclAzLJcz5xXKcCNiqpiQEC4lqzCDZqdQzKnvrgfTLGe+XhrnrGiH7i63HL9BLFPq/c7M
	hfo4km7FYG2OZfPF8CnEEFymFLb7ZKorAMTs1STI62BlJUJiD4NQ+QB+auEOriRspDjtboxgGUm
	Q==
X-Received: by 2002:a05:600c:4fd6:b0:4bb:7581:2bb9 with SMTP id
 5b1f17b1804b1-4bdcf8b1971mr295926515e9.22.1798445865756; Mon, 28 Dec 2026
 00:17:45 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261223061526.2957840-1-joshua.yeong@starfivetech.com>
 <CAAhSdy2jcQrQiyS+MW+LveBEXph+C79g4z4EJ85WMq=iQNPb=A@mail.gmail.com> <61c207c5-2399-4f85-83c6-fc839bf6fd4b@starfivetech.com>
In-Reply-To: <61c207c5-2399-4f85-83c6-fc839bf6fd4b@starfivetech.com>
From: Anup Patel <anup@brainfault.org>
Date: Mon, 28 Dec 2026 13:47:33 +0530
X-Gm-Features: Aa3M54oRBYx_aDRyIrUQ6CH2H1npWvZmN2WnKBdNVH9ML2rb_lSps4CyuSPUXUU
Message-ID: <CAAhSdy1HWWZFdYU8tUqze-irr-r8Oqwa1t4bWDjzh0TKGE2Dig@mail.gmail.com>
Subject: Re: [PATCH] lib: utils/mailbox: Make the RPMI message timeout configurable
To: Joshua Yeong <joshua.yeong@starfivetech.com>
Cc: "opensbi@lists.infradead.org" <opensbi@lists.infradead.org>, 
	"rahul.pathak@oss.qualcomm.com" <rahul.pathak@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_001748_423915_113BAF6C 
X-CRM114-Status: GOOD (  24.34  )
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBEZWMgMjgsIDIwMjYgYXQgODozMuKAr0FNIEpvc2h1YSBZZW9uZwo8am9zaHVhLnll
b25nQHN0YXJmaXZldGVjaC5jb20+IHdyb3RlOgo+Cj4gT24gMjctRGVjLTIwMjYgOTowMSBQTSwg
QW51cCBQYXRlbCB3cm90ZToKPiA+IE9uIFdlZCwgRGVjIDIzLCAyMDI2IGF0IDExOjQ14oCvQU0g
Sm9zaHVhIFllb25nCj4gPiA8am9zaHVhLnllb25nQHN0YXJmaXZldGVjaC5jb20+IHdyb3RlOgo+
ID4+Cj4gPj4gQW4gUlBNSSBtZXNzYWdlIGZhaWxzIHdoZW4gdGhlIHBsYXRmb3JtIG1pY3JvY29u
dHJvbGxlciBkb2VzIG5vdCByZXNwb25kCj4gPj4gd2l0aGluIDIwIG1zLiBUaGF0IGlzIHRvbyBz
aG9ydCBmb3IgcGxhdGZvcm1zIHdoZXJlIHRoZSBjb21tdW5pY2F0aW9uIGNhbgo+ID4+IGJlIHNs
b3cuCj4gPj4KPiA+PiBBZGQgUlBNSV9NQUlMQk9YX1RJTUVPVVRfTVMsIHdpdGggdGhlIGN1cnJl
bnQgdmFsdWUgYXMgaXRzIGRlZmF1bHQuCj4gPj4KPiA+PiBTaWduZWQtb2ZmLWJ5OiBKb3NodWEg
WWVvbmcgPGpvc2h1YS55ZW9uZ0BzdGFyZml2ZXRlY2guY29tPgo+ID4+IC0tLQo+ID4+ICBpbmNs
dWRlL3NiaV91dGlscy9tYWlsYm94L3JwbWlfbXNncHJvdC5oIHwgNCArKy0tCj4gPj4gIGxpYi91
dGlscy9tYWlsYm94L0tjb25maWcgICAgICAgICAgICAgICAgfCA5ICsrKysrKysrKwo+ID4+ICAy
IGZpbGVzIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCj4gPj4KPiA+
PiBkaWZmIC0tZ2l0IGEvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJveC9ycG1pX21zZ3Byb3QuaCBi
L2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBtaV9tc2dwcm90LmgKPiA+PiBpbmRleCA5ODc2
NjRjMC4uNWFiMTc3Y2YgMTAwNjQ0Cj4gPj4gLS0tIGEvaW5jbHVkZS9zYmlfdXRpbHMvbWFpbGJv
eC9ycG1pX21zZ3Byb3QuaAo+ID4+ICsrKyBiL2luY2x1ZGUvc2JpX3V0aWxzL21haWxib3gvcnBt
aV9tc2dwcm90LmgKPiA+PiBAQCAtODQsOCArODQsOCBAQAo+ID4+ICAjZGVmaW5lIFJQTUlfUVVF
VUVfSEVBREVSX1NMT1RTICAgICAgICAgICAgICAgIDIKPiA+Pgo+ID4+ICAvKiogRGVmYXVsdCB0
aW1lb3V0IHZhbHVlcyAqLwo+ID4+IC0jZGVmaW5lIFJQTUlfREVGX1RYX1RJTUVPVVQgICAgICAg
ICAgICAgICAgICAgIDIwCj4gPj4gLSNkZWZpbmUgUlBNSV9ERUZfUlhfVElNRU9VVCAgICAgICAg
ICAgICAgICAgICAgMjAKPiA+PiArI2RlZmluZSBSUE1JX0RFRl9UWF9USU1FT1VUICAgICAgICAg
ICAgICAgICAgICBDT05GSUdfUlBNSV9NQUlMQk9YX1RJTUVPVVRfTVMKPiA+PiArI2RlZmluZSBS
UE1JX0RFRl9SWF9USU1FT1VUICAgICAgICAgICAgICAgICAgICBDT05GSUdfUlBNSV9NQUlMQk9Y
X1RJTUVPVVRfTVMKPiA+Pgo+ID4+ICAvKiogUlBNSSBOb3RpZmljYXRpb24gZXZlbnQgaGVhZGVy
IGNvbnN0cnVjdG9yICovCj4gPj4gICNkZWZpbmUgUlBNSV9OT1RJRl9FVkVOVF9IRFIoZWlkLCBk
bGVuKSAgICAgICAgICAgICAgICAoKHUzMikoZWlkKSA8PCAxNikgfCBcCj4gPj4gZGlmZiAtLWdp
dCBhL2xpYi91dGlscy9tYWlsYm94L0tjb25maWcgYi9saWIvdXRpbHMvbWFpbGJveC9LY29uZmln
Cj4gPj4gaW5kZXggNmU3ZjJjZGQuLjc4ODY2M2ZjIDEwMDY0NAo+ID4+IC0tLSBhL2xpYi91dGls
cy9tYWlsYm94L0tjb25maWcKPiA+PiArKysgYi9saWIvdXRpbHMvbWFpbGJveC9LY29uZmlnCj4g
Pj4gQEAgLTI2LDQgKzI2LDEzIEBAIGNvbmZpZyBGRFRfTUFJTEJPWF9SUE1JX1NITUVNCj4gPj4K
PiA+PiAgZW5kaWYKPiA+Pgo+ID4+ICtjb25maWcgUlBNSV9NQUlMQk9YX1RJTUVPVVRfTVMKPiA+
Cj4gPiBUaGlzIGNvbmZpZyBvcHRpb24gc2hvdWxkIGJlIHBsYWNlZCByaWdodCBhZnRlciAiY29u
ZmlnIFJQTUlfTUFJTEJPWCIgYW5kCj4gPiBpdCBzaG91bGQgZGVwZW5kIHVwb24gUlBNSV9NQUlM
Qk9YLiBJIHdpbGwgdGFrZSBvZiB0aGlzIGFuZCBSYWh1bCdzCj4gPiBjb21tZW50IGF0IHRoZSB0
aW1lIG9mIG1lcmdpbmcuCj4gPgo+ID4+ICsgICAgICAgaW50ICJSUE1JIG1lc3NhZ2UgdGltZW91
dCAobWlsbGlzZWNvbmRzKSIKPiA+PiArICAgICAgIGRlcGVuZHMgb24gTUFJTEJPWAo+ID4+ICsg
ICAgICAgZGVmYXVsdCAyMAo+ID4+ICsgICAgICAgaGVscAo+ID4+ICsgICAgICAgICBIb3cgbG9u
ZyB0byB3YWl0IGZvciB0aGUgcGxhdGZvcm0gbWljcm9jb250cm9sbGVyIHRvIGFjY2VwdCBhbgo+
ID4+ICsgICAgICAgICBSUE1JIG1lc3NhZ2UsIGFuZCB0aGVuIHRvIHJlc3BvbmQgdG8gaXQuIElu
Y3JlYXNlIGl0IGZvciBwbGF0Zm9ybXMKPiA+PiArICAgICAgICAgd2hlcmUgdGhlIGNvbW11bmlj
YXRpb24gY2FuIGJlIHNsb3cuCj4gPj4gKwo+ID4+ICBlbmRtZW51Cj4gPj4gLS0KPiA+PiAyLjQz
LjAKPiA+Pgo+ID4KPiA+IFJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQu
b3JnPgo+ID4KPiA+IEFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBv
Lgo+ID4KPiA+IFRoYW5rcywKPiA+IEFudXAKPgo+IEFudXAsCj4KPiBDaGFybGVzIG1lbnRpb25l
ZCBhbHRlcm5hdGl2ZSBoZXJlCj4gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvdS1ib290L2F5d3FU
UTlQcHdBS1QxMWhATU9OLUxULUM3ODQ1My5tY2hwLW1haW4uY29tLwo+Cj4gRG9lcyB1c2luZyBE
VCBwcm9wZXJ0eSBvciBjb25maWcgd291bGQgYmUgcHJlZmVycmVkPwoKSSB0aGluayB3ZSBzaG91
bGQgaGF2ZSBib3RoLgoKSWYgRFQgcHJvcGVydGllcyBhcmUgcHJlc2VudCB0aGVuIHdlIHVzZSB0
aW1lb3V0IHZhbHVlcyBmcm9tCkRUIHByb3BlcnRpZXMgb3RoZXJ3aXNlIHdlIHVzZSBrY29uZmln
IHRpbWVvdXQgdmFsdWVzLgoKUmVnYXJkcywKQW51cAoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0
Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
