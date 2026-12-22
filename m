Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2476B606A31A
	for <opensbi@archiver.kernel.org>; Tue, 22 Dec 2026 04:58:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=W8fHPQJ9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=cEvR7Zzf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3GZdt6ql7QsCgt3KlBnGYQYoXOCfVmmeo+LT9fMu8hg=; b=W8fHPQJ9CH6rIGXlW5ck8n8Flb
	d2OfVXHjWXr9lHm/DezeuDeXh9lgQESKLcMYX3Edz+qxj8x0PrFjz5qKSFH8XDGopTvsyEgVmcTRA
	q3YldmIZ5BFKYHT8mScZFertwmEuFLks+CvRbSYERpHfnDaNvhRQgSokvLfC78QjVMYSXU/s/Med7
	LpZu8jCR20RKooN/WKpNdoG2j2EH3SEuvoF2U02atjZdLS6DEVxnvi4XrAQB9BI/6qnSuaMI7tXTf
	vAe128Gkjsbu9icLGzfjNW0KQBwzUi3AoD87+9F6+ez5LaZ8hZhx2DG4qTjNNXTscEDWlpyNct5hO
	2Uy5VjnQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrxZ-00000009hzi-1FT6;
	Tue, 22 Dec 2026 04:58:49 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfrxW-00000009hzC-1nOw
	for opensbi@lists.infradead.org;
	Tue, 22 Dec 2026 04:58:47 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so2219775e9.3
        for <opensbi@lists.infradead.org>; Mon, 21 Dec 2026 20:58:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797915524; cv=none;
        d=google.com; s=arc-20260327;
        b=hUpnR0zPHviUpFWt6Nf3JCYhViREA7mvcFnEOYzDN9tM0S5tCe7yD5IK4qKp/qn06w
         m5pEczPZnW6x1QSopKTwQQXk9AzXdsBp9TLKqsypJxAxpiiW9tnZZzUSKTzqnnq2Yxm7
         eiSoMy3j12x31Rp9OOrHUuGZxU01tLbD0wkipqbHzzz4JN1IwKV0VfI62V3f7IZBnetF
         esQF0j9ai4jkKpNAN8S3TbH9mn7pWunpC0wBEAIFaKu1SWy3UNjTLkcdgXcI4Uq9o+4/
         o9+vycu0rfXPr/bGoCgYyIBS4SZdDZUopx0smSias3uwYps/W2slKIFz06ZVoMkDNF3E
         UchA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fTLaOUB9x336BbaIoRGLFUpT3SyB8X9unfyJ74HcLvc=;
        fh=mUfI7YJ8VmC+D5kVgznQ6quAZPdkwGZpBF/O3LekF4E=;
        b=eSWkLRsCI84tJ+RgZkimOGIbDJIpUY32q49iwN7cg+FOeqrGvkxWlrO+5l5AOY0D4y
         YtFhP2U67FlPnzEv4ZJozksnZJ0oGabkQ86lJAvFUiARCXFQNcSa76LTNPPOpcPoNZUA
         /mdHGu6d09jBkcOjpbeQ8ugND4PpgeGgEMeoPDf6wSnbm/+g1SBNMXOvhoQsGh82FTJ7
         /N2ozKjztjI78Ngr01VkhRs50eIA8OuQXaCwxv8R9zfOUm6RVK3M4lKTci73sGW+yj4V
         eovoTL08ut5sxou838cunxqgCvRbfNB17fm7L5kOG11DnF0o7Xoq3j5rt1GRuqE+tYLU
         4EhQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797915524; x=1798520324; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fTLaOUB9x336BbaIoRGLFUpT3SyB8X9unfyJ74HcLvc=;
        b=cEvR7ZzfecpXFl1l8/PQhu+5TxKWFFDSrTqHqUKEAiL9g/vCTAUG4Dy40h4wqaOD6M
         T70IjDBHPKXSlRq9UFXlh5pPQ/1rQMepTrovf6pCCk2hCuosGJj3QOVp8k/xn2FuQOn6
         AnHlZ22KfuEnbTkdt4VDr8SJZj7I4+8GbWIvLtjHSRjO+TUV4OwEBAVdBonHBcN0glvF
         Qdm74OmcEscXf7TE0LEe17G8wD6T27GSf80r+lMa+IcNQFr1bqUq7LfM4qtofzEmavia
         jERV/VmTzV6n0TVOdCwb4DmnixKVtJ3oxFY7+PGoiRqp2Ll2EZgwtBj5HRDtLECXtXz7
         iEhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797915524; x=1798520324;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fTLaOUB9x336BbaIoRGLFUpT3SyB8X9unfyJ74HcLvc=;
        b=QHGjqH0qTX+x6+dbiR027c/KWsvbIUrhYT6Agk0WEOfCe5tahYA4CDYjh8Q+cHgXrm
         3a7bSNrjyq+M0gNydDbdLbGVyouA6KbiiieedLcsq3wBWn0rZgO+lRO5WNbX3v0sAzjd
         daNkCl1tGQg1fjtx0Otv6XKG4wQkU1dsJsFKRuJtj56dplg9gJACMKl7VHHXCDbU9L3G
         tQvXtUo8u6YXwgcOFCiAV8SpzGx/p0dbxk7IkY+Qeeb+MMhtcnotC2S6Os+FBOtUHewF
         xzKxtvIbputfp89wi1/PbZxrY3yBV3TdImJz4iV/3BQNMJWAKDIRFLMpQP4H7zZY6jmR
         U+eQ==
X-Gm-Message-State: AB4q+uF1oCuOJ4/2RccmDeW5Igg9VrA/jwRplaT24ECj6AQ3mIIhN1xX
	4Zz7fhyXmUhu7QHqRZxFNXjOJscUFiuKrgtY6bPjI21ErAoCGaIyXv2Sf3/BLSVVnilUaCb7CD0
	L5QuR7mL/zAee8te78IwqSx8YItO8Njl6cQRYsyb3plfc/dn44a696/0=
X-Gm-Gg: AZFdTZfptJaooDP6mQ36fnpx0utEh+CTfJRD8sJHxbBv27Fqeigk6V1n1qY7WYt0C+p
	S9fhnp2tVx9Hz18IWG2OX0IuUaGi/EEz1cLnlPClAxucBajXcV32j/vFW+3YWDOfvV0uwIyc8in
	GZXof7IjWZqzoeH6QA/wS74/6uVLRwvf4FoD9crPrSbVSq6TaI3AQU6E26cGHTFB/MPVl7UpX6S
	1rVfiNQ/hc/HQS5WkXPzx7lAVoPsMMcPc4wjZVZPZuZZKQhdLapxqFRtpiydEr2snSBrRiS2vUF
	8AQTmzEeSDudIWZqewTAN1aBQFO9QQCYfDJzrSCtVqGB6XqblgGnkqi1OpQRizX9SHH14L2UJLm
	iMDneRr1u4DVVXbhrCB9DXFWgfmqeTvdMD7wMMIC8bSoh6nfmtGBV6AEmpVLyAYeJFFdxoyNrpi
	VwIQIW61z5dFx/hjAO+xMmMA/U/W+3CTOGvLSWe/xkW1BiTLAXv1ol3yc6QGhmH8y6D/S4f5qIL
	uW/Ow==
X-Received: by 2002:a05:600c:470a:b0:4bc:23a9:d35e with SMTP id
 5b1f17b1804b1-4bdcf8beb35mr13471765e9.10.1797915524066; Mon, 21 Dec 2026
 20:58:44 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204232538.736152-1-david.garcia@aheadcomputing.com>
In-Reply-To: <20261204232538.736152-1-david.garcia@aheadcomputing.com>
From: Anup Patel <anup@brainfault.org>
Date: Tue, 22 Dec 2026 10:28:32 +0530
X-Gm-Features: Aa3M54o2iKGBA3Tt5jxcq0LWx_haFWmJ-jPn3q4UUSvrUzYKnvPWfE0ottvG7X0
Message-ID: <CAAhSdy0XDjVPAeeSCFes1x=j0qNtZJ5Uz6Zu5V2qQ+2bpnXg2A@mail.gmail.com>
Subject: Re: [PATCH] lib: sbi: dbtr: release all triggers on hart warm start
To: "David E. Garcia Porras" <david.garcia@aheadcomputing.com>
Cc: opensbi@lists.infradead.org, 
	Himanshu Chauhan <himanshu.chauhan@oss.qualcomm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_205846_497311_7A6C694D 
X-CRM114-Status: GOOD (  26.97  )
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBEZWMgNSwgMjAyNiBhdCA0OjU24oCvQU0gRGF2aWQgRS4gR2FyY2lhIFBvcnJhcwo8
ZGF2aWQuZ2FyY2lhQGFoZWFkY29tcHV0aW5nLmNvbT4gd3JvdGU6Cj4KPiBPbiBhIGhhcnQgd2Fy
bSBzdGFydCAoSFNNIEhBUlRfU1RPUCBmb2xsb3dlZCBieSBIQVJUX1NUQVJUKSwKPiBzYmlfZGJ0
cl9pbml0KCkgc2tpcHMgdGhlIHRyaWdnZXIgcHJvYmUuIEl0IGRpc2FibGVzIHRoZSBzaGFyZWQK
PiBtZW1vcnkgYW5kIHNldHMgYXZhaWxhYmxlX3RyaWdzIGJhY2sgdG8gdG90YWxfdHJpZ3MsIGJ1
dCBpdCBrZWVwcwo+IGV2ZXJ5IHRyaWdnZXIgb2YgdGhlIHByZXZpb3VzIHN1cGVydmlzb3IgaW5z
dGFuY2UgTUFQUEVEIGluIHRoZQo+IHRyaWdnZXIgc3RhdGUgYW5kIGFybWVkIGluIHRkYXRhMS90
ZGF0YTIvdGRhdGEzLgo+Cj4gVGhlIG5ldyBzdXBlcnZpc29yIGluc3RhbmNlIGRpZCBub3QgaW5z
dGFsbCB0aGVzZSB0cmlnZ2VycyBhbmQgZG9lcwo+IG5vdCBrbm93IGFib3V0IHRoZW0sIGJ1dCB0
aGV5IHN0aWxsIGZpcmUuIEFsc28sIGF2YWlsYWJsZV90cmlncyBubwo+IGxvbmdlciBtYXRjaGVz
IHRoZSBNQVBQRUQgdHJpZ2dlcnM6Cj4gLSBUUklHR0VSX0lOU1RBTEwgb2YgdG90YWxfdHJpZ3Mg
dHJpZ2dlcnMgcGFzc2VzIHRoZSBjb3VudCBjaGVjawo+ICAgYW5kIHRoZW4gZmFpbHMgd2l0aCBT
QklfRVJSX0ZBSUxFRC4KPiAtIFRSSUdHRVJfVU5JTlNUQUxMIG9mIGEgc3RhbGUgdHJpZ2dlciBy
YWlzZXMgYXZhaWxhYmxlX3RyaWdzIGFib3ZlCj4gICB0b3RhbF90cmlncy4KPgo+IFJlbGVhc2Ug
YWxsIHRyaWdnZXJzIG9mIHRoZSBoYXJ0IG9uIGEgd2FybSBzdGFydDogY2xlYXIgdGhlIGhhcmR3
YXJlCj4gdHJpZ2dlciB3aXRoIGRidHJfdHJpZ2dlcl9jbGVhcigpIGFuZCByZXNldCB0aGUgc29m
dHdhcmUgc3RhdGUgd2l0aAo+IHNiaV90cmlnZ2VyX2luaXQoKSwga2VlcGluZyB0aGUgcHJvYmVk
IHR5cGUgbWFzayBhbmQgaW5kZXguIFRoaXMKPiBtYXRjaGVzIG90aGVyIHBlci1oYXJ0IGV4dGVu
c2lvbnMgKGZvciBleGFtcGxlIFBNVSksIHdoaWNoIGFsc28gZHJvcAo+IHRoZWlyIGNvbmZpZ3Vy
YXRpb24gb24gYSB3YXJtIHN0YXJ0Lgo+Cj4gTW92ZSBkYnRyX3RyaWdnZXJfY2xlYXIoKSBhYm92
ZSBzYmlfZGJ0cl9pbml0KCkgc28gdGhhdCB0aGUgbmV3Cj4gaGVscGVyIGNhbiB1c2UgaXQuCj4K
PiBGaXhlczogOTdmMjM0ZjE1Yzk2ICgibGliOiBzYmk6IEludHJvZHVjZSB0aGUgU0JJIGRlYnVn
IHRyaWdnZXJzIGV4dGVuc2lvbiBzdXBwb3J0IikKPiBBc3Npc3RlZC1ieTogQ2xhdWRlOmNsYXVk
ZS1vcHVzLTUtNQo+IFNpZ25lZC1vZmYtYnk6IERhdmlkIEUuIEdhcmNpYSBQb3JyYXMgPGRhdmlk
LmdhcmNpYUBhaGVhZGNvbXB1dGluZy5jb20+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJp
c2N2L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKPiAtLS0KPiAgbGliL3NiaS9zYmlfZGJ0
ci5jIHwgNDMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLQo+ICAx
IGZpbGUgY2hhbmdlZCwgMzEgaW5zZXJ0aW9ucygrKSwgMTIgZGVsZXRpb25zKC0pCj4KPiBkaWZm
IC0tZ2l0IGEvbGliL3NiaS9zYmlfZGJ0ci5jIGIvbGliL3NiaS9zYmlfZGJ0ci5jCj4gaW5kZXgg
Yzk3ZTYyNWYuLjYzNzIxYmIxIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2RidHIuYwo+ICsr
KyBiL2xpYi9zYmkvc2JpX2RidHIuYwo+IEBAIC0yMjksNiArMjI5LDMzIEBAIHN0YXRpYyBpbmxp
bmUgdm9pZCBzYmlfZnJlZV90cmlnZ2VyKHN0cnVjdCBzYmlfZGJ0cl90cmlnZ2VyICp0cmlnKQo+
ICAgICAgICAgaGFydF9zdGF0ZS0+YXZhaWxhYmxlX3RyaWdzKys7Cj4gIH0KPgo+ICtzdGF0aWMg
dm9pZCBkYnRyX3RyaWdnZXJfY2xlYXIoc3RydWN0IHNiaV9kYnRyX3RyaWdnZXIgKnRyaWcpCj4g
K3sKPiArICAgICAgIGlmICghdHJpZyB8fCAhKHRyaWctPnN0YXRlICYgUlZfREJUUl9CSVRfTUFT
SyhUUywgTUFQUEVEKSkpCj4gKyAgICAgICAgICAgICAgIHJldHVybjsKPiArCj4gKyAgICAgICBj
c3Jfd3JpdGUoQ1NSX1RTRUxFQ1QsIHRyaWctPmluZGV4KTsKPiArICAgICAgIGNzcl93cml0ZShD
U1JfVERBVEExLCAweDApOwo+ICsgICAgICAgdGRhdGFfd3JpdGVfc2FmZShDU1JfVERBVEEyLCAw
eDApOwo+ICsgICAgICAgdGRhdGFfd3JpdGVfc2FmZShDU1JfVERBVEEzLCAweDApOwo+ICt9Cj4g
Kwo+ICsvKgo+ICsgKiBSZWxlYXNlIGFsbCB0cmlnZ2VycyBvZiB0aGUgaGFydCwgaW4gc29mdHdh
cmUgYW5kIGluIGhhcmR3YXJlLiBVc2VkIG9uCj4gKyAqIGEgd2FybSBzdGFydCwgd2hlcmUgdGhl
IG5ldyBzdXBlcnZpc29yIGluc3RhbmNlIGRpZCBub3QgaW5zdGFsbCB0aGVtLgo+ICsgKi8KPiAr
c3RhdGljIHZvaWQgZGJ0cl9oYXJ0X3RyaWdnZXJzX3Jlc2V0KHN0cnVjdCBzYmlfZGJ0cl9oYXJ0
X3RyaWdnZXJzX3N0YXRlICpocykKPiArewo+ICsgICAgICAgc3RydWN0IHNiaV9kYnRyX3RyaWdn
ZXIgKnRyaWc7Cj4gKyAgICAgICB1MzIgaTsKPiArCj4gKyAgICAgICBmb3IgKGkgPSAwOyBpIDwg
aHMtPnRvdGFsX3RyaWdzOyBpKyspIHsKPiArICAgICAgICAgICAgICAgdHJpZyA9ICZocy0+dHJp
Z2dlcnNbaV07Cj4gKyAgICAgICAgICAgICAgIGRidHJfdHJpZ2dlcl9jbGVhcih0cmlnKTsKPiAr
ICAgICAgICAgICAgICAgc2JpX3RyaWdnZXJfaW5pdCh0cmlnLCB0cmlnLT50eXBlX21hc2ssIHRy
aWctPmluZGV4KTsKPiArICAgICAgIH0KPiArfQo+ICsKPiAgaW50IHNiaV9kYnRyX2luaXQoc3Ry
dWN0IHNiaV9zY3JhdGNoICpzY3JhdGNoLCBib29sIGNvbGRib290KQo+ICB7Cj4gICAgICAgICBz
dHJ1Y3Qgc2JpX3RyYXBfaW5mbyB0cmFwID0gezB9Owo+IEBAIC0yNTksOCArMjg2LDExIEBAIGlu
dCBzYmlfZGJ0cl9pbml0KHN0cnVjdCBzYmlfc2NyYXRjaCAqc2NyYXRjaCwgYm9vbCBjb2xkYm9v
dCkKPiAgICAgICAgIHNiaV9kYnRyX2Rpc2FibGVfc2htZW0oaGFydF9zdGF0ZSk7Cj4KPiAgICAg
ICAgIC8qIFNraXAgcHJvYmluZyB0cmlnZ2VycyBpZiBhbHJlYWR5IHByb2JlZCAqLwo+IC0gICAg
ICAgaWYgKGhhcnRfc3RhdGUtPnByb2JlZCkKPiArICAgICAgIGlmIChoYXJ0X3N0YXRlLT5wcm9i
ZWQpIHsKPiArICAgICAgICAgICAgICAgLyogV2FybSBzdGFydDogZG8gbm90IGtlZXAgdHJpZ2dl
cnMgb2YgdGhlIHByZXZpb3VzIGluc3RhbmNlICovCj4gKyAgICAgICAgICAgICAgIGRidHJfaGFy
dF90cmlnZ2Vyc19yZXNldChoYXJ0X3N0YXRlKTsKPiAgICAgICAgICAgICAgICAgZ290byBfcHJv
YmVkOwo+ICsgICAgICAgfQo+Cj4gICAgICAgICBmb3IgKGkgPSAwOyBpIDwgUlZfTUFYX1RSSUdH
RVJTOyBpKyspIHsKPiAgICAgICAgICAgICAgICAgY3NyX3dyaXRlX2FsbG93ZWQoQ1NSX1RTRUxF
Q1QsICZ0cmFwLCBpKTsKPiBAQCAtNTUyLDE3ICs1ODIsNiBAQCBzdGF0aWMgdm9pZCBkYnRyX3Ry
aWdnZXJfZGlzYWJsZShzdHJ1Y3Qgc2JpX2RidHJfdHJpZ2dlciAqdHJpZykKPiAgICAgICAgIGNz
cl93cml0ZShDU1JfVERBVEExLCB0cmlnLT50ZGF0YTEpOwo+ICB9Cj4KPiAtc3RhdGljIHZvaWQg
ZGJ0cl90cmlnZ2VyX2NsZWFyKHN0cnVjdCBzYmlfZGJ0cl90cmlnZ2VyICp0cmlnKQo+IC17Cj4g
LSAgICAgICBpZiAoIXRyaWcgfHwgISh0cmlnLT5zdGF0ZSAmIFJWX0RCVFJfQklUX01BU0soVFMs
IE1BUFBFRCkpKQo+IC0gICAgICAgICAgICAgICByZXR1cm47Cj4gLQo+IC0gICAgICAgY3NyX3dy
aXRlKENTUl9UU0VMRUNULCB0cmlnLT5pbmRleCk7Cj4gLSAgICAgICBjc3Jfd3JpdGUoQ1NSX1RE
QVRBMSwgMHgwKTsKPiAtICAgICAgIHRkYXRhX3dyaXRlX3NhZmUoQ1NSX1REQVRBMiwgMHgwKTsK
PiAtICAgICAgIHRkYXRhX3dyaXRlX3NhZmUoQ1NSX1REQVRBMywgMHgwKTsKPiAtfQo+IC0KPiAg
c3RhdGljIGludCBkYnRyX3RyaWdnZXJfc3VwcG9ydGVkKHVuc2lnbmVkIGxvbmcgdHlwZSkKPiAg
ewo+ICAgICAgICAgc3dpdGNoICh0eXBlKSB7Cj4gLS0KPiAyLjQzLjAKCi0tIApvcGVuc2JpIG1h
aWxpbmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
