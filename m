Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5982F606A31A
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfa2sHL7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=TjoPI8Gf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/cT8CEbsHjqGna/Fkg3nnfblbVRiFx6X8xPfQ7IjxGY=; b=jfa2sHL7m9KrloBDfczlh5dVpw
	Bm+k4c3I4yeBHvGi1+DCASp8Qqy8E4pOM6kDPNi+CfcyJVscWWZYDzCYs5ABQ/HI6a7rCwNh+qfgH
	nA5LhdOyDSxYvM2bDK0HYhAMejdSEz1OzMtmgKmDzhNbeptW6KWpVQ5JgXRMqChPtMJ+WxUPhC2if
	8uvVXGkkDytYfWNo1FVRRF3Xw4Z2LMu9bNxuaN6qZ86PsUqAmtImOhNlCOfFLBcP1SGypRO0v+BXf
	jXMhrJir/i87eltSr7woS65X07CW5ZS5sWT2zRt4rj3Gxoul1MwL8VAPh49bZq/facmKflhbJc8MJ
	Qo8KGnxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3NU-0000000GIEG-05Mu;
	Fri, 25 Dec 2026 11:22:28 +0000
Received: from mail-wm1-x334.google.com ([2a00:1450:4864:20::334])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3NR-0000000GIDI-1v34
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:22:26 +0000
Received: by mail-wm1-x334.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso32103085e9.3
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:22:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798197743; cv=none;
        d=google.com; s=arc-20260327;
        b=rvIVSNR1ivcoZ620OqeeREUhv4AX3Us6xkB68chdEmPNsIPCPTsN5L2Tt4ofJPootv
         830xu+SSIGNAWXKlokCcCwTjXfn9/Iccp3pbtP/Uv8iZx6HC/ej6Z3UCW+0Ks8IQguRk
         VpeDXJ+C1tnNbtGyfAPxelnX6fV0ZcTpVOTY4YjcaSRw9o4Dh9BJDOlxxldQmIUgNIfw
         sRl4FE98wGK52nHqTdWR/GBVN/+pLuDNRyxsEFac6Wp9zV5aiPJuHH2lH/Kju861JjII
         Pp4hwD3wTqVlDzqVgoi7U+xc5g2Lk5QMtMPPtgMyXomKeNaOn8a0LhI13tznFh/5k/Xt
         4m+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ED30aeQsRuXP+m1YAC6VUH1oRbbuWdhYeqvUUTL4BVA=;
        fh=lj7hwFqLRep0NFIb7VQp6dyz04Ug+altadCpqKR03Bc=;
        b=QYjzoEbavCw7GD5OGf7vfN9qp3c4t3tCkPR0UeGN5q4PZZwDq9beQHp6QSryGXlqjN
         Xc9QTeZAS1Epxplq/YoTUkRUGYgh+G2gSfhS+DnOjD+RmVv3TgHOUvzAokxIovdBprsc
         Y9mAYddl/E2lXyb4fYj58pFpwpbXFwZTyh/8Y3wcFGAn7Slb1lqPFjlGXQwVDn66PPCk
         Xz9EDC8+JMjFTiUVDUAjwC0bAxBbK/4xLB/ZpFLhZExuUYatkfHc3ZF/5xB5cP2Dhy3/
         7s8lSqCqt2NJHJB2XG+/Epw7o3QrdzoHNIzqk0J52DasnSAoOmKlPD/XqpsTNiXwPG1Z
         2vxQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798197743; x=1798802543; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ED30aeQsRuXP+m1YAC6VUH1oRbbuWdhYeqvUUTL4BVA=;
        b=TjoPI8GfX2+YvhP6Cto7lOqzTggzwhBqFMFZcTTwC3wyNa7ZDJlluUwJQU09bL4c+O
         WLQOrwxx9+CIxAPhnsRPu9P21cpTpQ7231Fq3I6HMA/D9kuZ8ABSHl18H2JDrNzhZ00n
         RIGh7YMKtmuq6ovoJeAfLOXGf0et1kZCk6guACT8+x5sgesBLQmBuRTXn4hVC3RaHqSp
         TO0gTrD7hacQB+uLIgLSWmX/kDS349gLt4Rxnwx5d/Q49lpzpuT6Jkh3kNDm0vL57+dW
         eezjYFPtReG0izc4vSha3N4yaZ8YHn4aAWJ2jUAV8eOQM5q9R40wXuBy7qdMWUnxNryy
         UX9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197743; x=1798802543;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ED30aeQsRuXP+m1YAC6VUH1oRbbuWdhYeqvUUTL4BVA=;
        b=tza992tfRs9mDMgc2MSkrydAspSl5Z5fojgAkHq/Xfqb6lfWYT4ZUMGWkziV+VDIkp
         Od/yP+sPseU91I+x+ga5yt5dVx3nX1sw0gFqecPI/h8Z+JiJUL1MDVxpIqCizy0jtpDY
         5oD0KhzvSlcgjFRHUQuM6F4jB/JkAMQjzwPhkIuhw7UTUhDKIUeNzaK3NJJYI0evCzoa
         rqc5E3JkB2j3SDj3AvcLUnh90p68Db549pu980kdHbnp3H9MNWuZINglcLEAmvh6hAsS
         z+iu2bDBBHPzHq9RIYOS6JS3bRHuLEQPptQjpzlT7uMuLkf1UM/7HlxCnqk1Svv7OTtY
         vffQ==
X-Gm-Message-State: AB4q+uEcEjNuo2XkHyTtDDVpmJP+YmGjvS+3oW4MUc45muDi5AQuobry
	yRwfbUe8LXfU/KVA8rqjHU5bw5kNnmspOhqdGfEProa3UemX+YUYjUuBxNoxS3r5HvJ4msV6kHm
	oCZlKEjT+mV7SPjZeUa5vSlrlI1ViKcXkSPSXiYY+351O8iYVcYs/IT1Iag==
X-Gm-Gg: AZFdTZcEgdmdYoPGVa+4kiYjP5vfFAqW470wx8QGoctRJ2PMWLPihhjtL9IqHwgyTTV
	kx/x7eqfBd20tg6vIR+n7trRgyI2h6J0yIUoUbJ77BkoHQfFr04iHbvcj1WHQBC38PS/DkExFcE
	NZtmj3+gnCgyZXe/x3nKPmHWVSZLW/cs4YM7mqpc93XRsNGwQ/f89YHysWcB2VQck1DVCHZlqlr
	eFnvVCPMqYzDLQo9gLHHHvowNCIrIZbumQ9M7MGTBBDk3+yfCeqGx8Lxzk2hy1K0QEn1Py4VjFC
	zLuswFA07ydndu3aBXroXBqWZpXnk264s1uNUTZXn1gAJvXJpXD0nL0KKxEs5I6T4Y4N8YFjxVr
	AFZRCyWxRBiZcrYzLT8tuYs/3tL2PGONaXt7oDcn5L94/zUOg6CI06mrHTxqYQ1vKocFd3kP4bl
	mQVpAjSpgeFUCZLy35xwfPgDhdGw9VNQYWTVO0VYSRxmERe27iD9PtGZqEAGPKxwvDBqSkQ2n6q
	ROuTw==
X-Received: by 2002:a05:600c:37c3:b0:4bd:cc46:8669 with SMTP id
 5b1f17b1804b1-4bdcf8d62f3mr214894365e9.22.1798197743539; Fri, 25 Dec 2026
 03:22:23 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <opensbi-bridge-m1-0-30071c04ed76@gmail.com> <opensbi-bridge-m1-1-30071c04ed76@gmail.com>
In-Reply-To: <opensbi-bridge-m1-1-30071c04ed76@gmail.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:52:12 +0530
X-Gm-Features: Aa3M54pePjYTAIScVE0MbGrU8k2JT24oV27ODeISEktrp1KrTVg82l703sprI9A
Message-ID: <CAAhSdy0LZzc3x77HfpACYC-+ScwP==28KfFVX8yFWX1M3ku12A@mail.gmail.com>
Subject: Re: [PATCH 2/2] docs: domain_bridge: Use the channel ID property the
 driver reads
To: =?UTF-8?Q?Jo=C3=A3o_Peixoto?= <joaopeixotooficial@gmail.com>
Cc: opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_032225_538784_94609C17 
X-CRM114-Status: GOOD (  18.57  )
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
b3Rvb2ZpY2lhbEBnbWFpbC5jb20+IHdyb3RlOgo+Cj4gVGhlIGRvY3VtZW50IG5hbWVzIHRoZSBj
aGFubmVsIElEcyBvcGVuc2JpLGRlc3RpbmF0aW9uLWNoYW5uZWwtaWQgYW5kCj4gb3BlbnNiaSxz
b3VyY2UtY2hhbm5lbC1pZCwgYnV0IGZkdF9tcHh5X3JwbWlfYnJpZGdlLmMgcmVhZHMKPiByaXNj
dixzYmktbXB4eS1jaGFubmVsLWlkIG9uIHRoZSBicmlkZ2Ugbm9kZSBhbmQgb24gZWFjaCBzb3Vy
Y2Ugbm9kZSwKPiB0aGUgcHJvcGVydHkgdGhlIG90aGVyIE1QWFkgUlBNSSBub2RlcyB1c2UgdG9v
LiBBIGJyaWRnZSB3cml0dGVuIGZyb20KPiB0aGUgZG9jdW1lbnQgZmFpbHMgdG8gaW5pdCB3aXRo
IFNCSV9FTk9ERVYuCj4KPiBVc2UgcmlzY3Ysc2JpLW1weHktY2hhbm5lbC1pZCBpbiB0aGUgcHJv
cGVydHkgbGlzdCBhbmQgaW4gdGhlIGV4YW1wbGUuCj4KPiBGaXhlczogODk0Y2EzODliNDY4ICgi
ZG9jczogYWRkIE9wZW5TQkkgZG9tYWluIGJyaWRnZSBkb2N1bWVudGF0aW9uIikKPiBTaWduZWQt
b2ZmLWJ5OiBKb8OjbyBQZWl4b3RvIDxqb2FvcGVpeG90b29maWNpYWxAZ21haWwuY29tPgoKTEdU
TS4KClJldmlld2VkLWJ5OiBBbnVwIFBhdGVsIDxhbnVwQGJyYWluZmF1bHQub3JnPgoKQXBwbGll
ZCB0aGlzIHBhdGNoIHRvIHRoZSByaXNjdi9vcGVuc2JpIHJlcG8uCgpUaGFua3MsCkFudXAKCj4g
LS0tCj4gIGRvY3MvZG9tYWluX2JyaWRnZS5tZCB8IDEwICsrKysrLS0tLS0KPiAgMSBmaWxlIGNo
YW5nZWQsIDUgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkKPgo+IGRpZmYgLS1naXQgYS9k
b2NzL2RvbWFpbl9icmlkZ2UubWQgYi9kb2NzL2RvbWFpbl9icmlkZ2UubWQKPiBpbmRleCBiNTc5
NzgwNy4uYzg2NjZlYWUgMTAwNjQ0Cj4gLS0tIGEvZG9jcy9kb21haW5fYnJpZGdlLm1kCj4gKysr
IGIvZG9jcy9kb21haW5fYnJpZGdlLm1kCj4gQEAgLTg3LDcgKzg3LDcgQEAgVGhlIGJyaWRnZSBu
b2RlIGhhcyB0aGUgZm9sbG93aW5nIHByb3BlcnRpZXM6Cj4gICAgUlBNSSByZXF1ZXN0LWZvcndh
cmRpbmcgYnJpZGdlLCB1c2UKPiAgICBgIm9wZW5zYmkscnBtaS1tcHh5LXJlcWZ3ZC1icmlkZ2Ui
YC4KPiAgLSBgcmlzY3YsZG9tYWluYCAocmVxdWlyZWQpIOKAlCBwaGFuZGxlIG9mIHRoZSBkZXN0
aW5hdGlvbiBkb21haW4uCj4gLS0gYG9wZW5zYmksZGVzdGluYXRpb24tY2hhbm5lbC1pZGAgKHJl
cXVpcmVkKSDigJQgTVBYWSBjaGFubmVsIElEIHVzZWQgYnkgdGhlCj4gKy0gYHJpc2N2LHNiaS1t
cHh5LWNoYW5uZWwtaWRgIChyZXF1aXJlZCkg4oCUIE1QWFkgY2hhbm5lbCBJRCB1c2VkIGJ5IHRo
ZQo+ICAgIGRlc3RpbmF0aW9uLgo+Cj4gICMjIyBTb3VyY2Ugbm9kZQo+IEBAIC05Niw3ICs5Niw3
IEBAIEVhY2ggc291cmNlIGlzIGEgY2hpbGQgb2YgdGhlIGJyaWRnZSBub2RlIGFuZCBoYXMgdGhl
IGZvbGxvd2luZyBwcm9wZXJ0aWVzOgo+Cj4gIC0gYGNvbXBhdGlibGVgIChyZXF1aXJlZCkg4oCU
IGlkZW50aWZpZXMgdGhlIHNvdXJjZSBwcm90b2NvbCBvciBzZXJ2aWNlLgo+ICAtIGByaXNjdixk
b21haW5gIChyZXF1aXJlZCkg4oCUIHBoYW5kbGUgb2YgdGhlIHNvdXJjZSBkb21haW4uCj4gLS0g
YG9wZW5zYmksc291cmNlLWNoYW5uZWwtaWRgIChyZXF1aXJlZCkg4oCUIE1QWFkgY2hhbm5lbCBJ
RCB1c2VkIGJ5IHRoZSBzb3VyY2UuCj4gKy0gYHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwtaWRgIChy
ZXF1aXJlZCkg4oCUIE1QWFkgY2hhbm5lbCBJRCB1c2VkIGJ5IHRoZSBzb3VyY2UuCj4KPiAgQSBi
cmlkZ2UgbWF5IGNvbnRhaW4gbXVsdGlwbGUgc291cmNlIG5vZGVzLiBFYWNoIHNvdXJjZSBoYXMg
aXRzIG93bgo+ICBjb21wYXRpYmxlIHN0cmluZywgZG9tYWluLCBhbmQgY2hhbm5lbCBJRC4gU291
cmNlIGFuZCBkZXN0aW5hdGlvbiBkb21haW5zCj4gQEAgLTEwOCwxNyArMTA4LDE3IEBAIGNvbmZp
Z3VyZWQgZm9yIGEgYnJpZGdlIG11c3QgaGF2ZSBpZGVudGljYWwgcG9zc2libGUtaGFydCBzZXRz
Lgo+ICBicmlkZ2UwOiB1bnRydXN0ZWQtdG8tdHJ1c3RlZC1icmlkZ2Ugewo+ICAgICAgY29tcGF0
aWJsZSA9ICJvcGVuc2JpLHJwbWktbXB4eS1yZXFmd2QtYnJpZGdlIjsKPiAgICAgIHJpc2N2LGRv
bWFpbiA9IDwmdGRvbWFpbj47Cj4gLSAgICBvcGVuc2JpLGRlc3RpbmF0aW9uLWNoYW5uZWwtaWQg
PSA8MHgyPjsKPiArICAgIHJpc2N2LHNiaS1tcHh5LWNoYW5uZWwtaWQgPSA8MHgyPjsKPgo+ICAg
ICAgc291cmNlMCB7Cj4gICAgICAgICAgY29tcGF0aWJsZSA9ICJvcGVuc2JpLHJwbWktbXB4eS1y
ZXFmd2QtbW0iOwo+ICAgICAgICAgIHJpc2N2LGRvbWFpbiA9IDwmdWRvbWFpbj47Cj4gLSAgICAg
ICAgb3BlbnNiaSxzb3VyY2UtY2hhbm5lbC1pZCA9IDwweDE+Owo+ICsgICAgICAgIHJpc2N2LHNi
aS1tcHh5LWNoYW5uZWwtaWQgPSA8MHgxPjsKPiAgICAgIH07Cj4KPiAgICAgIHNvdXJjZTEgewo+
ICAgICAgICAgIGNvbXBhdGlibGUgPSAib3BlbnNiaSxycG1pLW1weHktcmVxZndkLXRlZSI7Cj4g
ICAgICAgICAgcmlzY3YsZG9tYWluID0gPCZ1ZG9tYWluPjsKPiAtICAgICAgICBvcGVuc2JpLHNv
dXJjZS1jaGFubmVsLWlkID0gPDB4Mz47Cj4gKyAgICAgICAgcmlzY3Ysc2JpLW1weHktY2hhbm5l
bC1pZCA9IDwweDM+Owo+ICAgICAgfTsKPiAgfTsKPgo+IC0tCj4gb3BlbnNiaSBtYWlsaW5nIGxp
c3QKPiBvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKPiBodHRwOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkKCi0tIApvcGVuc2JpIG1haWxpbmcgbGlzdApv
cGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFp
bG1hbi9saXN0aW5mby9vcGVuc2JpCg==
