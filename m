Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C8C606A31F
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 15:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0+IkbCOz;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=Hx2NPyBk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=omIWUTwGAOPSRv8pH8XNEhFgV9FrQ0G6OPuK/73fHf4=; b=0+IkbCOzrc6LvHcfmUhdpU3MhV
	c08jYUKL3owdo3kTv9naYPglQSCvbNDv94LkK8SoHG4PqIs8OQmEhjYBoTtAM83XdpUcgbRpb/sRF
	Ze7q3Rsmr7PpN74WKISjZc/C5iPYHwDKEWSOXbP9LfOXNhMO/HlczEp/BAwAI8S2tEe/OnMVT7/8Y
	J6vqSnYr3SMEwUWgJEpXoI3rNRkd2Qj+LkTuBf26dicauxCKR8kCsj/u+d4o2QtTU00656IItzshw
	t7EmpexnGOPcNYj3gnKhxIRWqj3RHCY/qGIR8dUpG0mAOP35ml/buu8c4yU9UbDAeUMUDBoTJLKKq
	We2sfh0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOJP-0000000Diuj-2EAW;
	Wed, 23 Dec 2026 15:31:31 +0000
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgOJL-0000000Diu6-2xTS
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 15:31:29 +0000
Received: by mail-wm1-x32d.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so18341095e9.3
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 07:31:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798039886; cv=none;
        d=google.com; s=arc-20260327;
        b=ljvp3narshLEu+djre8bgBgXTWT495iqRjrVuLH9AsIoNC+TKgIlMABB+ndGca7OVQ
         3TEDeCQMRdxVUSwKKkg/TA5ArT6GqJJJmTDhB8mLxzYSJ3liXuvFTHTTRMEvWKScJMhA
         +y6Z/FNes9mYuUpN1MRsn9KEX02a+Wf8kbuU9q3pGwXpSWHjehtlanx/Dv0luv0BJE62
         xAiE3IzirdkSMLghA6cs6t1EJdMoqvM8Lq9+p9cKBkW79almX9ltYF8vUbXOR1XC0P+S
         teAJhJaFQtEuZS5698roM+QVNVXnFq92O0htyqFpPMgukxNq96awNHVhi0zJ/q17W+lQ
         nTqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=OW5c9X13L3QIuMSC4V9w3Jt0FKyZQl/peGrgna7S+K0=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=ZtTE81Ldr4fU/Mb3IIW0qVnvqrSrwdCk48szMhnSLgajY9G9UUoxlkrov/W6zRcyLS
         Q6i+kBVhpgM+k6/JOjOeapR9XdXS52+XJIFylGmVfwn+hm31kUor1y5ub2JQz7rqEWKJ
         1PY6zXLlP3L5JO7MMCA0biBej075WW0Snpf1GWqL5bYdoesqddBCJVB5E4Jh2N42vX1t
         9Pdu90/uVTX1RnvBItE3CTWSe7Q294T0ejyZTLsuyguW1sLachrkkm8ALJJ8R1OHP4Mf
         1F1OCEzGxIcfz2uoJAXHPAnJzXhuSiwL87ZZxby97u2/Td6QPbk9CggKtWoOijSDuzOw
         0LsQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798039886; x=1798644686; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OW5c9X13L3QIuMSC4V9w3Jt0FKyZQl/peGrgna7S+K0=;
        b=Hx2NPyBkMkVQ2lRyOhZBnmHbGrfOwOVoRP22YsyRNY6Pu4QlTWDdAu9HYsO6/WDacu
         orMXdRUv3fUZHt0N3LjfaIXwv6FbxbgJyhAclTCQKN+gu87UqexbSnnJwpvdv1epkLhi
         dwGQSpVn/53xdCUlDpKWLGdLpfjtqfAl1JmHmv4iX0bf5KnlkI21kLknqgbapdBOB4ex
         /FV0Iw9m7B/lac9UBz6V6CfaNJvywBDB8MNiNkLqVmrENSciktIR1MKvUP7PiqynLZsV
         qYjTnMKaXTxAPqjwe+gp6HDb+Mg5DBjIdOGTMzJ5l8Q/KiBVpOEZiD2FBbWgVC6m/INa
         JRjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798039886; x=1798644686;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OW5c9X13L3QIuMSC4V9w3Jt0FKyZQl/peGrgna7S+K0=;
        b=hMeQsBdH7j324QFgmb9ebQsOJPuZVXOXEb4yoqKPcqWvK1xD4tQMva2mxQ9HU6F+Qz
         4GP9sws+DzzzPbwQKuZnXjaF15ytujHlupxDar1+IzJmSqO22B8xv9S7ThX+Ghbjqabk
         hkBUH2vd0TLIUiU/XSY0J6+OBRX73t9neKrcbK66nKxX7eLVRnt8OqtfTB4xfMaJnHqv
         C0gk9u1+e009gDs6/32YDmVdqO+6fe35BH3dylfDkM81VhDK5hmPOqLmrRKcd+WwFrwg
         GnSE4GQt5bX5eQAWwd+6iyTqNgytpFRv+1YbsKOX8cx+YCbdHSxUGysbges3rocmFYC+
         FYWA==
X-Gm-Message-State: AB4q+uH+EMD6Ex5HTk+6JYBGP+vUwlOt88ulDG3Zn/OBlwmLNI7vColt
	x9a8zG1lErfXrn8CmkT1AwfmqQPhBK5m2gDekXycu6kymILXCGEauIdxse6vh613Q5/L9+Jr7sQ
	TF/a6/f3KNAqXTuja645kIw7JWR5vS6wMSxV8J+wmBg==
X-Gm-Gg: AZFdTZcWLEnysLA/zO8Sptk47ohYfnltUgq/vTFG7wW4taCIAWI0M/Dwv1HUfHLZBRt
	vdG2pZeZ3vFQnvUy7j6qP2o8S3ZlUVxRIe11kjH3HpC2Jamb4bImhDIT2WN3OArWt1Y3hUPX7/o
	eCav/Mm1EIzVejRdgk6kr6l4L1IU6KuAKQOjTSWrrydoMbvVGb6Hz4lwPDPpBFUhEQj3f5qY1WM
	MLEA29xdlK4qn26VZFvKfYsm65Y9pB6kWD2L+OrZ2nEy5osFYSe7RRncRYCsPAlFZrAVpfR7ZDq
	uoAns/2TK+4/awnZsOHuLBx6d/B8dKkKcni66On6nrZ9omK8Du5xaBKQj6gV3nRmA/WinehHzYX
	VjGQZv+q4upyJkvMv3etcGm6AlPWa9/XB3u2rygpm7eWj5jYodTRqxhSW5YUo5uEcO6KnKrsVwX
	ATFn7zsUpvuvEKfa4jgus0T51kAbBXrsS5qjf5nFyAoCW4fkyM9HUb7Y/YdK3a7Yivg+XeAhHDo
	KEnnQ==
X-Received: by 2002:a05:600c:3ba3:b0:4bd:af3c:990e with SMTP id
 5b1f17b1804b1-4bdcf85ebc3mr109067825e9.4.1798039885193; Wed, 23 Dec 2026
 07:31:25 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com>
 <20261204043505.2947233-7-samuel.holland@sifive.com> <CAAhSdy1qN3gnxZppo-w_GRzs0T-MNqFagPXio2maJpYy96aPSg@mail.gmail.com>
 <b5a2c306-e9aa-41dc-8e0c-fbdc5a18c07a@sifive.com>
In-Reply-To: <b5a2c306-e9aa-41dc-8e0c-fbdc5a18c07a@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 21:01:12 +0530
X-Gm-Features: Aa3M54o8zMPuBxbxoEoCy01u27C2wOeNyotb5OZt9mYnFIAbgd_rNIs2Pzg0HjY
Message-ID: <CAAhSdy3Jxz-nVy6yDe_SeKhZRGr6OwzdVYWBK29PbFzgOh7n3g@mail.gmail.com>
Subject: Re: [PATCH 6/8] firmware: Discard sections used only for dynamic linking
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_073127_777662_FFF4925E 
X-CRM114-Status: GOOD (  27.27  )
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCBEZWMgMjMsIDIwMjYgYXQgODoxNOKAr1BNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IEhpIEFudXAsCj4KPiBPbiAyMDI2LTEyLTIz
IDY6MTYgQU0sIEFudXAgUGF0ZWwgd3JvdGU6Cj4gPiBPbiBGcmksIERlYyA0LCAyMDI2IGF0IDEw
OjA14oCvQU0gU2FtdWVsIEhvbGxhbmQKPiA+IDxzYW11ZWwuaG9sbGFuZEBzaWZpdmUuY29tPiB3
cm90ZToKPiA+Pgo+ID4+IFdpdGhvdXQgZXhwbGljaXQgaGFuZGxpbmcgaW4gdGhlIGxpbmtlciBz
Y3JpcHQsIHRoZXNlIHNlY3Rpb25zIGNvbnN1bWUKPiA+PiBzcGFjZSBpbiB0aGUgYWRkcmVzcyBt
YXAsIGFuZCB0aHVzIGluY3JlYXNlIHRoZSBzaXplIG9mIHRoZSAuYmluIGZpbGUuCj4gPj4KPiA+
PiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lmaXZlLmNv
bT4KPiA+PiAtLS0KPiA+Pgo+ID4+ICBmaXJtd2FyZS9md19iYXNlLmxkUyAgICAgICAgICAgfCAx
MyArKysrKystLS0tLS0tCj4gPj4gIGZpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUyB8ICA1
ICsrKysrCj4gPj4gIDIgZmlsZXMgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlv
bnMoLSkKPiA+Pgo+ID4+IGRpZmYgLS1naXQgYS9maXJtd2FyZS9md19iYXNlLmxkUyBiL2Zpcm13
YXJlL2Z3X2Jhc2UubGRTCj4gPj4gaW5kZXggNGRiZDk0NjYuLjIxNTQ2MGVmIDEwMDY0NAo+ID4+
IC0tLSBhL2Zpcm13YXJlL2Z3X2Jhc2UubGRTCj4gPj4gKysrIGIvZmlybXdhcmUvZndfYmFzZS5s
ZFMKPiA+PiBAQCAtMzksMTEgKzM5LDYgQEAKPiA+PiAgICAgICAgICAgICAgICAgLiA9IEFMSUdO
KDgpOwo+ID4+ICAgICAgICAgfQo+ID4+Cj4gPj4gLSAgICAgICAuZHluc3ltIDoKPiA+PiAtICAg
ICAgIHsKPiA+PiAtICAgICAgICAgICAgICAgKiguZHluc3ltKQo+ID4+IC0gICAgICAgfQo+ID4+
IC0KPiA+PiAgICAgICAgIC4gPSBBTElHTigweDEwMDApOyAvKiBFbnN1cmUgbmV4dCBzZWN0aW9u
IGlzIHBhZ2UgYWxpZ25lZCAqLwo+ID4+Cj4gPj4gICAgICAgICAucmVsYS5keW4gOiB7Cj4gPj4g
QEAgLTYwLDggKzU1LDcgQEAKPiA+PiAgICAgICAgICAqIFBNUCByZWdpb25zIG11c3QgYmUgdG8g
YmUgcG93ZXItb2YtMi4gUlgvUlcgd2lsbCBoYXZlIHNlcGFyYXRlCj4gPj4gICAgICAgICAgKiBy
ZWdpb25zLCBzbyBlbnN1cmUgdGhhdCB0aGUgc3BsaXQgaXMgcG93ZXItb2YtMi4KPiA+PiAgICAg
ICAgICAqLwo+ID4+IC0gICAgICAgLiA9IEFMSUdOKDEgPDwgTE9HMkNFSUwoKFNJWkVPRigucm9k
YXRhKSArIFNJWkVPRigudGV4dCkKPiA+PiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICsgU0laRU9GKC5keW5zeW0pICsgU0laRU9GKC5yZWxhLmR5bikpKSk7Cj4gPj4gKyAgICAgICAu
ID0gQUxJR04oMSA8PCBMT0cyQ0VJTChTSVpFT0YoLnRleHQpICsgU0laRU9GKC5yb2RhdGEpICsg
U0laRU9GKC5yZWxhLmR5bikpKTsKPiA+Pgo+ID4+ICAgICAgICAgUFJPVklERShfZndfcndfc3Rh
cnQgPSAuKTsKPiA+Pgo+ID4+IEBAIC0xMDYsNiArMTAwLDExIEBACj4gPj4KPiA+PiAgICAgICAg
IFBST1ZJREUoX2Z3X2VuZCA9IC4pOwo+ID4+Cj4gPj4gKyAgICAgICAvRElTQ0FSRC8gOgo+ID4+
ICsgICAgICAgewo+ID4+ICsgICAgICAgICAgICAgICAqKC5keW5hbWljIC5keW5zdHIgLmR5bnN5
bSAuZ251Lmhhc2ggLmhhc2gpCj4gPj4gKyAgICAgICB9Cj4gPj4gKwo+ID4KPiA+IEkgdGhpbmsg
Zm9yIHRpbWUgYmVpbmcgd2Ugc2hvdWxkIGtlZXAgIi5nbnUuaGFzaCIgYW5kICIuaGFzaCIgc2Vj
dGlvbi4KPgo+IENhbiB5b3UgZXhwbGFpbiB0aGlzPyBUaGUgLmdudS5oYXNoIGFuZCAuaGFzaCBz
ZWN0aW9ucyBhcmUgaGFzaCB0YWJsZSBpbmRleGVzCj4gZm9yIHRoZSBzeW1ib2wgYXJyYXkgaW4g
LmR5bnN5bS4gU2luY2Ugd2UgZGlzY2FyZCAuZHluc3ltLCBhbnkgdmFsdWVzIHN0b3JlZCBpbgo+
IHRoZSBoYXNoIHRhYmxlcyBhcmUgbWVhbmluZ2xlc3MuIGByZWFkZWxmYCB3YXJucyBhYm91dCB0
aGlzOgo+Cj4gcmVhZGVsZjogV2FybmluZzogWyA2XTogTGluayBmaWVsZCAoMCkgc2hvdWxkIGlu
ZGV4IGEgc3ltdGFiIHNlY3Rpb24uCj4gICBbIDZdIC5nbnUuaGFzaCAgICAgICAgIEdOVV9IQVNI
ICAgICAgICAgMDAwMDAwMDAwMDA0OTVjOCAgMDAwNDY1YzgKPiAgICAgICAgMDAwMDAwMDAwMDAw
MDAxOCAgMDAwMDAwMDAwMDAwMDAwMCAgIEEgICAgICAgMCAgICAgMCAgICAgOAo+IHJlYWRlbGY6
IFdhcm5pbmc6IFsgN106IExpbmsgZmllbGQgKDApIHNob3VsZCBpbmRleCBhIHN5bXRhYiBzZWN0
aW9uLgo+ICAgWyA3XSAuaGFzaCAgICAgICAgICAgICBIQVNIICAgICAgICAgICAgIDAwMDAwMDAw
MDAwNDk1ZTAgIDAwMDQ2NWUwCj4gICAgICAgIDAwMDAwMDAwMDAwMDAwMTAgIDAwMDAwMDAwMDAw
MDAwMDQgICBBICAgICAgIDAgICAgIDAgICAgIDQKCkJhc2VkIG9uIG15IHBhc3QgZXhwZXJpZW5j
ZSwgdGhlIFFBIHN0ZXAgb2YgWW9jdG8gYnVpbGQgZXhwZWN0cwphIC5oYXNoIG9yIC5nbnUuaGFz
aCBzZWN0aW9uIHNvIGRyb3BwaW5nIHRoZXNlICouaGFzaCBzZWN0aW9ucyBtYXkKYnJlYWsgdGhh
dC4KCkkgYW0gZmluZSBkcm9waW5nIHRoZSAqLmhhc2ggc2VjdGlvbnMgaWYgc29tZW9uZSBjYW4g
Y29uZmlybSB0aGF0CllvY3RvIGJ1aWxkIGRvZXMgbm90IGJyZWFrLgoKPgo+ID4gQWxzbywgdGhl
c2Ugc2VjdGlvbnMgaGF2ZSBubyBpbXBhY3Qgb24gZmluYWwgZmxhdCBiaW5hcnkuIEkgd2lsbCB1
cGRhdGUKPiA+IGF0IHRoZSB0aW1lIG9mIG1lcmdpbmcuCj4gVGhlIGhhc2ggc2VjdGlvbnMgYXJl
IGluY2x1ZGVkIGluIHRoZSBmbGF0IGJpbmFyeSBiZWNhdXNlIHRoZSBzZWN0aW9ucyBoYXZlCj4g
U0hGX0FMTE9DIHNldCwgc28gdGhleSBnZXQgbWFwcGVkIHRvIGEgTE9BRCBzZWdtZW50LiAoSW4g
dXNlcnNwYWNlLCB0aGV5IG11c3QgYmUKPiBtYXBwZWQgaW50byB0aGUgcHJvY2VzcyBhZGRyZXNz
IHNwYWNlIGZvciB0aGUgZHluYW1pYyBsaW5rZXIgdG8gdXNlIHRoZW0uKQo+Cj4gJCByaXNjdjY0
LXVua25vd24tbGludXgtbXVzbC1vYmpkdW1wIC1zIC1qIC5nbnUuaGFzaCAtaiAuaGFzaAo+IGJ1
aWxkL3BsYXRmb3JtL2dlbmVyaWMvZmlybXdhcmUvZndfZHluYW1pYy5lbGYKPgo+IGJ1aWxkL3Bs
YXRmb3JtL2dlbmVyaWMvZmlybXdhcmUvZndfZHluYW1pYy5lbGY6ICAgICBmaWxlIGZvcm1hdCBl
bGY2NC1saXR0bGVyaXNjdgo+Cj4gQ29udGVudHMgb2Ygc2VjdGlvbiAuZ251Lmhhc2g6Cj4gIDQ5
NWM4IDAwMDAwMDAwIDAxMDAwMDAwIDAxMDAwMDAwIDFhMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4u
Cj4gIDQ5NWQ4IDAwMDAwMDAwIDAwMDAwMDAwICAgICAgICAgICAgICAgICAgICAuLi4uLi4uLgo+
IENvbnRlbnRzIG9mIHNlY3Rpb24gLmhhc2g6Cj4gIDQ5NWUwIDAxMDAwMDAwIDAxMDAwMDAwIDAw
MDAwMDAwIDAwMDAwMDAwICAuLi4uLi4uLi4uLi4uLi4uCj4gJCB4eGQgLWc0IGJ1aWxkL3BsYXRm
b3JtL2dlbmVyaWMvZmlybXdhcmUvZndfZHluYW1pYy5iaW4gfCB0YWlsIC1uNAo+IDAwMDQ5NWIw
OiBmMDQ3MDQwMCAwMDAwMDAwMCAwMzAwMDAwMCAwMDAwMDAwMCAgLkcuLi4uLi4uLi4uLi4uLgo+
IDAwMDQ5NWMwOiBlMDJkMDMwMCAwMDAwMDAwMCAwMDAwMDAwMCAwMTAwMDAwMCAgLi0uLi4uLi4u
Li4uLi4uLgo+IDAwMDQ5NWQwOiAwMTAwMDAwMCAxYTAwMDAwMCAwMDAwMDAwMCAwMDAwMDAwMCAg
Li4uLi4uLi4uLi4uLi4uLgo+IDAwMDQ5NWUwOiAwMTAwMDAwMCAwMTAwMDAwMCAwMDAwMDAwMCAw
MDAwMDAwMCAgLi4uLi4uLi4uLi4uLi4uLgo+Cj4gU2hvdWxkIEkgc2VuZCBhIGZvbGxvdy11cCBw
YXRjaCBpbmNsdWRpbmcgdGhpcyByZWFzb25pbmc/CgpTdXJlLCBzZW5kIGEgZm9sbG93LW9uIHBh
dGNoIGJ1dCB3ZSB3aWxsIHN0aWxsIG5lZWQgc29tZW9uZQp0byB0ZXN0IHRoYXQgcGF0Y2ggd2l0
aCBZb2N0byBidWlsZC4KClJlZ2FyZHMsCkFudXAKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
