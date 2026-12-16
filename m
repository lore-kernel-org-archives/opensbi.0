Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159C9606A320
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 14:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=a8ylxbaP;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=XVYLD2DG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KGhP+i5um6exUSYtd8pYxQd76+VhMi2LXwELiW4RWUU=; b=a8ylxbaPXvuEBkPY6HnJbhGzSW
	ILgacnkWWoDyb6anGmWBLtFzMNv+LnDLrUipp2/xg6M0DcLoIslw5rzU8udatpDo9vj1XO5frBO/y
	iI5Hbr0XvkOvuac0wGzbqlnGRhnercfheTEOjfa1+5EWxttjri1e4aMJM0uTSDIoWI/eX1h6TWvx9
	kAbRCS/KDcqoJqmpOHsRsb9Arfw3+lGFZw8u85BCtT4NTGv3tNtwR4iB74mP0mYTrWt9zk/XWo5Fi
	TLSwXLucABGB1M+pqDXvjea573I+BPiWkcJbd1XJE9KT68OfuhA3RUTIaZ35kOHNVD54zFe22rvW2
	l/WCOjag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqAs-0000000E3HL-3QAg;
	Wed, 16 Dec 2026 14:40:10 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqAn-0000000E3Gu-0xlP
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 14:40:07 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so74715f8f.0
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 06:40:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797432003; cv=none;
        d=google.com; s=arc-20260327;
        b=lw2a8lanre3Gy2uGvStAsKyghsTpR8AQvbMuBX+t17hxdPv0TE+6Wb0STN3p5tVxCl
         QJDw3s2VuYfRmOwl/Tuf+F5lGHlLoBZj7jFigdaVaZyJaVfk2QvZdSyWMyp54lemCiMd
         bNUweJC0cdoWRN6BStp+mvxckYtH93K/9M+XzDivQgCdHPACzU2ZfEUvUD1ml8DWRvki
         ldrZKjL7v7Dw89Zuw6yzt9yO0VIp3G5PBlK6CWmCIJl7/f4REO6O6e96hKGZ7MJf0WEu
         DH0mLKYFCN+RNO+bOXbWj2+Z8jdO5bk0aYEJXGdCKvMsv33OQQSy1KWMKyyOjqwcWIPZ
         3CTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=kQS6R+BQOSpksfiyZAMAT67qdo02HxWnMvM5vql2ZFM=;
        fh=B4rQAXgVSWWZ8+4kKzZhheRAka7RVQeM/7Ys4yRPPgg=;
        b=oWm/JxBC+Lu6oyvAjRmYdd4LHJl3q+SkbsqAjUl0R6qLq/d2G4bnN788sdhXnqmF0e
         8M/EkS5SiduKM/o0IpJG5YxDw1T0bkuppI7acn4ul2pcLzoyujzbXpM4seeP/RGDFctf
         MXqEbkzEbsfvC/JrdvLmhwtSP0r2wv169ZshFD3xcbe2lvNn6yK+txssWLu8eCx+r4NJ
         xN4y+MgugvvTZISZeUgrMhQmqYSJGM6Qy/H6PmAVNTG2R+VkWQ1qvXh7hQ/CtkMVJ6od
         /FF6JcP8LiAoqj6xwDQsNnJNCAC4iXix8pvqW5fKOg4tq19tW6W+vKDYAbaXRn9B6nmO
         WhYw==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797432003; x=1798036803; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kQS6R+BQOSpksfiyZAMAT67qdo02HxWnMvM5vql2ZFM=;
        b=XVYLD2DGPlBFD0iNv0ffLccQvdJx+2Gzc4nL/Hs5JwTojIdj4sz5uuHyPk3r97iqBM
         iwpaldNaDObcjSK6Gc3kNvp/Qlcj+HqoetIKoDbTqZ1dGLjwRNdncmfXqlzYg4ly9/1l
         RAFZWjAzoGpGPMl48oHtYYAyKEWsbdNG1nBafzPCFTMU3o/cjYozfQVv0IEbxzKY2HFD
         +T1/3pxoPF0uV48qoMuWRLfk4pm4ZaF98axv/JuWTm+qZBiW3Yh2rHDdWxaow6hOqS5J
         t9PbxRZpz3N4SeDyzS+hvuBD0+oMjuibD/gAVyPaxV5a5MlSfdvY7nmzOptdOJCLBCS7
         icKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432003; x=1798036803;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kQS6R+BQOSpksfiyZAMAT67qdo02HxWnMvM5vql2ZFM=;
        b=xTpWiXb/PSqL7xDeOeDfo15I1OL7pvOwe17oVk0ZuuHawfJ587ivqVcp9JetF8MWVA
         kc3LF+K2myXyB3RGzgEG2UmJT4oTRj4RBgBGkojdTLLBa43CJnK3HjSbskGmrkMH6pO7
         hbxIidMAYI130vYakBPYGv/BWUFzhVdZZs4AJtK4TNSm/3KwuNZlGqP3igOKiEsvNn3S
         pu9ob3nfvXQbBv/s4XMywzJd6iE5krcXAdV3nB1LspmyefjDgaKDEViRKN58U1koMQlO
         nHQqev2LjtQZq9J2Nf+6my5GgsZK7gANnUp+Irfa6NcfjBKwkexJy3cHiSENsjvoyn2L
         Q93w==
X-Forwarded-Encrypted: i=1; AL+hErEpQs4TWwes1OC5SQucygu8L8csQ+nQgfi62s7k7iH1Rmgm0prfPx6umlhPBuz7Uv2j4aD/69fQ@lists.infradead.org
X-Gm-Message-State: AB4q+uF4fS/4AnUgDQGKJCrgumO4NXyhzVJD0OwBHHTu7vNCecnfDnkA
	h0DFFwZeQzA/G0KmgfON70/LD/dArmq1d+epU7yxETjWpLqB+XCLyhz45kuCuBlKlvtMcEAB9Yv
	1clJWdFReKBxz9B/ZXsaVDcFY/oHnGvGVhUSb1qdljCBs20QUQ7UvIQg=
X-Gm-Gg: AZFdTZcxqCV5GuJhRNIoID/jdGOdozRVep489MQ5ZWVWOpyU3jyZkeCb4mR50xDloMN
	Ve/iiCH1/WPxiBC1hf3Z1FFJ4wBochYzj+LBVQRINfQ3gZNbCfxlhbFBZWfk6U0959HFJTyDFoY
	5JW0ZDBDoN++6amBZuf4ixqBjJWtqigjJcpkGxoLeeT+XG70rnfuMcRIHUDT/itBjfXM54LG5u5
	tAjoebaJr4bIsOpNTHNtZRFz6cW6Vb+myLm3kbNb5BYI5w1de17/Ey32z/rg2ORruyRfMYBikl9
	gvXajLPSe8WrsdrMGW5KS/QyC8xgjPxR+4zEGl8/3bNKN1p+1CprYtSfVzX3pcyff+HdvRR+cqk
	Pe1iem2JenR5kNWrwEVhrrafnQqf14amZkecqqmXpH431KqiNi4vNBbvFPECWxb1Abc1rOSdEb0
	ilirbamXQlOkv4BGON4pqph7t03HDXahg4TdWtcNH3VNJCsaOrzGj/gexAHxVzeEPHHh+ANMpiY
	msyFw==
X-Received: by 2002:adf:e19a:0:b0:4e9:c84a:33bb with SMTP id
 ffacd0b85a97d-4eb8427af80mr347504f8f.13.1797432002499; Wed, 16 Dec 2026
 06:40:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com> <20261120231119.90214-7-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120231119.90214-7-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 20:09:50 +0530
X-Gm-Features: Aa3M54r4wmyGy_-jY-_FncYU0Ylf6cF5LcvHv3FA6Lo7zKQnDk-0lCE3gVSvotM
Message-ID: <CAAhSdy0ZKcKG0qT6Vd74xs6DazKQWJpjR+sRh1t08yz7FgNxAQ@mail.gmail.com>
Subject: Re: [PATCH 6/7] lib: sbi: dbtr: report the failing index of UPDATE
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_064005_323254_C60E9A36 
X-CRM114-Status: GOOD (  18.17  )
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gU2F0LCBOb3YgMjEsIDIwMjYgYXQgNDo0MeKAr0FNIEhlaW5yaWNoIFNjaHVjaGFyZHQKPGhl
aW5yaWNoLnNjaHVjaGFyZHRAY2Fub25pY2FsLmNvbT4gd3JvdGU6Cj4KPiBUaGUgc3BlY2lmaWNh
dGlvbiBzYXlzIHRoYXQgc2JpX2RlYnVnX3VwZGF0ZV90cmlnZ2VycygpIHJldHVybnMgdGhlCj4g
YXJyYXkgaW5kZXggaSBvZiB0aGUgZmFpbGluZyB0cmlnZ2VyIGNvbmZpZ3VyYXRpb24gaW4gc2Jp
cmV0LnZhbHVlLCBhbmQKPiB6ZXJvIG9uIHN1Y2Nlc3MsIGxpa2Ugc2JpX2RlYnVnX2luc3RhbGxf
dHJpZ2dlcnMoKS4KPgo+IFRoZSB1cGRhdGUgZnVuY3Rpb24gaGFkIG5vIG91dHB1dCBwYXJhbWV0
ZXIgYW5kIHRoZSBlY2FsbCBoYW5kbGVyIGRpZAo+IG5vdCBwYXNzIG9uZSwgc28gc2JpcmV0LnZh
bHVlIHdhcyBhbHdheXMgemVyby4gQSBmYWlsdXJlIGluIHRoZSBzZWNvbmQKPiBlbnRyeSBvZiBh
IGJhdGNoIGxvb2tlZCBsaWtlIGEgZmFpbHVyZSBvZiB0aGUgZmlyc3Qgb25lLgo+Cj4gUGFzcyAm
b3V0LT52YWx1ZSB0byBzYmlfZGJ0cl91cGRhdGVfdHJpZygpIGFuZCBzZXQgaXQgdG8gdGhlIGFy
cmF5IGluZGV4Cj4gb24gZXZlcnkgZmFpbHVyZSBpbnNpZGUgdGhlIGxvb3AuCj4KPiBTaWduZWQt
b2ZmLWJ5OiBIZWlucmljaCBTY2h1Y2hhcmR0IDxoZWlucmljaC5zY2h1Y2hhcmR0QGNhbm9uaWNh
bC5jb20+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2L29wZW5zYmkgcmVwby4KClRo
YW5rcywKQW51cAoKCj4gLS0tCj4gIGluY2x1ZGUvc2JpL3NiaV9kYnRyLmggICB8IDIgKy0KPiAg
bGliL3NiaS9zYmlfZGJ0ci5jICAgICAgIHwgNSArKysrLQo+ICBsaWIvc2JpL3NiaV9lY2FsbF9k
YnRyLmMgfCAyICstCj4gIDMgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAzIGRlbGV0
aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2luY2x1ZGUvc2JpL3NiaV9kYnRyLmggYi9pbmNsdWRl
L3NiaS9zYmlfZGJ0ci5oCj4gaW5kZXggODZhZjAzZjIuLmFiMjAzOGYyIDEwMDY0NAo+IC0tLSBh
L2luY2x1ZGUvc2JpL3NiaV9kYnRyLmgKPiArKysgYi9pbmNsdWRlL3NiaS9zYmlfZGJ0ci5oCj4g
QEAgLTEyNiw3ICsxMjYsNyBAQCBpbnQgc2JpX2RidHJfdW5pbnN0YWxsX3RyaWcodW5zaWduZWQg
bG9uZyB0cmlnX2lkeF9iYXNlLAo+ICBpbnQgc2JpX2RidHJfZW5hYmxlX3RyaWcodW5zaWduZWQg
bG9uZyB0cmlnX2lkeF9iYXNlLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBs
b25nIHRyaWdfaWR4X21hc2spOwo+ICBpbnQgc2JpX2RidHJfdXBkYXRlX3RyaWcodW5zaWduZWQg
bG9uZyBzbW9kZSwKPiAtICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyB0cmln
X2NvdW50KTsKPiArICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyB0cmlnX2Nv
dW50LCB1bnNpZ25lZCBsb25nICpvdXQpOwo+ICBpbnQgc2JpX2RidHJfZGlzYWJsZV90cmlnKHVu
c2lnbmVkIGxvbmcgdHJpZ19pZHhfYmFzZSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgIHVu
c2lnbmVkIGxvbmcgdHJpZ19pZHhfbWFzayk7Cj4KPiBkaWZmIC0tZ2l0IGEvbGliL3NiaS9zYmlf
ZGJ0ci5jIGIvbGliL3NiaS9zYmlfZGJ0ci5jCj4gaW5kZXggMDFiNzRmNWYuLmE2Yjg2MGRhIDEw
MDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2RidHIuYwo+ICsrKyBiL2xpYi9zYmkvc2JpX2RidHIu
Ywo+IEBAIC05NDMsNyArOTQzLDcgQEAgaW50IHNiaV9kYnRyX2VuYWJsZV90cmlnKHVuc2lnbmVk
IGxvbmcgdHJpZ19pZHhfYmFzZSwKPiAgfQo+Cj4gIGludCBzYmlfZGJ0cl91cGRhdGVfdHJpZyh1
bnNpZ25lZCBsb25nIHNtb2RlLAo+IC0gICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBs
b25nIHRyaWdfY291bnQpCj4gKyAgICAgICAgICAgICAgICAgICAgICAgIHVuc2lnbmVkIGxvbmcg
dHJpZ19jb3VudCwgdW5zaWduZWQgbG9uZyAqb3V0KQo+ICB7Cj4gICAgICAgICB1bnNpZ25lZCBs
b25nIHRyaWdfaWR4Owo+ICAgICAgICAgc3RydWN0IHNiaV9kYnRyX3RyaWdnZXIgKnRyaWc7Cj4g
QEAgLTk3Myw2ICs5NzMsNyBAQCBpbnQgc2JpX2RidHJfdXBkYXRlX3RyaWcodW5zaWduZWQgbG9u
ZyBzbW9kZSwKPiAgICAgICAgICAgICAgICAgdHJpZ19pZHggPSBlbnRyeS0+aWQuaWR4Owo+Cj4g
ICAgICAgICAgICAgICAgIGlmICh0cmlnX2lkeCA+PSBocy0+dG90YWxfdHJpZ3MpIHsKPiArICAg
ICAgICAgICAgICAgICAgICAgICAqb3V0ID0gX2lkeDsKPiAgICAgICAgICAgICAgICAgICAgICAg
ICBzYmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfdW5tYXBfcmFuZ2UoKHVuc2lnbmVkIGxvbmcpZW50
cnksIHNpemVvZigqZW50cnkpKTsKPiAgICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gU0JJ
X0VSUl9JTlZBTElEX1BBUkFNOwo+ICAgICAgICAgICAgICAgICB9Cj4gQEAgLTk4MCw2ICs5ODEs
NyBAQCBpbnQgc2JpX2RidHJfdXBkYXRlX3RyaWcodW5zaWduZWQgbG9uZyBzbW9kZSwKPiAgICAg
ICAgICAgICAgICAgdHJpZyA9IElOREVYX1RPX1RSSUdHRVIodHJpZ19pZHgpOwo+Cj4gICAgICAg
ICAgICAgICAgIGlmICghKHRyaWctPnN0YXRlICYgUlZfREJUUl9CSVRfTUFTSyhUUywgTUFQUEVE
KSkpIHsKPiArICAgICAgICAgICAgICAgICAgICAgICAqb3V0ID0gX2lkeDsKPiAgICAgICAgICAg
ICAgICAgICAgICAgICBzYmlfaGFydF9wcm90ZWN0aW9uX3RlbXBfdW5tYXBfcmFuZ2UoKHVuc2ln
bmVkIGxvbmcpZW50cnksIHNpemVvZigqZW50cnkpKTsKPiAgICAgICAgICAgICAgICAgICAgICAg
ICByZXR1cm4gU0JJX0VSUl9GQUlMRUQ7Cj4gICAgICAgICAgICAgICAgIH0KPiBAQCAtOTg3LDYg
Kzk4OSw3IEBAIGludCBzYmlfZGJ0cl91cGRhdGVfdHJpZyh1bnNpZ25lZCBsb25nIHNtb2RlLAo+
ICAgICAgICAgICAgICAgICByYyA9IGRidHJfY2hlY2tfdHJpZ2dlcl9jb25maWcoaHMsIHRyaWcs
ICZlbnRyeS0+ZGF0YSwKPiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHRkYXRhMl9pbXBsLCB0ZGF0YTNfaW1wbCk7Cj4gICAgICAgICAgICAgICAgIGlmIChy
Yykgewo+ICsgICAgICAgICAgICAgICAgICAgICAgICpvdXQgPSBfaWR4Owo+ICAgICAgICAgICAg
ICAgICAgICAgICAgIHNiaV9oYXJ0X3Byb3RlY3Rpb25fdGVtcF91bm1hcF9yYW5nZSgodW5zaWdu
ZWQgbG9uZyllbnRyeSwgc2l6ZW9mKCplbnRyeSkpOwo+ICAgICAgICAgICAgICAgICAgICAgICAg
IHJldHVybiByYzsKPiAgICAgICAgICAgICAgICAgfQo+IGRpZmYgLS1naXQgYS9saWIvc2JpL3Ni
aV9lY2FsbF9kYnRyLmMgYi9saWIvc2JpL3NiaV9lY2FsbF9kYnRyLmMKPiBpbmRleCA3MDRhZjVh
NC4uYjg2Y2U1YjMgMTAwNjQ0Cj4gLS0tIGEvbGliL3NiaS9zYmlfZWNhbGxfZGJ0ci5jCj4gKysr
IGIvbGliL3NiaS9zYmlfZWNhbGxfZGJ0ci5jCj4gQEAgLTQzLDcgKzQzLDcgQEAgc3RhdGljIGlu
dCBzYmlfZWNhbGxfZGJ0cl9oYW5kbGVyKHVuc2lnbmVkIGxvbmcgZXh0aWQsIHVuc2lnbmVkIGxv
bmcgZnVuY2lkLAo+ICAgICAgICAgICAgICAgICByZXQgPSBzYmlfZGJ0cl9lbmFibGVfdHJpZyhy
ZWdzLT5hMCwgcmVncy0+YTEpOwo+ICAgICAgICAgICAgICAgICBicmVhazsKPiAgICAgICAgIGNh
c2UgU0JJX0VYVF9EQlRSX1RSSUdHRVJfVVBEQVRFOgo+IC0gICAgICAgICAgICAgICByZXQgPSBz
YmlfZGJ0cl91cGRhdGVfdHJpZyhzbW9kZSwgcmVncy0+YTApOwo+ICsgICAgICAgICAgICAgICBy
ZXQgPSBzYmlfZGJ0cl91cGRhdGVfdHJpZyhzbW9kZSwgcmVncy0+YTAsICZvdXQtPnZhbHVlKTsK
PiAgICAgICAgICAgICAgICAgYnJlYWs7Cj4gICAgICAgICBjYXNlIFNCSV9FWFRfREJUUl9UUklH
R0VSX0RJU0FCTEU6Cj4gICAgICAgICAgICAgICAgIHJldCA9IHNiaV9kYnRyX2Rpc2FibGVfdHJp
ZyhyZWdzLT5hMCwgcmVncy0+YTEpOwo+IC0tCj4gMi41My4wCj4KCi0tIApvcGVuc2JpIG1haWxp
bmcgbGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVh
ZC5vcmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
