Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799872;
	b=xuHOQd0xfr2Dr51jC+j1GlidrIMGtHkViPZdk/TbP+NNrd98Gdfgiy/Moj6WXLOnINex
	 9DbOewJMX++rkFJi/rjrHftocp/1IZ+mEKWjhX/zsgpZ1sKbnk2QSdHpPCiiU1lEvWK/x
	 vVlATs+WqjiDUTQmKWB8qGbaTO13IfXFelr+PHc8/ifxnxu3wWD9mF/UrL+8IajXPhRIH
	 lQVcMhLGqdHR8TwunRHYnM+usPjAvgyn7F27QF2V3UfKOODDeecV9IvCoLScN+qaP9bgc
	 VuubRasigOLL/8ALuEySCBiGpS3fnYjVcNEGSjlTfF9P1aXZuAF3PoEW0c3k7boUmFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799872;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TJygWPDAbbMpYxgK8Vx/lVKstjzrF8Fve8NhZyPmJKk=;
	b=AWt4mTYh2izpYAOcQ65n6bfZ5go+X7FukaNm2FhHFhu0b/Kt/0JYJZmBu6lZ7IdWIUt/
	 EvMrDcZ3r6Kx7RogTIARaR+cNyGDHgO4gY6+2UyBEs0RxRjQLN+k8H4U+kA1A7pJGNwn1
	 JO7ng73PtbQtY0ekK+eqBKWOc6AkZbxfglgJCt/Rh9olmjFlLgvRSG+baE+IDmZogoy8S
	 m5xIZfeGuIeboAAvUHsmvnNyG/j/ZGOPHbpZsqGQ5wMUdB8sS4rcQpByfeoa4WCVpT0eD
	 l25bFkA6Rrwa1gkfj0eqpkU1wzHMY5FbIiujPPejHjaW1nDl65vvWUDGoBQytpofaVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGBXLMKB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87023606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 07:04:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZGBXLMKB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC2221F0092B;
	Wed,  9 Dec 2026 07:04:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799872;
	bh=TJygWPDAbbMpYxgK8Vx/lVKstjzrF8Fve8NhZyPmJKk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=ZGBXLMKB4BuaVN39b5U86ifVq9X8Qsh2EL1J1yI2Z2oOoAMT6dBtQu+FRH0wOhIfq
	 /yqOOSRcyAqX8YWl154eJh2dIWXl+lEmQR/dCJXH3ShnU32u2vDjGTkYwGdJ5ZUXWr
	 18k/AZG3Rx3smwXTClRwvLw6K5pNgtWn5WZ9F3KXOXR6muqkaqhXN7yGsHhp3x3avK
	 hiQrlwlJpIte22B1kUYDCocBc169CbKr4JIFerC91sTpHZVUhL1r3m5sgmFJ+yoX9Z
	 YexZtg0cSjYJbBNZg/Ff1NMpJwoNB0x6cSuaNUIGHoMQMyjyfcGmEw9iyIgDlSBhht
	 WPMuXecJySw1g==
Message-ID: <sashiko-outbox-258198@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v13 04/10] skbuff: factor out
 __skb_can_coalesce_netmem()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <3c74ea249ee2d8ec34a9c0748f47ff9e2e6b2686.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
 <3c74ea249ee2d8ec34a9c0748f47ff9e2e6b2686.1796798997.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 07:04:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] skbuff: inaccurate rationale and undocumented
  __skb_can_coalesce_netmem()
--

commit f424e71dc5b2f202bbac9214146a54d6b8009de7
Author: Geliang Tang <geliang@kernel.org>

skbuff: factor out __skb_can_coalesce_netmem()

This commit moves the page and offset contiguity check from
skb_can_coalesce_netmem() into a new __skb_can_coalesce_netmem() helper
that omits the skb_zcopy() check.

> skb_can_coalesce_netmem() refuses to coalesce a new fragment into an
> skb that already carries a zerocopy ubuf. This check protects the
> existing callers, e.g. TCP, which charge a full PAGE_SIZE of truesize
> for each zerocopy fragment and never coalesce them.

[ ... ]

> diff --git a/include/linux/skbuff.h b/include/linux/skbuff.h
> index c609cafc7a14e..e1484290548ee 100644
> --- a/include/linux/skbuff.h
> +++ b/include/linux/skbuff.h
> @@ -4011,11 +4011,9 @@ static inline int __must_check skb_put_padto(struc=
t sk_buff *skb, unsigned int l
>  bool csum_and_copy_from_iter_full(void *addr, size_t bytes, __wsum *csum=
, struct iov_iter *i)
>  	__must_check;
> =20
> -static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
> -					   netmem_ref netmem, int off)
> +static inline bool __skb_can_coalesce_netmem(struct sk_buff *skb, int i,
> +					     netmem_ref netmem, int off)
>  {
> -	if (skb_zcopy(skb))
> -		return false;
>  	if (i) {
>  		const skb_frag_t *frag =3D &skb_shinfo(skb)->frags[i - 1];
> =20
> @@ -4025,6 +4023,14 @@ static inline bool skb_can_coalesce_netmem(struct =
sk_buff *skb, int i,
>  	return false;
>  }
> =20
> +static inline bool skb_can_coalesce_netmem(struct sk_buff *skb, int i,
> +					   netmem_ref netmem, int off)
> +{
> +	if (skb_zcopy(skb))
> +		return false;
> +	return __skb_can_coalesce_netmem(skb, i, netmem, off);
> +}
> +
>  static inline bool skb_can_coalesce(struct sk_buff *skb, int i,
>  				    const struct page *page, int off)
>  {

[Severity: Low]
Is the commit message accurate about what the skb_zcopy() check protects
against, and should __skb_can_coalesce_netmem() document the preconditions
callers must uphold?

TCP's MSG_ZEROCOPY path (tcp_sendmsg_locked() -> skb_zerocopy_iter_stream()
-> zerocopy_fill_skb_from_iter()) does not call skb_can_coalesce*().  It
already coalesces contiguous slices of the same page and charges size bytes
rather than PAGE_SIZE when offset_in_page(start) is non-zero.

TCP only calls skb_can_coalesce() on the non-zerocopy (zc =3D=3D 0) path in
tcp_sendmsg_locked().  The skb_zcopy() guard from 1f8b977ab32d ("sock:
enable MSG_ZEROCOPY") protects zerocopy ownership and refcount invariants.

An skb can only hold one ubuf_info (enforced in skb_zerocopy_iter_stream()),
and callers like skb_append_pagefrags() rely on skb_can_coalesce() returning
false so they call skb_zcopy_downgrade_managed() instead of merging
non-zerocopy data into a zerocopy fragment.

Adding a short comment on __skb_can_coalesce_netmem() noting that it skips
skb_zcopy() and requires callers to uphold ubuf_info ownership,
SKBFL_MANAGED_FRAG_REFS/SKBFL_PURE_ZEROCOPY state, and truesize accounting
would help prevent future callers from misusing it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796798997.gi=
t.tanggeliang@kylinos.cn?part=3D4
