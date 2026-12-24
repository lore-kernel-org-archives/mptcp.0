Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131076;
	b=iBRzJBgpFRiqgEZ5k2QB5qKMg/88/qeAkAzZOmHbeJ5eeoo6Y/OgtiSRKCWrRVi7Chcg
	 6vs+YFQ6JR7UlhiSXF9B4RTAYabbKUz1fY/AxFevhhVJ11/67Oq9aTaHrGzgfboeMU152
	 DiQedYzxFksfBUBrF8yZUX/BCOQdBNW8aenqdLDwNBHBXDz6vGoaeRZNVnD2iwf2kSP+Y
	 IqP4yoTKURszGcN87LgtmqfWiYMpKEELBQNmHTEd3UkVcD14kkwlhMcSXoFxK0HTeBMCT
	 FsHLgJmcLgatu2IHcj3aCr5uGE/Z+8//mmu3JvqLr6m9T1AKP7z+SEsYQxYxHNwWQZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:References:In-Reply-To:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Mailer:Thread-Index:
	 Content-Language;
	bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
	b=xe8wYeLdNIhLACqBY/FJIqv7o5EiNzjm6Af7Uq3CkL6Fxt2f7eJwP73pEdeCyOEjWLi6
	 58UJ96sLRj/3jQWNfaROXpTcm7phDK4qqfTerG6Xgk9y8OdYUVXEL6Waz/7fZFWjNck0m
	 8i2A1+nL7vwKNvS5tNCglLHdZC+eAwCe+Wb3fAvFMM2FlLSOaWryzer+mQOL2m2PjnTi8
	 f8hZDklDJcaPq/c3YcYiQPaW4/IZJ8PITQhSKZ49kdCho8jt6/TiYJmRB801uTSa+viJ0
	 BXFOLOTaNPwcHaKCG1GrlbIxLBPgEC3IALs6sUwT27fHILfTYrhoy6MZFpL9biX2Srg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftJ2szoy;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFF7606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 16:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFF7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ftJ2szoy
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-954564905e3so339608685a.3
        for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 08:51:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798131075; x=1798735875; darn=lists.linux.dev;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
        b=ftJ2szoyI7fDWMIoR0hkScNyZufmHy2r5VguG1HxP3aUbLA9Ar9wGdB6fDdywT8h4k
         JlSYACNRBNWbyVOw1mRa6eDBdR+dNRZdn0CuGepOUG1W8pfROiXZOy+NwC+VpYpcKUyz
         zxe0DxABRQzVgVco5ZD/r0W0thvzZJgUaUqt6FDdF4/aggXV67+gdLM6+KwhPaEEgTEt
         xoTeEGjL5LqSVRH+07jlzUCOXd/5xLajc07tqNofJWnmZfkKysu8kBV5SVgDQE/LMl4v
         AWgRFeibkGGbEs/zlDWS1dKjs0rGT0g9IpAer+Atg9Eed67zh+RfwXv5wp1e8yLPE1cK
         EF1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798131075; x=1798735875;
        h=content-language:thread-index:content-transfer-encoding
         :content-type:mime-version:message-id:date:subject:in-reply-to
         :references:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KjSvOuK4WBCbRlpxbqBxmpBfsenqVfVdHjmAr77dGMk=;
        b=nay7ZshsHS37T3Maa3P0cPQmb21ZCNYdaoffpiz4KEaeYmQiGZoltzNfJu1WEMBKVX
         AkfWQ/pyheHQRvBS7DhP4FiUVEfOvTPQkZD7tGoRIUTjLuyyN+YilVu3IS4n492qx8LV
         xnKa2vQO57rCRgPzIldZupLmn9aOaSG3FVozOC974Z1ukH9Tuak0Vviy4rSLkOzQZbcV
         65o8XhgWTcNjFiM6XWlOpyx4Srdyy+LvimRHPs++CHQVPdjXi1KYQW0HjC3PJVW/fwMm
         TESQqZNg9S2t5X9g9lsG86aovj0S9jB4L2EoXXEIWGnM1u77mwrqiFbh3PB1s6zWZY8V
         oyvw==
X-Forwarded-Encrypted: i=1; AL+hErE8oq2faq9CrX0PqfZF5/rVlB4PkKBklD2OkOigqTJHgs9AC9q+nQqpY5OIDfT8lF6LaqoSnA==@lists.linux.dev
X-Gm-Message-State: AB4q+uHqLh2KR8VlHmC1el7DZATS4UAdY9CJSACm+CeQ+NPYLKcfZlY/
	nNn0ZKgEATAyy463MoMDNaVBIm4mOC12aiXHtrkxiTnM1whhS7GbBMY/
X-Gm-Gg: AZFdTZcpM60Nt3BRF/qCYAR+9VHV8EWGGn6ghVosSx0W/YDbwhj8ROyZ5+mJJHzBeJR
	8MTw/FF0rPdLVzqsFPkkEXXRK0w7O2eLuD7hk5TpGKX90y+iuCTDp+3HMo7bjV6U/bDsCzqKszE
	jXSzJyF+4kbp+/gpA1yS+T1h5l4SUg93y/uToT9801Ub8cdXXiSbaJB+UcJUm8HXPOt5BlVjJa4
	EeMfCt2m97jHOXxNfKI0fqAsWU+4DWCHBHqH6rbGq9SneOiQBjVX34WDCuD5YBetwBYj4nCUYrK
	C4qyVrmp430WqYbXwfATQKTwwN5Y8+MsxCQ3wmngiFzpXDkL33ysfDwTZ37vowzDI433cNhyHcN
	wy4EjuUtn22YSmgYou/5PotiUg/2tO/sdQDzHxhCO13lojpRqSMv3ch2yBAPCLycOjilL+93Ymt
	gNHYx/4wfAVAOL7P/Z8G82Oas2lQz3nFnC4WxxTai6GktYfFBtELB0BXX7v+SCx8riyVdpV92T0
	IpL4EeLT6Vn9Y+qFZzm13cDKX0l3C5tgYRo9n8AgUoPQTVHvI8IrxxAk/y6fb/318XjWzeTsQd2
	6+7IjcUsboGmWnEqwh7WDKdSCpu7uqZmS9WYZ9J37w0cQp8=
X-Received: by 2002:a05:620a:31a2:b0:949:68b6:db42 with SMTP id af79cd13be357-9562b3666d1mr1809149385a.23.1798131075114;
        Thu, 24 Dec 2026 08:51:15 -0800 (PST)
Received: from RicsPC ([155.117.189.95])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f6b37sm1327652185a.25.2026.12.24.08.51.14
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Thu, 24 Dec 2026 08:51:14 -0800 (PST)
From: <ericdelang@gmail.com>
To: <sashiko-reviews@lists.linux.dev>,
	"'Hang Nan'" <2122295973@qq.com>,
	<mptcp@lists.linux.dev>
References: <20261223164811.81548-1-2122295973@qq.com> <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com> <sashiko-outbox-287529@kernel.org>
In-Reply-To: <sashiko-outbox-287529@kernel.org>
Subject: RE: [PATCH net v6 4/4] mptcp: reject token 0 in mptcp_token_get_sock()
Date: Thu, 24 Dec 2026 10:51:10 -0600
Message-ID: <109301dd93c6$fafc9d90$f0f5d8b0$@gmail.com>
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
	charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailer: Microsoft Outlook 16.0
Thread-Index: AQHdkv1xHe56PETSxECOwPywr9ibUrdsZzSAgAAAaJA=
Content-Language: en-us

Do you know of any MPTCP monitoring apps that can estimate the actual =
usage of MPTCP across the Internet?

Rick Lang

-----Original Message-----
From: sashiko-bot@kernel.org <sashiko-bot@kernel.org>=20
Sent: Thursday, December 24, 2026 10:48 AM
To: Hang Nan <2122295973@qq.com>; mptcp@lists.linux.dev
Subject: Re: [PATCH net v6 4/4] mptcp: reject token 0 in =
mptcp_token_get_sock()

Thank you for your contribution! Sashiko AI review found 2 potential =
issues to consider:
- [High] mptcp: token 0 guard misapplied to mptcp_token_exists()
- [Medium] mptcp: mptcp_token_exists() returns NULL and inverts token 0
  check
--

commit cf55d34ee92786de63dfb909ba310fb8f9f440c1
Author: Hang Nan <2122295973@qq.com>

mptcp: reject token 0 in mptcp_token_get_sock()

This commit adds an early check to reject token 0 before walking the =
token hash bucket chain.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c index=20
> 0c19a93015059..9c81a50a9d617 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -263,6 +263,10 @@ bool mptcp_token_exists(u32 token)
>  	struct mptcp_sock *msk;
>  	struct sock *sk;
> =20
> +	/* Token 0 is never assigned, but is what a torn down socket holds. =
*/
> +	if (!token)
> +		return NULL;

[Severity: High]
Was this guard placed in mptcp_token_exists() instead of =
mptcp_token_get_sock()?

Because both functions share the same prologue, this hunk leaves
mptcp_token_get_sock() unchanged.  An incoming MP_JOIN SYN with token 0 =
via subflow_token_join_request() still walks bucket 0 and can race with
mptcp_token_destroy() to return a torn-down or half-initialized msk.

Moving the check to the start of mptcp_token_get_sock() fixes the =
intended lookup path and matches the commit message and Fixes tag.

[Severity: Medium]
Should mptcp_token_exists() return a bool rather than NULL, and is false =
the wrong polarity for token 0?

Returning NULL from a bool function is a pointer-to-bool mismatch that =
evaluates to false.  Its sole caller, subflow_check_req() on the =
syncookie MP_CAPABLE path, treats false as an available token and skips =
retrying key generation.

If a random local_key hashes to token 0, the server sends a SYN-ACK for =
it, and mptcp_subflow_init_cookie_req() fails with -EBUSY in
__token_bucket_busy() on the third ACK, dropping the handshake.

If mptcp_token_exists() is also meant to reject token 0, it should =
return true.

--
Sashiko AI review =C2=B7 =
https://sashiko.dev/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F=
07@qq.com?part=3D4


