Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC3FB606A31D
	for <opensbi@archiver.kernel.org>; Tue, 15 Dec 2026 07:52:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tSlp8veP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=F0H0gz1u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oB51karum7zugyhoXDUE/Yu4BS2lxl2ND1bt3HNqhTU=; b=tSlp8vePJqh6Bq9XVhHKMQEmXx
	Z8AU4yH0Kzcn85zi5195fiL4Qda3a9djCBMMK5KsWkrKKqIqryN4TjGAT/Kdy9y+J8oQQReFxNiRl
	EKshdaC9U0iSmS4mhy5Lx+MSq/dW440gle/Y6n9HaPC8himUmuoNx0vDj+4x77OYusKPgUntQrvBh
	CD2nn3UOI/MaufstYETHvo5+fteDFpl2WLR65etGNvtaWS79ZPin+QPU5qLlyVeiOB1vciSTAglXR
	HaJW3Locg/ktNkZ3jW0ZZeqBQsRQiIYzJlSDlTnnQVP32rYCJTK/iuUYKWJ6XkkGnjnGktCJIdHhY
	6GwWk+Qw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNKX-00000009pmb-18TH;
	Tue, 15 Dec 2026 07:52:13 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdNKU-00000009plO-36go
	for opensbi@lists.infradead.org;
	Tue, 15 Dec 2026 07:52:12 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-49412eb1474so210669f8f.3
        for <opensbi@lists.infradead.org>; Mon, 14 Dec 2026 23:52:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797321129; cv=none;
        d=google.com; s=arc-20260327;
        b=deQq8NJbRbIJRuuUORaJjjWdwd7yDW2ir4x6UYOWZkpJOmsjMd2zapM3r4gxBWe4BC
         VGUctxRLm6nyZcTGTAhqhfA2e9emYTxM74+/RMKGM5Tsw0Yk3Xp+LosNmM1B+yxjlmS4
         9prc4O6ahm985suYA6wIcEvhRM+P6TDxsv+g+z11KYqSq+iaK8vv2bM/dqqsYKx7Cjgy
         omqvGiojrCMoRDyRRWxjEDSlPWvZsOClhSkNKKH0HNuDmDHB2uAkAmnzLh3JE9zFfnKT
         iS2/fXE/pXzAG5E7zQTRA6fHrojddzfcB6A9Xs0hKp50GN5Q2Ea292QClJnBCQ85ReMT
         HxHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xFD13Bwzq3Ni97ouZka1lU1JABWJ1vnTHwIQXO0aONI=;
        fh=kzaInViZNSOfpfRS6IdHZX/H7OfEmg1t+EHUNhdJ0Xs=;
        b=YayiDDuLK/fi2FyWo0bcBWeiLOfp1wdKMHS6RPpR2PbLJLFVS1j/YbBSe4u1bOJgow
         60wR4mcuZhhYMF8DZGEMKHx8Mg9WVZcZE/rl0gQJ4v8Sb+drMv0NVaMDvrKeZ+Cf24fp
         QghsxzV3U48G2ZixgWNB3ffKRhCAcaiRBgOSdqyCv0DN2kPOlhfI/NamtdqZ42Ykeqx4
         zWPasTyqh5tzpUrCvrEszoM3WxYKGkKySc5unkUYlxYsOn58ryLmPIaoEpmCPr0MuCve
         U7WIuApvg2DY6HILvSsTpwT1ZGg85J5qJUzVNliUt/AcqIawDc/5/ZQ7gWglCuHc6go0
         2hcw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797321129; x=1797925929; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xFD13Bwzq3Ni97ouZka1lU1JABWJ1vnTHwIQXO0aONI=;
        b=F0H0gz1u7FQ8kKiPy+diAmQz9DPiBz2Rb0/FRbK5p/syx8SK2tSkA4d/aZnGeSmo01
         d8ufKWjKUJ9NkdAmLNTdsyorbsQyRDGLqLdVYR/xs+CvHzypvmOrImglpKvQ/Vu/j0FZ
         uSK+bnIhH4py12eMNq2KqPn53mBhci474I0noMrASMQ7DM9vHdN0qIWEUaTwW5m2PW5P
         zb7D9dLFJIG6aNt9yaV9X4LtLrZvrBsA4JDN2Z7Asx4zNCli7dRA4hlqpyrZdtZlBDUA
         x37RS7wEvOCPL8ZeQ/d5id4smTwQTh4BPsjjHJNLcS4hKFHqXZgudmeU9UQPJ2SDBcnm
         yRHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321129; x=1797925929;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xFD13Bwzq3Ni97ouZka1lU1JABWJ1vnTHwIQXO0aONI=;
        b=1URGBE5dtoKlD0ZBGuN2ldwm/GZhvAsSYGtApvhRhwrThFhWuX+Q+jhb/2cAYuVaGL
         abkHtUkej/kF0Ax8Mrn9D/C35KyoLqlBcuzncSqeU0/6T/WVLXAv7qAxNizj0GlobZv2
         VnYg18amPQjo4gosYsTFIln3zgfcmdMFXYU0XGldrlijPRIUOPl3d+DqUw1Tr9UQfTMB
         pbhI0Giv1JP6Yo823CFsWBdmWGKYj2bSS9YfeHteuBLyxz3v47uKsIw/o5/x4yT9GwF4
         h0YYPKKHxnVtXkPwoLuD0wheqY7qqEjwYKiAxmplxO7C1XqwoG5AZX0nXdCwnol37qDN
         Yb2g==
X-Gm-Message-State: AB4q+uHvYLgFbFaMRGx/2MdjgyboqxEuriAwy121d3FNqefn2zRgSWGw
	e9aUwswAX7WNwrRKjrL//ysVoov07rgrHZ7jwuRouMcFRmvg6AI/WrRXru8yuqOKcimpI5/QiQG
	hWmVtBWgcxpLeTE/ihEo8Caclx9ba/NROVpof6rHRhQ==
X-Gm-Gg: AZFdTZd2iCFu6COy7jGYfk51c7FrYZD80DEngxuZSZ0FNxHeD4VzbdtUvHB9lZbmgyL
	B1spTmBdZVSDQb8beuuVaNnacTWmrlsk+n4zGjSrBvRBglyedGxYcCxGHEY6EU3VpzD/2mzhxll
	Y2obLQs46QS2Q3NhqXd+Ckd0xgvx/p9ncanK4XnRaGspacndpkp88rDtElKyVH0HkQb+T9R6dQo
	4PKJAGInIE6lXCiZjsIvHM8yK5Liy6SVJLn3vYQIeVZ6ER+DPG1nJWEZ8eZsRzbdNXX87baK+Ua
	3hEimgKVK2pUMXUY3TcGwOgeuCxXMiqyQouRLUwcVZS4UPMKPrjl1hnCFVKZtVbjMFzFxU8bEzJ
	Fs6R+8ycunVZKXgRwA85Hd1u8WQeSXIBKiCV1n2jUpLj0LObJ8femaxd1M3WfW1EyZdxwzG9IaY
	bV38zxfYftj4G0HWnpwbO5BruGN0iBRD5wCGc9hI5DA8HJoyztwAjJokUXhFxosIJicczbtXs2g
	4bYCQ==
X-Received: by 2002:a05:6000:2c05:b0:4a3:777a:a964 with SMTP id
 ffacd0b85a97d-4e91d43dac4mr2148823f8f.0.1797321128641; Mon, 14 Dec 2026
 23:52:08 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261006193637.735638-1-nickolai@csail.mit.edu> <20261116021452.49828-1-nickolai@csail.mit.edu>
In-Reply-To: <20261116021452.49828-1-nickolai@csail.mit.edu>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 15 Dec 2026 13:21:57 +0530
X-Gm-Features: Aa3M54rda5UyQssCkXZ85t2B8JgygLb0xqVLRcTtDlG42l6ZIyWfMQOPAAsmExk
Message-ID: <CAAhSdy1Ys846o8VF06B7Ds1UiZmNM6_kkUGZztb06jn4xmE=bA@mail.gmail.com>
Subject: Re: [PATCH v2] lib: sbi: Refresh the memregion count after sanitize_domain()
To: Nickolai Zeldovich <nickolai@csail.mit.edu>
Cc: opensbi@lists.infradead.org, 
	Nickolai Zeldovich <nickolai.zeldovich@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261214_235210_795223_6921E80C 
X-CRM114-Status: GOOD (  22.17  )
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
X-Spam-Status: No, score=-15.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMTYsIDIwMjYgYXQgNzo0NOKAr0FNIE5pY2tvbGFpIFplbGRvdmljaAo8bmlj
a29sYWlAY3NhaWwubWl0LmVkdT4gd3JvdGU6Cj4KPiBGcm9tOiBOaWNrb2xhaSBaZWxkb3ZpY2gg
PG5pY2tvbGFpLnplbGRvdmljaEBnbWFpbC5jb20+Cj4KPiBhZGRfbWVtcmVnaW9uKCkgY291bnRz
IHRoZSByZWdpb25zIG9uY2UgYmVmb3JlIGl0cyBzb3J0LWFuZC1tZXJnZSBsb29wLAo+IGJ1dCBz
YW5pdGl6ZV9kb21haW4oKSBpbiB0aGF0IGxvb3AgcmVtb3ZlcyByZWdpb25zIGNvdmVyZWQgYnkg
YW5vdGhlcgo+IG9uZS4gVGhlIG1lcmdlIHN0ZXAncyBzYmlfbWVtbW92ZSgpIHRoZW4gdXNlcyB0
aGUgc3RhbGUgY291bnQgYW5kCj4gY29waWVzIHNsb3RzIHBhc3QgdGhlIHRlcm1pbmF0aW5nIGVu
dHJ5LiBUaG9zZSBzbG90cyBzdGlsbCBob2xkIGNvcGllcwo+IG9mIHRoZSBvbGQgdGVybWluYXRv
ciBhbmQgbGllIGluc2lkZSByZWdpb25zW10sIHNvIHRoZSB0YWJsZSBjb21lcyBvdXQKPiByaWdo
dCB0b2RheSwgYnV0IG9ubHkgYnkgYWNjaWRlbnQuCj4KPiBSZWNvdW50IHRoZSByZWdpb25zIGFm
dGVyIGVhY2ggc2FuaXRpemVfZG9tYWluKCkuCj4KPiBGaXhlczogMGQ1NjI5MzgxNzMxICgibGli
OiBzYmk6IEZpeCBzYmlfZG9tYWluX3Jvb3RfYWRkX21lbXJlZ2lvbigpIGZvciBtZXJnaW5nIG1l
bXJlZ2lvbnMiKQo+IFNpZ25lZC1vZmYtYnk6IE5pY2tvbGFpIFplbGRvdmljaCA8bmlja29sYWlA
Y3NhaWwubWl0LmVkdT4KCkxHVE0uCgpSZXZpZXdlZC1ieTogQW51cCBQYXRlbCA8YW51cEBicmFp
bmZhdWx0Lm9yZz4KCkFwcGxpZWQgdGhpcyBwYXRjaCB0byB0aGUgcmlzY3Yvb3BlbnNiaSByZXBv
LgoKVGhhbmtzLApBbnVwCgoKPiAtLS0KPgo+IE5vdGVzOgo+ICAgICBDaGFuZ2VzIGluIHYyOgo+
ICAgICAtIFJlYmFzZWQgb250byB0aGUgYWRkX21lbXJlZ2lvbigpIHJld29yayAoMTQ1YmQ0Y2Ms
IGM0ZjA5OGJmKSwgd2hlcmUKPiAgICAgICB0aGUgY291bnQgaXMgdGhlIGxvY2FsIG1lbXJlZ3Nf
Y291bnQuIHYxIHdhcyBiYXNlZCBvbiB0aGUgbWFzdGVyIG9mCj4gICAgICAgdGhlIHRpbWUgKDg3
NDBlMGEzKTsgdGhlIHJvb3RfbWVtcmVnc19jb3VudCBpdCBjaGFuZ2VkIHdhcyB0aGUgbG9jYWwK
PiAgICAgICB2YXJpYWJsZSBhZGRlZCBieSBkZTM3NjI1Miwgbm90IHRoZSByZW1vdmVkIGdsb2Jh
bC4KPiAgICAgLSBTaG9ydGVyIHNvdXJjZSBjb21tZW50IGFuZCBtZXNzYWdlLgo+Cj4gICAgIHYx
OiBodHRwczovL2xvcmUua2VybmVsLm9yZy9yLzIwMjYxMDA2MTkzNjM3LjczNTYzOC0xLW5pY2tv
bGFpQGNzYWlsLm1pdC5lZHUKPgo+ICAgICBUZXN0ZWQgb24gUUVNVSB2aXJ0IHdpdGggYSB0ZXN0
LW9ubHkgdWFydDgyNTAgY2hhbmdlIHRoYXQgYWxzbyBhZGRzIGEKPiAgICAgNjQgS2lCIHJhbmdl
IGNvdmVyaW5nIHRoZSBjb25zb2xlIHBhZ2U6IHdpdGhvdXQgdGhlIHBhdGNoLAo+ICAgICBhZGRf
bWVtcmVnaW9uKCkgbWVyZ2VzIHdpdGggYSBjb3VudCBvZiA3IGZvciA2IGxpdmUgcmVnaW9uczsg
d2l0aCBpdCwKPiAgICAgdGhlIGNvdW50cyBhbHdheXMgbWF0Y2guIFRoZSBmaW5hbCByZWdpb24g
dGFibGUgaXMgdGhlIHNhbWUuCj4KPiAgICAgVGhpcyBwYXRjaCB3YXMgd3JpdHRlbiB3aXRoIHRo
ZSBhc3Npc3RhbmNlIG9mIGFuIEFJIGFnZW50Lgo+Cj4gIGxpYi9zYmkvc2JpX2RvbWFpbi5jIHwg
MyArKysKPiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQo+Cj4gZGlmZiAtLWdpdCBh
L2xpYi9zYmkvc2JpX2RvbWFpbi5jIGIvbGliL3NiaS9zYmlfZG9tYWluLmMKPiBpbmRleCA0MmZl
NTYzMi4uZjcxMWY2YmMgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZG9tYWluLmMKPiArKysg
Yi9saWIvc2JpL3NiaV9kb21haW4uYwo+IEBAIC04MzUsNiArODM1LDkgQEAgc3RhdGljIGludCBh
ZGRfbWVtcmVnaW9uKHN0cnVjdCBzYmlfZG9tYWluICpkb20sIGNvbnN0IHN0cnVjdCBzYmlfZG9t
YWluX21lbXJlZ2kKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gcmM7Cj4gICAgICAg
ICAgICAgICAgIH0KPgo+ICsgICAgICAgICAgICAgICAvKiBzYW5pdGl6ZV9kb21haW4oKSBtYXkg
aGF2ZSByZW1vdmVkIGNvdmVyZWQgcmVnaW9ucyAqLwo+ICsgICAgICAgICAgICAgICBtZW1yZWdz
X2NvdW50ID0gc2JpX2RvbWFpbl91c2VkX21lbXJlZ2lvbnMoZG9tKTsKPiArCj4gICAgICAgICAg
ICAgICAgIC8qIE1lcmdlIGNvbnNlY3V0aXZlIG1lbXJlZ2lvbnMgd2l0aCBzYW1lIG9yZGVyIGFu
ZCBmbGFncyAqLwo+ICAgICAgICAgICAgICAgICByZWdfbWVyZ2VkID0gZmFsc2U7Cj4gICAgICAg
ICAgICAgICAgIHNiaV9kb21haW5fZm9yX2VhY2hfbWVtcmVnaW9uKGRvbSwgbnJlZykgewo+Cj4g
YmFzZS1jb21taXQ6IGVkNzAyNTZkZDIyYzA5OTYyZDE0NmU0MzM4MzQyMzk4MjVlZjA2MTYKPiAt
LQo+IDIuNTMuMAo+CgotLSAKb3BlbnNiaSBtYWlsaW5nIGxpc3QKb3BlbnNiaUBsaXN0cy5pbmZy
YWRlYWQub3JnCmh0dHA6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vb3Bl
bnNiaQo=
