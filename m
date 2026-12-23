Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64213606A31A
	for <opensbi@archiver.kernel.org>; Wed, 23 Dec 2026 12:16:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wh3Jl+Xm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=LE4Mg1tG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vkh6v5wjkegE7eycgCPSVL0f9SpAIfK33WMMHQ6uvys=; b=wh3Jl+XmwdHTzRBitGFc2fGQkT
	VHYCddG9mCNy3D2RtQsKqdy8j57JLp58HkXUFTw7+NWWEnr5sVDwtBoSyGROfGW13OPh0wJ31lxkB
	rk/nXbT2BdsKiizpWcJ8J5KOQfebb0c8Ed2UYf1a2Qc2ihCTM4kb3B6Br+mN97TI9EEL04PLwiMPw
	ksy8n7MaAcTxNKeilOC5EwFqdCulUNY50MuJa1pbGsVwNAyQaayNGVFV7kKYqQ9ZR2j+zY021luvX
	cW8VqEImCYTi4sToCSjeYYhM5JeisVxr9Mo5e9U3XmGpVzr6vP4wW42eX/HLlOG2rBhPBzJzB1x1m
	dxT9XfHA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLH1-0000000D7s7-2HJH;
	Wed, 23 Dec 2026 12:16:51 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLGy-0000000D7qa-1OlC
	for opensbi@lists.infradead.org;
	Wed, 23 Dec 2026 12:16:49 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4efce28383aso1122763f8f.1
        for <opensbi@lists.infradead.org>; Wed, 23 Dec 2026 04:16:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798028206; cv=none;
        d=google.com; s=arc-20260327;
        b=goQXt3yHEIOICnRibHHzm97lxaNFxpcfZsaxvuXMKD7o0mZNKBrPwe8h2aeNvzSVui
         PLxxt4DIxUgDYpkdre9SkbvB8QLho9HrL1y8SIG9d47/qBoq4FqJaYMPhyxtFtnMF7Nf
         OHw23EBxySuwfmugrx9c0+WRCPiPYLFshwhJa/Su7pKKhrYXJm43gA2kMf9dYEKrBTRH
         od2RsNpv7Sd2ptl6ciGG1tew02F8X542h9e08QheJfX0wqLamVmV/M2DQQaXLmE7y5R3
         jG72M/H4EGldeZIjw0LekolbOH2luKghO7wihIlhzV6fACEZS7Q42tzaAldY7/SwRMt0
         z6zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Yaoq9URPpIHYs+rsf8R+NeRtMxIUqOOiM96IJ3Glwzo=;
        fh=0zT0KIhzoSwcNHB1qjkFnm3a0fIlWkoMaRsX5JMO/sA=;
        b=eYpDCDEcEs93Bd4yDkgT4WjGh8qHJ5HMDWwFhKK/8Jh/Xh5cmqRQwq7UNPvInEbqo3
         671hhoFOckgxAk4yvt7vETm6aSLRIEjcdEo2P74VW8BL56klt5FrlC8dVOE4VYBsUUrH
         NvdxiExurJvfwwV4EABWqnuBa7AdOWXIxGsS21ISeQnnjCT2tl4to2mzypvlYISsUSnE
         +7ju1HnBUMLh3LY9deAezwqD//RWd9Ndft+rDeB/9BzISzcauMUlN1aMJjmg8zHcCqhK
         ZfmRKlFXeSPMn81S+DU0CHAQ/kpa1er5iYYTIfZ7shjteUEKD2E5WkrjST6l7RPMctGO
         DsrA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798028206; x=1798633006; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yaoq9URPpIHYs+rsf8R+NeRtMxIUqOOiM96IJ3Glwzo=;
        b=LE4Mg1tGJxs7omcbnpDjtd4pfgg7SKl90Alye39YNvkTAtC/bbRsdlbKDe19xyK59L
         o3ayx8To9wgu5HFF81Vz1aX6AlAwtLf43VrAdcLdzjdWqbctZtUU4Y82ZKcPmSoXgLnk
         Ck8EQa2BOP7CXQtpB7kUY2xhld/70S7XKI+SyY5nBkFH7nfqs8vJknxi2PPDlZKsgNId
         q4y8LWK8XWk80sFMEseP1xsxNMVok9dwtKh6HkUs8vnIQM7XEEOIGmZBkfwvSQ4bDJZn
         iLFcsYwbMmDfCLC0GAUTS0ZW8wewPt9HRlau/AvLkNyQiQqG7P31C9clDkaHSQQd/OtD
         htNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028206; x=1798633006;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yaoq9URPpIHYs+rsf8R+NeRtMxIUqOOiM96IJ3Glwzo=;
        b=IJDAuuCQAJTbBT+o2g6UF94eU0KiNi4YzFrsdf4bVKv8WnhyeAzIJXfNiBHR7N6xmz
         xlEbU7pduOX+/VtW1jTWwAGAXnO6Bf3zqNJLGJKX/IHBQ3RFX0q0+ECGaIYM+2ECgVIq
         vR3/MUumyeX1YXDRu3xigPse2O92miRrLDrZUwmyaaHsMkrWVYUyNCYf1TZq8qvuCV/N
         QInUUGNCHIXobPvfO2AHse7BsgNjnPkSQHWoD3pmE7qC+yrJyBcz0yjwXYG3tDc/exjp
         6n9meRjEUpcDKADN39h+5IQVPkFYFO/6ydkWQJ8s/ASDyC6Fs4RIiOPDrkak3+UzdP7/
         KlEQ==
X-Gm-Message-State: AB4q+uHsKdzc3VQkS5dTIqKEhTbGJ7eWf/5LyfJYtye0ypkIJ9tgvVij
	ikTAdYExkN7PVK+bmy5e5rtv5skJhD+thHIdyl0waMWBlMlrHwsHVvyCeQkkGgI2n6mqsQDTbUV
	5XFKS7FPyltD4n1a+GnLkYteSx7QE9zpluFS+OyGz7A==
X-Gm-Gg: AZFdTZfzzaIC9cF+Pxzal7QNAX5axxWeMMRcGmov8UC6U8629vpzUx9Y1XoCnzujf9Y
	+OW2ieZAeGcpqTsroAjosB5VwiLEFndWjglEpfhbk1jJ8IsqvcO3JAyEsJ6dWZvjeIlf96PHN3w
	aO2bTkY7CYxzxrcck/i5391hk+iBqIusIN1qwiJdY0yRbUhBCn5CacJxCxrAf5IRf1opfTVj9/S
	GQ+c1d6dmxh7E3RS5XfQ9QJh3oAPkFN/gXszPQLZPmJhfmrEFz0FZBiaAyPWWeYX696OIBAGk1i
	h969ARLyDPIDzSJyvUlagIYZUUtWtaLFIiSuRE65B9RNdElbffUjzZdxMCkBn0+hgQ46a3OS0PV
	RXevkUzykJHBZyz0upEVVAKiAcYZVbPE4o3Rm9BURW99uR5/0x3S6BZrV8OtBtpUYpojxve0pJp
	SGMT7dW/q3gxp+6nt07BLJyP6uz1GxjDdDIUoSqRZBa3sY/8NEFvbbtef9FLvxiC9aY1vTK0Kpl
	d4ZkQ==
X-Received: by 2002:a05:6000:2381:b0:4ef:855a:4eb2 with SMTP id
 ffacd0b85a97d-4effb7a5c47mr10191292f8f.2.1798028206386; Wed, 23 Dec 2026
 04:16:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204043505.2947233-1-samuel.holland@sifive.com> <20261204043505.2947233-7-samuel.holland@sifive.com>
In-Reply-To: <20261204043505.2947233-7-samuel.holland@sifive.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 23 Dec 2026 17:46:34 +0530
X-Gm-Features: Aa3M54rvI17Hi1iQKA_sztTib89VkoQ253x9g3JSaw1yQ4vYIp_yQ2xRp-rzrC4
Message-ID: <CAAhSdy1qN3gnxZppo-w_GRzs0T-MNqFagPXio2maJpYy96aPSg@mail.gmail.com>
Subject: Re: [PATCH 6/8] firmware: Discard sections used only for dynamic linking
To: Samuel Holland <samuel.holland@sifive.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261223_041648_398760_17721F37 
X-CRM114-Status: GOOD (  19.08  )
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

T24gRnJpLCBEZWMgNCwgMjAyNiBhdCAxMDowNeKAr0FNIFNhbXVlbCBIb2xsYW5kCjxzYW11ZWwu
aG9sbGFuZEBzaWZpdmUuY29tPiB3cm90ZToKPgo+IFdpdGhvdXQgZXhwbGljaXQgaGFuZGxpbmcg
aW4gdGhlIGxpbmtlciBzY3JpcHQsIHRoZXNlIHNlY3Rpb25zIGNvbnN1bWUKPiBzcGFjZSBpbiB0
aGUgYWRkcmVzcyBtYXAsIGFuZCB0aHVzIGluY3JlYXNlIHRoZSBzaXplIG9mIHRoZSAuYmluIGZp
bGUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBTYW11ZWwgSG9sbGFuZCA8c2FtdWVsLmhvbGxhbmRAc2lm
aXZlLmNvbT4KPiAtLS0KPgo+ICBmaXJtd2FyZS9md19iYXNlLmxkUyAgICAgICAgICAgfCAxMyAr
KysrKystLS0tLS0tCj4gIGZpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUyB8ICA1ICsrKysr
Cj4gIDIgZmlsZXMgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMoLSkKPgo+
IGRpZmYgLS1naXQgYS9maXJtd2FyZS9md19iYXNlLmxkUyBiL2Zpcm13YXJlL2Z3X2Jhc2UubGRT
Cj4gaW5kZXggNGRiZDk0NjYuLjIxNTQ2MGVmIDEwMDY0NAo+IC0tLSBhL2Zpcm13YXJlL2Z3X2Jh
c2UubGRTCj4gKysrIGIvZmlybXdhcmUvZndfYmFzZS5sZFMKPiBAQCAtMzksMTEgKzM5LDYgQEAK
PiAgICAgICAgICAgICAgICAgLiA9IEFMSUdOKDgpOwo+ICAgICAgICAgfQo+Cj4gLSAgICAgICAu
ZHluc3ltIDoKPiAtICAgICAgIHsKPiAtICAgICAgICAgICAgICAgKiguZHluc3ltKQo+IC0gICAg
ICAgfQo+IC0KPiAgICAgICAgIC4gPSBBTElHTigweDEwMDApOyAvKiBFbnN1cmUgbmV4dCBzZWN0
aW9uIGlzIHBhZ2UgYWxpZ25lZCAqLwo+Cj4gICAgICAgICAucmVsYS5keW4gOiB7Cj4gQEAgLTYw
LDggKzU1LDcgQEAKPiAgICAgICAgICAqIFBNUCByZWdpb25zIG11c3QgYmUgdG8gYmUgcG93ZXIt
b2YtMi4gUlgvUlcgd2lsbCBoYXZlIHNlcGFyYXRlCj4gICAgICAgICAgKiByZWdpb25zLCBzbyBl
bnN1cmUgdGhhdCB0aGUgc3BsaXQgaXMgcG93ZXItb2YtMi4KPiAgICAgICAgICAqLwo+IC0gICAg
ICAgLiA9IEFMSUdOKDEgPDwgTE9HMkNFSUwoKFNJWkVPRigucm9kYXRhKSArIFNJWkVPRigudGV4
dCkKPiAtICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICsgU0laRU9GKC5keW5zeW0pICsg
U0laRU9GKC5yZWxhLmR5bikpKSk7Cj4gKyAgICAgICAuID0gQUxJR04oMSA8PCBMT0cyQ0VJTChT
SVpFT0YoLnRleHQpICsgU0laRU9GKC5yb2RhdGEpICsgU0laRU9GKC5yZWxhLmR5bikpKTsKPgo+
ICAgICAgICAgUFJPVklERShfZndfcndfc3RhcnQgPSAuKTsKPgo+IEBAIC0xMDYsNiArMTAwLDEx
IEBACj4KPiAgICAgICAgIFBST1ZJREUoX2Z3X2VuZCA9IC4pOwo+Cj4gKyAgICAgICAvRElTQ0FS
RC8gOgo+ICsgICAgICAgewo+ICsgICAgICAgICAgICAgICAqKC5keW5hbWljIC5keW5zdHIgLmR5
bnN5bSAuZ251Lmhhc2ggLmhhc2gpCj4gKyAgICAgICB9Cj4gKwoKSSB0aGluayBmb3IgdGltZSBi
ZWluZyB3ZSBzaG91bGQga2VlcCAiLmdudS5oYXNoIiBhbmQgIi5oYXNoIiBzZWN0aW9uLgpBbHNv
LCB0aGVzZSBzZWN0aW9ucyBoYXZlIG5vIGltcGFjdCBvbiBmaW5hbCBmbGF0IGJpbmFyeS4gSSB3
aWxsIHVwZGF0ZQphdCB0aGUgdGltZSBvZiBtZXJnaW5nLgoKPiAgICAgICAgIC8qIGxkLmJmZCBh
bHdheXMgYWRkcyBfR0xPQkFMX09GRlNFVF9UQUJMRV8sIG9yIHRoaXMgd291bGQgYmUgemVyby4g
Ki8KPiAgICAgICAgIEFTU0VSVCgoU0laRU9GKC5nb3QpIDw9IDgpLAo+ICAgICAgICAgICAgICAg
ICAiRmlybXdhcmUgc2hvdWxkIG5vdCBoYXZlIGEgR09ULiBVc2UgYGxsYWAgaW5zdGVhZCBvZiBg
bGFgIGluIGFzc2VtYmx5LiIpCj4gZGlmZiAtLWdpdCBhL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3Qu
ZWxmLmxkUyBiL2Zpcm13YXJlL3BheWxvYWRzL3Rlc3QuZWxmLmxkUwo+IGluZGV4IDIwNTI3YTQ1
Li42NzE1NWFhMSAxMDA2NDQKPiAtLS0gYS9maXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMK
PiArKysgYi9maXJtd2FyZS9wYXlsb2Fkcy90ZXN0LmVsZi5sZFMKPiBAQCAtODksNiArODksMTEg
QEAgU0VDVElPTlMKPgo+ICAgICAgICAgUFJPVklERShfcGF5bG9hZF9lbmQgPSAuKTsKPgo+ICsg
ICAgICAgL0RJU0NBUkQvIDoKPiArICAgICAgIHsKPiArICAgICAgICAgICAgICAgKiguZHluYW1p
YyAuZHluc3RyIC5keW5zeW0gLmdudS5oYXNoIC5oYXNoKQo+ICsgICAgICAgfQo+ICsKPiAgICAg
ICAgIC8qIGxkLmJmZCBhbHdheXMgYWRkcyBfR0xPQkFMX09GRlNFVF9UQUJMRV8sIG9yIHRoaXMg
d291bGQgYmUgemVyby4gKi8KPiAgICAgICAgIEFTU0VSVCgoU0laRU9GKC5nb3QpIDw9IDgpLAo+
ICAgICAgICAgICAgICAgICAiRmlybXdhcmUgc2hvdWxkIG5vdCBoYXZlIGEgR09ULiBVc2UgYGxs
YWAgaW5zdGVhZCBvZiBgbGFgIGluIGFzc2VtYmx5LiIpCj4gLS0KPiAyLjU2LjEKPgo+Cj4gLS0K
PiBvcGVuc2JpIG1haWxpbmcgbGlzdAo+IG9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwo+IGh0
dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3BlbnNiaQoKT3RoZXJ3
aXNlLCBMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+
CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywK
QW51cAoKLS0gCm9wZW5zYmkgbWFpbGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9y
ZwpodHRwOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
