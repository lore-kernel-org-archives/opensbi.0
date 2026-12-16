Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D93606A31D
	for <opensbi@archiver.kernel.org>; Wed, 16 Dec 2026 15:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jULp0xbC;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=gLw67CoG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EqYbMoCt1c51MYOlcrJp2SzEH2uSSUQ7Nnj1ZkLHJxg=; b=jULp0xbCVzIeFPVQJCf8/+nIvJ
	LaxR1fQLMVXiHqLh+Sq7x7rQbepFz6gTPFfuLnHucrVP+bfzek8CoEuhnVFYAmv7h24Iwdef34GBS
	aP5N/SSNG8cY5pG0hD36xuL3JpVod3+0UZ8hz4fEUPamGC2U5vR+xsj05iQeELs08rAXL+isIbwfp
	WDKWwXEpi3jknymMXAGkN30vmwLWtmLqzdVO+j6f/FqzRHxk9VR3NZnmayyBJYtIgV8Pj/NhZIOjx
	cCRv1kPqAYWdV5V5ODKu1Mtm9mHC29JBh+Cfgp/cHQBQowmdVZZRFypj1NVWuR3t0b2JTskk4N+bM
	ubnCxzcw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqvz-0000000EBIl-3YQ1;
	Wed, 16 Dec 2026 15:28:51 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdqvx-0000000EBIO-2Pje
	for opensbi@lists.infradead.org;
	Wed, 16 Dec 2026 15:28:51 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4eb245bde3dso338511f8f.0
        for <opensbi@lists.infradead.org>; Wed, 16 Dec 2026 07:28:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797434927; cv=none;
        d=google.com; s=arc-20260327;
        b=UDC9oLlNZ9oO+ue/AxR06+399i8HikWP+4b3tNNGhinWl/9EtXaOcxTxv/u7DT8N/z
         SPHLLNi3Nt+25oV4V5/rCgumiOBIT/yZm7dDUrHx6HKHKA+BiVG/Luq527uSrpsSOJhh
         vt7wGRY4YEw1jm5FW24vMP/nJ4dLfSi7MPrykJ4fKZkItoQ+H5/Uv2LtcCoGgGOTsK2T
         7+sqQnjgp/GeCWmPa8oWZLNoG3/vKUI5yqS/DtxF6EjV5EkKFQQ8voFpNbJupeNeuuDS
         TnfT9xTj98e2NzSVVsHQ1PNvqPO8IdO/UNy4zXa7FDo54Jc86SFE9AQuHPXz6DagawRT
         amzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rOZpqjzelXlJyA0+Rw0VUtUwfNPfw6G1Pb199ZXxJzM=;
        fh=fXqfrzO1VEhQnSLDdiMRVeLihxZhIYoGb6g7RGEChBM=;
        b=V2ybs99RzSktmhwvJcP129I07QmOv54CdJNThKgmromEjZ5aIW71kerpXLdCWnvnyB
         waFZfD8NxSBnhB3z11x8tlkoBpr7U2WoLYzHp8xSHh/yO7D1wYGqTj0gDiy5mtTVE1kR
         NS0bZM0YSvI+jsVfocQtqN7CTExNsZJ8ZXU32VkBQQc0hzpha0vkiqEwIFimWQ/1br3L
         X0ThHrpfGRl5Ccg/pk2GF2IBa7Qku65/cOW6O8dKwH/Uht2PeV2e3++otwUFW5q2GQCP
         qWsxx+xslYu/pHGzCk7XEjW+vByx1GZ5sGIPmS8nC8JhFGJfS4ikFRF3GZY5VT20uiBs
         nu0Q==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1797434927; x=1798039727; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rOZpqjzelXlJyA0+Rw0VUtUwfNPfw6G1Pb199ZXxJzM=;
        b=gLw67CoGln/nMu3FSFGEZ2N5X4mQwg5B5aIMyWR8Lmim/nMUA8keO1jXZXJtMoQ4Yf
         LYLR01CijALg5WyOIVLjV7ihetS8nNbexpxTHtjUsyyv20BY6hAi4s7scQ0wYhE5KXiK
         WP7moAf/GXvRJYvHeWO7Qt5Zz7h1Epuvyi7aQ3dJjYE7DxEo5LSwRgv5giYJHinuAye8
         nXCZ/OdCVXzWfl5gyxycis41JuVdLP/JdY4XOA+LxBadtgW9KcFyBe4d5pTAeGXCIUUf
         RcRqDiYrozm2N3qaI761ZQsmc0hkowbRx9Hb8lck1cbS8hOyOj4v/bMbh16t377ef1D8
         SU9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797434927; x=1798039727;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rOZpqjzelXlJyA0+Rw0VUtUwfNPfw6G1Pb199ZXxJzM=;
        b=nQSv7TByAYehQZDQOvA3osuLw3OfJ+tcDlHyLAmVAVG9QEa2BsKzERUVgnp3F3gg08
         rkstTZWIR3CTYgyR+7Wqo37UJReblZe1Jxus/d23iUhG6Jhi3J8bJG6BFqle8N7dVnpZ
         lnbUqQ+AwtrHSSLcnCxEUEfKKUbja6RhHsdPUiF/AD8En3m85jKrYWcTVfXzpGXcO4GB
         JzxKi4DrH7oEprQgeYN5yjtnRmcvO5HRoAtn4/I3QU8XeQVS3JkUi42z09jOIOBEo8j/
         ToRhm8dJiWg5dM8KMLbyboNTLbHA0rss3oLZRbrh/6uhStMhAheeXqrQR7gV0izpVfmW
         vO7A==
X-Forwarded-Encrypted: i=1; AL+hErG7SbWKznq9bUhtdT9iJTxmnDHsflV3wZDb4cA4OoQg8/rzMZTtIdPoPAhQcT7a5V4zG+D0GRdM@lists.infradead.org
X-Gm-Message-State: AB4q+uHwCWXxIzVZeCQzTJWLbHS5CFYWo304+hF98F/A/p8Ug5ujvUF8
	t8gjMfpf5+7E+uJjxMXUFDqzHtxW9N2bw1q2OyADRY7leY+x3JHcGC3BHUIrYvvg7VnnxcX62Rn
	2bA8v+ks79knIUShXHo7RCXajDbloQthTVjoJK0hjgA==
X-Gm-Gg: AZFdTZdKp5AMrd844Y93paoQlC7NoXLNXQRaG1GWxDbEXuYDErTBT+m85gveNMljhod
	2hqcpfb6i/+4bkru7jX2aATrY01MX/pWKHwEKFTZpEeXEur0mPHUZ5TFmoudlNugmDQY/5gfOEj
	tI6k7tXxGQVCP1AIh7NyIuRxfzDTh9aNT/2cRKGok5JOe6SyJCoELMKnH8sMZkJQI2ZMZPo1Utj
	TVKyNhXNoDKifueQh8XOFWOlNE4UR/aGfWD3ryijc/KIoUAjfuJCI9z3aDMAegPc8ejNCIWFmHF
	bkq09DxaWz92Nensw8Z5ehQ3o5tJXBf1Su8ozIAhlqe5hasiuEldt2kPG7ck0VZ4S9Oc2AOYBEY
	6ccCa1b+h0Yz7gOp/ja+nYaRQeDeLDUFFnTYJE8IvScG9EJU0N9G847+kQ+euVIBWFWxEgU3NzM
	UesFA8Ct8z7F7p3NXsB3GQ/VT8bOYhuvj05mLKa3Md+MFnTLUebxEBXYxx7hkeakHaEgipR+gE4
	9vZ
X-Received: by 2002:a05:6000:29c3:b0:493:8c32:94 with SMTP id
 ffacd0b85a97d-4ea5c41decdmr4381737f8f.38.1797434926702; Wed, 16 Dec 2026
 07:28:46 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261120231119.90214-1-heinrich.schuchardt@canonical.com> <20261120231119.90214-5-heinrich.schuchardt@canonical.com>
In-Reply-To: <20261120231119.90214-5-heinrich.schuchardt@canonical.com>
From: Anup Patel <anup@brainfault.org>
Date: Wed, 16 Dec 2026 20:58:35 +0530
X-Gm-Features: Aa3M54qBgbsIKmk9tK1rlOtwXN5JHycyAq1XJh8iQZ8h6eOR17GtBMFPimCH9_c
Message-ID: <CAAhSdy2xHpV_zPYG=1R4wKr2GQ5-tBSGKJPSMeiHbgSmMYr3Gw@mail.gmail.com>
Subject: Re: [PATCH 4/7] lib: sbi: dbtr: validate the trigger set of
 uninstall, enable, disable
To: Heinrich Schuchardt <heinrich.schuchardt@canonical.com>
Cc: Atish Patra <atishp@atishpatra.org>, opensbi@lists.infradead.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_072849_661618_AB0F3B95 
X-CRM114-Status: GOOD (  25.83  )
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
dGlvbiByZXF1aXJlcyBTQklfRVJSX0lOVkFMSURfUEFSQU0gZm9yIHRoZXNlIGNhbGxzIGlmIGEK
PiB0cmlnZ2VyIG9mIHRoZSBzZXQgaXMgbm90IG1hcHBlZCB0byBhIGhhcmR3YXJlIHRyaWdnZXIg
b3IgaGFzIGFuIGluZGV4Cj4gb2YgdHJpZ19tYXggb3IgbW9yZS4KPgo+IFRoZSBmdW5jdGlvbnMg
c2hpZnRlZCB0aGUgbWFzayBieSB0aGUgYmFzZSBhbmQgd2Fsa2VkIHRoZSBzZXQgYml0cyBiZWxv
dwo+IHRvdGFsX3RyaWdzLiBCaXRzIHRoYXQgYXJlIG5vdCBiZWxvdyB0b3RhbF90cmlncyB3ZXJl
IG5ldmVyIHZpc2l0ZWQsIGFuZAo+IHRoZSBzaGlmdCBkcm9wcGVkIHRoZSBoaWdoIGJpdHMgb2Yg
dGhlIG1hc2suIEEgYmFzZSBvciBhIG1hc2sgYml0IHRoYXQKPiBpcyBvdXQgb2YgcmFuZ2UgdGhl
cmVmb3JlIGVuZGVkIGluIFNCSV9TVUNDRVNTLiBFbmFibGUgYW5kIGRpc2FibGUKPiBzaWxlbnRs
eSBza2lwcGVkIHRyaWdnZXJzIHRoYXQgd2VyZSBub3QgbWFwcGVkLCBzbyBlbmFibGluZyBhIHRy
aWdnZXIKPiBhZnRlciBpdCB3YXMgdW5pbnN0YWxsZWQgc3VjY2VlZGVkLgo+Cj4gQ2hlY2sgdGhl
IHdob2xlIHNldCBiZWZvcmUgYW55dGhpbmcgaXMgY2hhbmdlZC4gVGhlIGluZGV4IG9mIGEgYml0
IGlzCj4gY29tcGFyZWQgd2l0aG91dCBhZGRpbmcgYmFzZSBhbmQgYml0LCBzbyBpdCBjYW5ub3Qg
b3ZlcmZsb3cuIEFzIGEgc2lkZQo+IGVmZmVjdCBhIGZhaWxlZCBjYWxsIGNoYW5nZXMgbm8gdHJp
Z2dlci4KPgo+IFNpZ25lZC1vZmYtYnk6IEhlaW5yaWNoIFNjaHVjaGFyZHQgPGhlaW5yaWNoLnNj
aHVjaGFyZHRAY2Fub25pY2FsLmNvbT4KCkkgaGF2ZSBhZGRyZXNzZWQgSGltYW5zaHUncyBjb21t
ZW50IGF0IHRoZSB0aW1lIG9mIG1lcmdpbmcuCgpMR1RNLgoKUmV2aWV3ZWQtYnk6IEFudXAgUGF0
ZWwgPGFudXBAYnJhaW5mYXVsdC5vcmc+CgpBcHBsaWVkIHRoaXMgcGF0Y2ggdG8gdGhlIHJpc2N2
L29wZW5zYmkgcmVwby4KClRoYW5rcywKQW51cAoKPiAtLS0KPiAgbGliL3NiaS9zYmlfZGJ0ci5j
IHwgNzMgKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLQo+ICAx
IGZpbGUgY2hhbmdlZCwgNTIgaW5zZXJ0aW9ucygrKSwgMjEgZGVsZXRpb25zKC0pCj4KPiBkaWZm
IC0tZ2l0IGEvbGliL3NiaS9zYmlfZGJ0ci5jIGIvbGliL3NiaS9zYmlfZGJ0ci5jCj4gaW5kZXgg
ZmEwZTU5NjIuLmQ0YmUxYmUzIDEwMDY0NAo+IC0tLSBhL2xpYi9zYmkvc2JpX2RidHIuYwo+ICsr
KyBiL2xpYi9zYmkvc2JpX2RidHIuYwo+IEBAIC04MzksMjIgKzgzOSw1MiBAQCBpbnQgc2JpX2Ri
dHJfaW5zdGFsbF90cmlnKHVuc2lnbmVkIGxvbmcgc21vZGUsCj4gICAgICAgICByZXR1cm4gU0JJ
X1NVQ0NFU1M7Cj4gIH0KPgo+ICsvKgo+ICsgKiBDaGVjayB0aGUgc2V0IG9mIHRyaWdnZXJzIG9m
IHVuaW5zdGFsbCwgZW5hYmxlIGFuZCBkaXNhYmxlOiBiaXQgaSBvZiB0aGUKPiArICogbWFzayBp
cyB0aGUgdHJpZ2dlciB3aXRoIHRoZSBpbmRleCB0cmlnX2lkeF9iYXNlICsgaS4gRWFjaCBvbmUg
aGFzIHRvIGJlCj4gKyAqIGJlbG93IHRyaWdfbWF4IGFuZCBtYXBwZWQgdG8gYSBoYXJkd2FyZSB0
cmlnZ2VyLCBvdGhlcndpc2UgdGhlIHNwZWNpZmljYXRpb24KPiArICogZGVtYW5kcyBTQklfRVJS
X0lOVkFMSURfUEFSQU0uIE5vdGhpbmcgaXMgY2hhbmdlZCB1bmxlc3MgdGhlIHdob2xlIHNldCBp
cwo+ICsgKiB2YWxpZC4gVGhlIGNvbXBhcmlzb24gaXMgZG9uZSB3aXRob3V0IGFkZGluZyBiYXNl
IGFuZCBiaXQsIHRoZXkgY2Fubm90Cj4gKyAqIG92ZXJmbG93Lgo+ICsgKi8KPiArc3RhdGljIGlu
dCBkYnRyX2NoZWNrX3RyaWdfc2V0KHN0cnVjdCBzYmlfZGJ0cl9oYXJ0X3RyaWdnZXJzX3N0YXRl
ICpocywKPiArICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgdW5zaWduZWQgbG9uZyB0cmln
X2lkeF9iYXNlLAo+ICsgICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBsb25n
IHRyaWdfaWR4X21hc2spCj4gK3sKPiArICAgICAgIHN0cnVjdCBzYmlfZGJ0cl90cmlnZ2VyICp0
cmlnOwo+ICsgICAgICAgdW5zaWduZWQgbG9uZyBiaXQ7Cj4gKwo+ICsgICAgICAgZm9yX2VhY2hf
c2V0X2JpdChiaXQsICZ0cmlnX2lkeF9tYXNrLCBCSVRTX1BFUl9MT05HKSB7Cj4gKyAgICAgICAg
ICAgICAgIGlmICh0cmlnX2lkeF9iYXNlID49IGhzLT50b3RhbF90cmlncyB8fAo+ICsgICAgICAg
ICAgICAgICAgICAgYml0ID49IGhzLT50b3RhbF90cmlncyAtIHRyaWdfaWR4X2Jhc2UpCj4gKyAg
ICAgICAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfSU5WQUxJRF9QQVJBTTsKPiArCj4g
KyAgICAgICAgICAgICAgIHRyaWcgPSBJTkRFWF9UT19UUklHR0VSKHRyaWdfaWR4X2Jhc2UgKyBi
aXQpOwo+ICsgICAgICAgICAgICAgICBpZiAoISh0cmlnLT5zdGF0ZSAmIFJWX0RCVFJfQklUX01B
U0soVFMsIE1BUFBFRCkpKQo+ICsgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBTQklfRVJS
X0lOVkFMSURfUEFSQU07Cj4gKyAgICAgICB9Cj4gKwo+ICsgICAgICAgcmV0dXJuIFNCSV9TVUND
RVNTOwo+ICt9Cj4gKwo+ICBpbnQgc2JpX2RidHJfdW5pbnN0YWxsX3RyaWcodW5zaWduZWQgbG9u
ZyB0cmlnX2lkeF9iYXNlLAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICB1bnNpZ25lZCBs
b25nIHRyaWdfaWR4X21hc2spCj4gIHsKPiAtICAgICAgIHVuc2lnbmVkIGxvbmcgdHJpZ19tYXNr
ID0gdHJpZ19pZHhfbWFzayA8PCB0cmlnX2lkeF9iYXNlOwo+IC0gICAgICAgdW5zaWduZWQgbG9u
ZyBpZHggPSB0cmlnX2lkeF9iYXNlOwo+ICAgICAgICAgc3RydWN0IHNiaV9kYnRyX3RyaWdnZXIg
KnRyaWc7Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX2RidHJfaGFydF90cmlnZ2Vyc19zdGF0ZSAqaHM7
Cj4gKyAgICAgICB1bnNpZ25lZCBsb25nIGJpdDsKPiArICAgICAgIGludCByYzsKPgo+ICAgICAg
ICAgaHMgPSBkYnRyX3RoaXNoYXJ0X3N0YXRlX3B0cigpOwo+ICAgICAgICAgaWYgKCFocykKPiAg
ICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfRkFJTEVEOwo+Cj4gLSAgICAgICBmb3JfZWFj
aF9zZXRfYml0X2Zyb20oaWR4LCAmdHJpZ19tYXNrLCBocy0+dG90YWxfdHJpZ3MpIHsKPiAtICAg
ICAgICAgICAgICAgdHJpZyA9IElOREVYX1RPX1RSSUdHRVIoaWR4KTsKPiAtICAgICAgICAgICAg
ICAgaWYgKCEodHJpZy0+c3RhdGUgJiBSVl9EQlRSX0JJVF9NQVNLKFRTLCBNQVBQRUQpKSkKPiAt
ICAgICAgICAgICAgICAgICAgICAgICByZXR1cm4gU0JJX0VSUl9JTlZBTElEX1BBUkFNOwo+ICsg
ICAgICAgcmMgPSBkYnRyX2NoZWNrX3RyaWdfc2V0KGhzLCB0cmlnX2lkeF9iYXNlLCB0cmlnX2lk
eF9tYXNrKTsKPiArICAgICAgIGlmIChyYykKPiArICAgICAgICAgICAgICAgcmV0dXJuIHJjOwo+
ICsKPiArICAgICAgIGZvcl9lYWNoX3NldF9iaXQoYml0LCAmdHJpZ19pZHhfbWFzaywgQklUU19Q
RVJfTE9ORykgewo+ICsgICAgICAgICAgICAgICB0cmlnID0gSU5ERVhfVE9fVFJJR0dFUih0cmln
X2lkeF9iYXNlICsgYml0KTsKPgo+ICAgICAgICAgICAgICAgICBkYnRyX3RyaWdnZXJfY2xlYXIo
dHJpZyk7Cj4KPiBAQCAtODY3LDIwICs4OTcsMjAgQEAgaW50IHNiaV9kYnRyX3VuaW5zdGFsbF90
cmlnKHVuc2lnbmVkIGxvbmcgdHJpZ19pZHhfYmFzZSwKPiAgaW50IHNiaV9kYnRyX2VuYWJsZV90
cmlnKHVuc2lnbmVkIGxvbmcgdHJpZ19pZHhfYmFzZSwKPiAgICAgICAgICAgICAgICAgICAgICAg
ICAgdW5zaWduZWQgbG9uZyB0cmlnX2lkeF9tYXNrKQo+ICB7Cj4gLSAgICAgICB1bnNpZ25lZCBs
b25nIHRyaWdfbWFzayA9IHRyaWdfaWR4X21hc2sgPDwgdHJpZ19pZHhfYmFzZTsKPiAtICAgICAg
IHVuc2lnbmVkIGxvbmcgaWR4ID0gdHJpZ19pZHhfYmFzZTsKPiAtICAgICAgIHN0cnVjdCBzYmlf
ZGJ0cl90cmlnZ2VyICp0cmlnOwo+ICAgICAgICAgc3RydWN0IHNiaV9kYnRyX2hhcnRfdHJpZ2dl
cnNfc3RhdGUgKmhzOwo+ICsgICAgICAgdW5zaWduZWQgbG9uZyBiaXQ7Cj4gKyAgICAgICBpbnQg
cmM7Cj4KPiAgICAgICAgIGhzID0gZGJ0cl90aGlzaGFydF9zdGF0ZV9wdHIoKTsKPiAgICAgICAg
IGlmICghaHMpCj4gICAgICAgICAgICAgICAgIHJldHVybiBTQklfRVJSX0ZBSUxFRDsKPgo+IC0g
ICAgICAgZm9yX2VhY2hfc2V0X2JpdF9mcm9tKGlkeCwgJnRyaWdfbWFzaywgaHMtPnRvdGFsX3Ry
aWdzKSB7Cj4gLSAgICAgICAgICAgICAgIHRyaWcgPSBJTkRFWF9UT19UUklHR0VSKGlkeCk7Cj4g
LSAgICAgICAgICAgICAgIHNiaV9kcHJpbnRmKCIlczogZW5hYmxlIHRyaWdnZXIgJWx1XG4iLCBf
X2Z1bmNfXywgaWR4KTsKPiAtICAgICAgICAgICAgICAgZGJ0cl90cmlnZ2VyX2VuYWJsZSh0cmln
KTsKPiAtICAgICAgIH0KPiArICAgICAgIHJjID0gZGJ0cl9jaGVja190cmlnX3NldChocywgdHJp
Z19pZHhfYmFzZSwgdHJpZ19pZHhfbWFzayk7Cj4gKyAgICAgICBpZiAocmMpCj4gKyAgICAgICAg
ICAgICAgIHJldHVybiByYzsKPiArCj4gKyAgICAgICBmb3JfZWFjaF9zZXRfYml0KGJpdCwgJnRy
aWdfaWR4X21hc2ssIEJJVFNfUEVSX0xPTkcpCj4gKyAgICAgICAgICAgICAgIGRidHJfdHJpZ2dl
cl9lbmFibGUoSU5ERVhfVE9fVFJJR0dFUih0cmlnX2lkeF9iYXNlICsgYml0KSk7Cj4KPiAgICAg
ICAgIHJldHVybiBTQklfU1VDQ0VTUzsKPiAgfQo+IEBAIC05NDUsMTkgKzk3NSwyMCBAQCBpbnQg
c2JpX2RidHJfdXBkYXRlX3RyaWcodW5zaWduZWQgbG9uZyBzbW9kZSwKPiAgaW50IHNiaV9kYnRy
X2Rpc2FibGVfdHJpZyh1bnNpZ25lZCBsb25nIHRyaWdfaWR4X2Jhc2UsCj4gICAgICAgICAgICAg
ICAgICAgICAgICAgICB1bnNpZ25lZCBsb25nIHRyaWdfaWR4X21hc2spCj4gIHsKPiAtICAgICAg
IHVuc2lnbmVkIGxvbmcgdHJpZ19tYXNrID0gdHJpZ19pZHhfbWFzayA8PCB0cmlnX2lkeF9iYXNl
Owo+IC0gICAgICAgdW5zaWduZWQgbG9uZyBpZHggPSB0cmlnX2lkeF9iYXNlOwo+IC0gICAgICAg
c3RydWN0IHNiaV9kYnRyX3RyaWdnZXIgKnRyaWc7Cj4gICAgICAgICBzdHJ1Y3Qgc2JpX2RidHJf
aGFydF90cmlnZ2Vyc19zdGF0ZSAqaHM7Cj4gKyAgICAgICB1bnNpZ25lZCBsb25nIGJpdDsKPiAr
ICAgICAgIGludCByYzsKPgo+ICAgICAgICAgaHMgPSBkYnRyX3RoaXNoYXJ0X3N0YXRlX3B0cigp
Owo+ICAgICAgICAgaWYgKCFocykKPiAgICAgICAgICAgICAgICAgcmV0dXJuIFNCSV9FUlJfRkFJ
TEVEOwo+Cj4gLSAgICAgICBmb3JfZWFjaF9zZXRfYml0X2Zyb20oaWR4LCAmdHJpZ19tYXNrLCBo
cy0+dG90YWxfdHJpZ3MpIHsKPiAtICAgICAgICAgICAgICAgdHJpZyA9IElOREVYX1RPX1RSSUdH
RVIoaWR4KTsKPiAtICAgICAgICAgICAgICAgZGJ0cl90cmlnZ2VyX2Rpc2FibGUodHJpZyk7Cj4g
LSAgICAgICB9Cj4gKyAgICAgICByYyA9IGRidHJfY2hlY2tfdHJpZ19zZXQoaHMsIHRyaWdfaWR4
X2Jhc2UsIHRyaWdfaWR4X21hc2spOwo+ICsgICAgICAgaWYgKHJjKQo+ICsgICAgICAgICAgICAg
ICByZXR1cm4gcmM7Cj4gKwo+ICsgICAgICAgZm9yX2VhY2hfc2V0X2JpdChiaXQsICZ0cmlnX2lk
eF9tYXNrLCBCSVRTX1BFUl9MT05HKQo+ICsgICAgICAgICAgICAgICBkYnRyX3RyaWdnZXJfZGlz
YWJsZShJTkRFWF9UT19UUklHR0VSKHRyaWdfaWR4X2Jhc2UgKyBiaXQpKTsKPgo+ICAgICAgICAg
cmV0dXJuIFNCSV9TVUNDRVNTOwo+ICB9Cj4gLS0KPiAyLjUzLjAKPgoKLS0gCm9wZW5zYmkgbWFp
bGluZyBsaXN0Cm9wZW5zYmlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwOi8vbGlzdHMuaW5mcmFk
ZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL29wZW5zYmkK
