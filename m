Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46A66606A320
	for <opensbi@archiver.kernel.org>; Fri, 25 Dec 2026 11:10:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=SbsmkZ6N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=s1i6UDT7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	In-Reply-To:References:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vB9AlcMTUo0JG8Go5m92xGYYx1CT1aiQthYFREL7Ydg=; b=SbsmkZ6Nx88mr0YRBIfxYZgZ/0
	3/E5FfLJPOcoSBr1jGC3ejdvvJ07TQ18D2FImkM61qvsOuBmyNTI0KiKJk50xzh4il+54nncT3OE1
	0qL1gxJ2RdDTUHzHCHUqSDy0YL/ftn1tZ1v6GWN/oZ8+8IuAnUrsLLxcaul2g/t3vSY7xRuBFsE4v
	bk24sENupONE1OOIPB2NJT2VJD5NiJdcd66atx4rcy4rrhcEPvN1GaB6vc9pfUhXKtViDBOGjCcEa
	F17SHfxIAgqTCw4rbiYwXY3WBH4lIhkHMGmoYL5zrukuiPygZgxOcJVmvCdHxqP1CNGzTdwYYXbJT
	E5Net7nw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3Bb-0000000GHHA-14sk;
	Fri, 25 Dec 2026 11:10:11 +0000
Received: from mail-wm1-x330.google.com ([2a00:1450:4864:20::330])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh3BX-0000000GHFE-3Zxx
	for opensbi@lists.infradead.org;
	Fri, 25 Dec 2026 11:10:09 +0000
Received: by mail-wm1-x330.google.com with SMTP id 5b1f17b1804b1-4bd84544573so24337945e9.0
        for <opensbi@lists.infradead.org>; Fri, 25 Dec 2026 03:10:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798197006; cv=none;
        d=google.com; s=arc-20260327;
        b=b1CueXYmjk67Fdi4svj3VCQvChV6+1fUgWE2SFDaxI1iX81Ja4n75T5UD43/CieFTo
         08YCj6W/aYezM3XEaJ1IjSqzeM46mcDXZAVIsbzCe5asb0yL6MvIJb70HkF0WeW7tMZB
         r8th2TbXtdMdw0hD5N/treqYBBHwIADh1t1GbXbCQVJSxq1dyX+Acv8SJ0GfzUk2Xs+z
         2W6Q015qUjVbUY0DyCeVphS9t6FCqeNrKMdCdnVciB7M8AARfPkElM8tfUZfpHWsc9cV
         T7mtWWMow7WByBAxe+qOCUc5HPkhYCc5rOO/AWONnx0Z9AyqcHedMSNXD5Wvai7mvrz8
         VcbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=RY2C+2ifwCY+xlx+RlsUY/KtfWQ1Y7rwDIDbnROlcGA=;
        fh=f3NAOp3yd6JrxF7Kjts7CLxYDNkW2+J8H2tdL7bWwWM=;
        b=b0Sqxk7Ms4nCk1g1xzRUKSD34wN0g0CWKovr/Mv0tNSy2AG1TpO+ELEFwCUqgLuAx2
         juXTVcJ6k5CE/Mx7zM8unstbsIAKBzXSWJb+Ap4wBZBOYTo/tEBP5qVbzLmvHoavdqi0
         cOW1FhUhBsxJ3RABICHb7Lb4tufVPyCpPriT/quDIr1j9oN8UaOCFtcq6F6qxT9Jj11h
         nO2FC3RjL3EnT3Xj50DlOJrTVrF1q9L4vQVnVJivkWkav+kOAxPp2AwNPejOHIFjVRWr
         Un1nxGIWNn1EkLlkB5PDsP+RKdf3CKh0gHe5Tu4afMnXWHm5cWT2LFuNDNzcYqhPi1uv
         pDqQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1798197006; x=1798801806; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RY2C+2ifwCY+xlx+RlsUY/KtfWQ1Y7rwDIDbnROlcGA=;
        b=s1i6UDT7I5MDmnYH0s6HU89y9AK/EedXUFByJFzOjfIsglR7D+he6+Qw61PyNnBIeu
         /QJYhanxz/XL4Gw4eKkNZHn7sT0ZvJATsg5zJyWnHv9ZGDxjtzHDt0/X0lCpCy8VbMdw
         Lc6ym3w358Zl4Uryy6+P2l65BzC7jKGmjUJKczcwFWV+TZp1Wdg8TeoG/NLVFcMDVYzt
         4HWxv3MlMzJTocqyROH1RgoGLmonbQDK8/YaqaaPKBqjIVB9pbU88kXRZX2j3+Rm/I4a
         zaFdRUMRc4DT7AVoZRIf+W3wK4z/ErLZ31cR1HZvhEkvhDUqIFV5kzrIbbFHaaeKJv80
         lF2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197006; x=1798801806;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RY2C+2ifwCY+xlx+RlsUY/KtfWQ1Y7rwDIDbnROlcGA=;
        b=PJWgjrAL46zDLHsD/LO0Gm00PCFG59orecpxyqRwqL8IzI4opoctadAewwtt6p12AZ
         EJm25apyRZCaAmKDUMsMvQFviFavsw/lomza12d5YXMgsw5CIHE+gS9YBk+YbxsDiJLy
         +JNanJneEqnDAkKVOP8+zS2MaJsRe6DV5wsKVPzSdckbeOGuHcfrazuqPTAtOWZYUUFu
         BjtqxLIJivSz1ShlkvjGgNxTHuxOLtEVtBxfbbCsnTXXwCdbkG1R8aCxnFP0rgmVIZB9
         PviCSgP/G/ahm4IIGoyaAIoVg7vGD4wjxLKppg1LpI020DfjtMnowy6ni2pehuqq0cKl
         x9/g==
X-Gm-Message-State: AB4q+uG4tzagSA24DfJpToBe/MhHmQ+NvIGq4fQ028e8Xyy1Nd55+iIz
	NOS0HHI783kjjWLjjnSia9rKvlumlT63ZDMXtY9vTu0PqMGKW8eavqYno3JF6ZO6P264XxU1NYx
	tItju2BVA1CIPYNDiwVOjOGHbx08hcQ0F385ZxEmmjoj7ghyWrzFzrKY=
X-Gm-Gg: AZFdTZcQQ8hqItNDIT4Q/3KJPIL4WD1x7iKH054+wb5uzfhR/YWe3oxHLYn8lLFjhy6
	cekFMuqEeGRArUp9tAbF3SsjtRCb+tmpBefF9QrpmOrqIgzFttNVhc+MVo5LaN4c0Vt5yP474vA
	mXWSZunyuPpIQjyjqC7u6c2lFiEQGF+IUSKi/7u9iWrr/melPD1cpTX+O9jOIqgNu4nVK6gn7k2
	3gGNXtC3TG4goXpmMCWE2aI50uu4aiwKMycZ93u+dxxKPCNaO18VxLMYuI0MlGiLKmLJymJgIoB
	wEnTshc1KPJ9DMN9hUQrhtdlVJ6mGvYQ+zmMcanaQveAWCVbKU9LqE1LIcVCs5inK4NMN3hrRrh
	sD5clQpk7i/ejkh26FzCFxuFH6qgBBqtOcVbJXAdJpWJm8Ge6MoUUfE7L052LeA0nvpdqG/Oasj
	WTbuKmPS15BWvpgTZmQKMn8eG+v8bJWAGRgpD9/m/RO/4ryCfR6Wn+68i3NYJ0szDf85z7buN/Z
	FvN
X-Received: by 2002:a05:600c:8b17:b0:4bd:a1a5:d500 with SMTP id
 5b1f17b1804b1-4bdcf8b02camr196314805e9.21.1798197005954; Fri, 25 Dec 2026
 03:10:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261221-mt2824-reset-v1-1-4b5f202cb412@bootlin.com>
In-Reply-To: <20261221-mt2824-reset-v1-1-4b5f202cb412@bootlin.com>
From: Anup Patel <anup@brainfault.org>
Date: Fri, 25 Dec 2026 16:39:53 +0530
X-Gm-Features: Aa3M54rV4UlDQt-xNEB6ITasFMIOLy_S3BNj-otvFLzysij9n5Bp_3SKssBxnWk
Message-ID: <CAAhSdy1S6X4z2jCLVLjdMMLvBsFh=kw0Cc=TEHDB-j9D8AWM5Q@mail.gmail.com>
Subject: Re: [PATCH] lib: utils: reset: match the metanoia,mt2824-reset node
To: =?UTF-8?Q?Beno=C3=AEt_Monin?= <benoit.monin@bootlin.com>
Cc: opensbi@lists.infradead.org, Jun Chang <jun.chang@metanoia-comm.com>, 
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
	=?UTF-8?B?UmFuZG9scGggU2hlbmctS2FpIExpbijmnpfogZblh7Ep?= <randolph@andestech.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_031007_936510_C3B5F25A 
X-CRM114-Status: GOOD (  31.25  )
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

T24gTW9uLCBEZWMgMjEsIDIwMjYgYXQgODoyMeKAr1BNIEJlbm/DrnQgTW9uaW4gPGJlbm9pdC5t
b25pbkBib290bGluLmNvbT4gd3JvdGU6Cj4KPiBUaGUgZGV2aWNlIHRyZWUgbm93IGhhcyBvbmUg
cmVzZXQtY29udHJvbGxlciBub2RlIGZvciB0aGUgZnVsbAo+IE1UMjgyNCByZXNldCBibG9jayBh
dCAweDEwMDAwMDAwLiBUaGUgbWV0YW5vaWEsbXQyODI0LXJlYm9vdCBub2RlCj4gYW5kIGl0cyBi
aW5kaW5nIGFyZSByZW1vdmVkLgo+Cj4gTWF0Y2ggbWV0YW5vaWEsbXQyODI0LXJlc2V0IGluc3Rl
YWQgb2YgbWV0YW5vaWEsbXQyODI0LXJlYm9vdC4gVXNlCj4gdGhlIG5vZGUgcmVnIGFzIHRoZSBi
bG9jayBiYXNlLiBDaGFuZ2UgdGhlIHJlZ2lzdGVyIG9mZnNldHMgdG8gdGhlCj4gb2Zmc2V0cyBp
biB0aGUgYmxvY2s6IFNXUlNUUkVRX0NUUkwgYXQgMHgwNCBhbmQgU1dSU1RSRVEgYXQgMHgwOC4K
PiBUaGUgcmVzZXQgd3JpdGVzIGdvIHRvIHRoZSBzYW1lIGFkZHJlc3NlcyBhcyBiZWZvcmUuCj4K
PiBBbHNvIHJlbmFtZSB0aGUgc3lzdGVtIHJlc2V0IGRldmljZSB0byBtZXRhbm9pYS1tdDI4MjQt
cmVzZXQuCj4KPiBDby1kZXZlbG9wZWQtYnk6IEp1biBDaGFuZyA8anVuLmNoYW5nQG1ldGFub2lh
LWNvbW0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IEp1biBDaGFuZyA8anVuLmNoYW5nQG1ldGFub2lh
LWNvbW0uY29tPgo+IFNpZ25lZC1vZmYtYnk6IEJlbm/DrnQgTW9uaW4gPGJlbm9pdC5tb25pbkBi
b290bGluLmNvbT4KPiAtLS0KCkFzIHN1Y2gsIEkgZG9uJ3QgaGF2ZSBhbnkgb2JqZWN0aW9uIHdp
dGggdGhlIHBhdGNoIGl0c2VsZiBidXQgSSBzZWUgdGhhdAp0aGUgRFQgYmluZGluZ3MgaXMgc3Rp
bGwgdW5kZXIgcmV2aWV3IHNvIEkgd2lsbCB3YWl0IHNvbWUgbW9yZSB0aW1lLgoKSSBob3BlIHRo
YXRzIG9rYXkgd2l0aCB5b3VyPwoKUmVnYXJkcywKQW51cAoKCj4gRm9sbG93aW5nIHRoZSByZXZp
ZXcgb2YgdGhlIHBhdGNoIHNlcmllcyBpbnRyb2R1Y2luZyBzdXBwb3J0IGZvciB0aGUKPiBNZXRh
bm9pYSBNVDI4MjQgU29DIG9uIHRoZSBrZXJuZWwgbWFpbGluZyBsaXN0IFsxXSwgdGhlIGRlZGlj
YXRlZAo+ICJtZXRhbm9pYSxtdDI4MjQtcmVib290IiBkZXZpY2UgdHJlZSBub2RlIGhhcyBiZWVu
IGRyb3BwZWQuCj4KPiBBIHNlcGFyYXRlIHBhdGNoIHNlcmllcyBjb3ZlcmluZyB0aGUgcmVzZXQg
ZnVuY3Rpb24gaGFzIGJlZW4gcG9zdGVkIFsyXSwKPiBkZXNjcmliaW5nIHRoZSBibG9jayBhcyBh
IHNpbmdsZSByZXNldCBjb250cm9sbGVyIGNvdmVyaW5nIHRoZSB3aG9sZSBSU1QKPiBibG9jayBp
bnN0ZWFkIG9mIHNwbGl0dGluZyBvbmUgaGFyZHdhcmUgYmxvY2sgaW50byBzZXBhcmF0ZSBkZXZp
Y2UgdHJlZQo+IG5vZGVzLiBUaGUgYmluZGluZyB3YXMgYWNrZWQgYnkgQ29ub3IgRG9vbGV5IGFu
ZCB0aGUgZHJpdmVyIHJldmlld2VkIGJ5Cj4gUGhpbGlwcCBaYWJlbC4KPgo+IFRoaXMgT3BlblNC
SSBwYXRjaCBhZGFwdHMgdGhlIHN5c3RlbSByZXNldCBkcml2ZXIgdG8gdGhlIG5ldyBkZXZpY2Ug
dHJlZQo+IGxheW91dCwgbWF0Y2hpbmcgIm1ldGFub2lhLG10MjgyNC1yZXNldCIgYW5kIGFkZHJl
c3NpbmcgdGhlIHN5c3RlbSByZXNldAo+IHJlZ2lzdGVycyBmcm9tIHRoZSBiYXNlIG9mIHRoZSBS
U1QgYmxvY2suIFRoZSB3cml0ZXMgc3RpbGwgdGFyZ2V0IHRoZQo+IHNhbWUgcmVnaXN0ZXJzLCBz
byB0aGUgcmVzZXQgc2VxdWVuY2UgaXMgdW5jaGFuZ2VkLgo+Cj4gWzFdOiBodHRwczovL2xvcmUu
a2VybmVsLm9yZy9hbGwvMjAyNjExMDYtbXQyODI0LXYxLTAtODYwODdlYWY1YWY0QGJvb3RsaW4u
Y29tLwo+IFsyXTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMjA5LW10MjgyNC1y
ZXNldC12MS0wLTdjZjEwMWNlOWUxYkBib290bGluLmNvbS8KPiAtLS0KPiAgbGliL3V0aWxzL3Jl
c2V0L2ZkdF9yZXNldF9tZXRhbm9pYS5jIHwgOCArKysrLS0tLQo+ICAxIGZpbGUgY2hhbmdlZCwg
NCBpbnNlcnRpb25zKCspLCA0IGRlbGV0aW9ucygtKQo+Cj4gZGlmZiAtLWdpdCBhL2xpYi91dGls
cy9yZXNldC9mZHRfcmVzZXRfbWV0YW5vaWEuYyBiL2xpYi91dGlscy9yZXNldC9mZHRfcmVzZXRf
bWV0YW5vaWEuYwo+IGluZGV4IDZmNzVhODkzLi4yNmY0NTUwNiAxMDA2NDQKPiAtLS0gYS9saWIv
dXRpbHMvcmVzZXQvZmR0X3Jlc2V0X21ldGFub2lhLmMKPiArKysgYi9saWIvdXRpbHMvcmVzZXQv
ZmR0X3Jlc2V0X21ldGFub2lhLmMKPiBAQCAtMTEsOCArMTEsOCBAQAo+ICAjaW5jbHVkZSA8c2Jp
X3V0aWxzL2ZkdC9mZHRfaGVscGVyLmg+Cj4gICNpbmNsdWRlIDxzYmlfdXRpbHMvZmR0L2ZkdF9k
cml2ZXIuaD4KPgo+IC0jZGVmaW5lIFNXUlNUUkVRX0NUUkxfUkVHX09GRlNFVCAweDAwCj4gLSNk
ZWZpbmUgU1dSU1RSRVFfUkVHX09GRlNFVCAweDA0Cj4gKyNkZWZpbmUgU1dSU1RSRVFfQ1RSTF9S
RUdfT0ZGU0VUIDB4MDQKPiArI2RlZmluZSBTV1JTVFJFUV9SRUdfT0ZGU0VUIDB4MDgKPgo+ICBz
dHJ1Y3QgcmVzZXRfbWV0YW5vaWFfZGF0YSB7Cj4gICAgICAgICB1OCAqcmVnX2Jhc2U7Cj4gQEAg
LTM5LDcgKzM5LDcgQEAgc3RhdGljIHZvaWQgbWV0YW5vaWFfc3lzdGVtX3Jlc2V0KHUzMiB0eXBl
LCB1MzIgcmVhc29uKQo+ICB9Cj4KPiAgc3RhdGljIHN0cnVjdCBzYmlfc3lzdGVtX3Jlc2V0X2Rl
dmljZSBtZXRhbm9pYV9yZXNldCA9IHsKPiAtICAgICAgIC5uYW1lICAgICAgICAgICAgICAgPSAi
bWV0YW5vaWEtbXQyODI0LXJlYm9vdCIsCj4gKyAgICAgICAubmFtZSAgICAgICAgICAgICAgID0g
Im1ldGFub2lhLW10MjgyNC1yZXNldCIsCj4gICAgICAgICAuc3lzdGVtX3Jlc2V0X2NoZWNrID0g
bWV0YW5vaWFfc3lzdGVtX3Jlc2V0X2NoZWNrLAo+ICAgICAgICAgLnN5c3RlbV9yZXNldCAgICAg
ICA9IG1ldGFub2lhX3N5c3RlbV9yZXNldCwKPiAgfTsKPiBAQCAtNjIsNyArNjIsNyBAQCBzdGF0
aWMgaW50IG1ldGFub2lhX3Jlc2V0X2luaXQoY29uc3Qgdm9pZCAqZmR0LCBpbnQgbm9kZW9mZiwK
PiAgfQo+Cj4gIHN0YXRpYyBjb25zdCBzdHJ1Y3QgZmR0X21hdGNoIG1ldGFub2lhX3Jlc2V0X21h
dGNoW10gPSB7Cj4gLSAgICAgICB7IC5jb21wYXRpYmxlID0gIm1ldGFub2lhLG10MjgyNC1yZWJv
b3QiIH0sCj4gKyAgICAgICB7IC5jb21wYXRpYmxlID0gIm1ldGFub2lhLG10MjgyNC1yZXNldCIg
fSwKPiAgICAgICAgIHsgLyogc2VudGluZWwgKi8gfQo+ICB9Owo+Cj4KPiAtLS0KPiBiYXNlLWNv
bW1pdDogYzFmOTkyZjJjMDg4YjZiYWI5ZDQ5MGEzYjQzNDc1YTliZWUyNDVhOQo+IGNoYW5nZS1p
ZDogMjAyNjExMTYtbXQyODI0LXJlc2V0LWY0Y2MxYzQ0OGIwYwo+Cj4gQmVzdCByZWdhcmRzLAo+
IC0tCj4gQmVub8OudCBNb25pbiwgQm9vdGxpbgo+IEVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwg
ZW5naW5lZXJpbmcKPiBodHRwczovL2Jvb3RsaW4uY29tCj4KCi0tIApvcGVuc2JpIG1haWxpbmcg
bGlzdApvcGVuc2JpQGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cDovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9vcGVuc2JpCg==
