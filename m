Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130906;
	b=1b7xwsVhaEYyj0bwLckbWpPck88XvXpysdIkB4v97kaouVr2ExBvXUKBJZF0bDJSs0D2
	 y4gV+XElby3Z+GS9r7nxa0LXKJjyhqsgOMUHipySFaMPTCimuRaAgWHf7ATB8l6ijwIoa
	 i3FWME00p4MFY8egMFeVlcqs6WZbFV7kS5Hi5sICPWpNovAj+xTKEWz2R5l8ziFwhBfTB
	 5cYP1NI2tWUlkSs30Iel8vvgXkwk/tqaQh8grzIYESr8jA0uHbvFQzGkgJ13sItuqTw89
	 kgZXXc4J2UmuTiHHMVYrjTHpGgnUoWpmmnzai0RJthfOowz5LGM1SqKexN+9/gkpA5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130906;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=m3MSOHQ4UG9NUmMhL3zWMl1cLa6EcV1+nuOGNaUVXP0=;
	b=KdaLNbiYJ0yZ4rl2wOwLOmaBb6IVEPCuXaaumozNno2XY2/aUo9ATb+mN3MrmvVnDS1K
	 2tL6q9qSYGp1tRTvKJKzUFzxw1y4li5SpxxwrfMq2QFbIh8ZOKu172KCY0RSy5cCZEGoB
	 IzxcRrFklcQ4yWNetDQGg5JMafYf0dQHNWB7c43DGf2jvJWRmsKO5BhCxIbEdgqIG24qA
	 RDMTa1TgfejnJDo4AqpQl+EXUIncN1tx7bKqfM4dU0GNOaVClk75agpnrjPh15GWGdj0m
	 flAh+ZV4K0+mMpkUGuF5S5qa7MXkDcVKeThQfMSdMR8dLBaNF7wfH1FGUZOh5uM9qDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGH7KIoO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896DB606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 16:48:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGH7KIoO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2903C1F000D9;
	Thu, 24 Dec 2026 16:48:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130906;
	bh=m3MSOHQ4UG9NUmMhL3zWMl1cLa6EcV1+nuOGNaUVXP0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=FGH7KIoO1an4fib9ebDNPXO6BYH3iU9TLYyLzL343ocScXuWf1SKCk+bsPpuLTaYg
	 8Yq84h3w/4m6H0le9IYKyftTcz4zwdsw7YZTOPcveoQzJzwJSUDO0MLV5wpOQac8Ww
	 3W001dxwudK9gk+Y/gW7d1j9xcGjkKb74BWtGX/+cn4Gnps7axqsECCWao+mfTmR5u
	 pLyDBelmhN0PVbJkRKa7eMn/G4PAx5FFDzMFU2E+umXENQCupT9ZmuMnWU8ybkrtjK
	 d5tIR10G0hlej9cKHosRUPq3LOi/mJx1yacIa7IKzvsORzT6MVKW0to7a6EtgdPThL
	 jTGqbNAhI1Eqg==
Message-ID: <sashiko-outbox-287529@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 4/4] mptcp: reject token 0 in
 mptcp_token_get_sock()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <2122295973@qq.com>, mptcp@lists.linux.dev
In-Reply-To: <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
 <tencent_254CF4A2DBBE8EB8F6490E09FC6B2A5DBA05@qq.com>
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
Date: Thu, 24 Dec 2026 16:48:25 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] mptcp: token 0 guard misapplied to mptcp_token_exists()
- [Medium] mptcp: mptcp_token_exists() returns NULL and inverts token 0
  check
--

commit cf55d34ee92786de63dfb909ba310fb8f9f440c1
Author: Hang Nan <2122295973@qq.com>

mptcp: reject token 0 in mptcp_token_get_sock()

This commit adds an early check to reject token 0 before walking the
token hash bucket chain.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 0c19a93015059..9c81a50a9d617 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -263,6 +263,10 @@ bool mptcp_token_exists(u32 token)
>  	struct mptcp_sock *msk;
>  	struct sock *sk;
> =20
> +	/* Token 0 is never assigned, but is what a torn down socket holds. */
> +	if (!token)
> +		return NULL;

[Severity: High]
Was this guard placed in mptcp_token_exists() instead of
mptcp_token_get_sock()?

Because both functions share the same prologue, this hunk leaves
mptcp_token_get_sock() unchanged.  An incoming MP_JOIN SYN with token 0
via subflow_token_join_request() still walks bucket 0 and can race with
mptcp_token_destroy() to return a torn-down or half-initialized msk.

Moving the check to the start of mptcp_token_get_sock() fixes the
intended lookup path and matches the commit message and Fixes tag.

[Severity: Medium]
Should mptcp_token_exists() return a bool rather than NULL, and is false
the wrong polarity for token 0?

Returning NULL from a bool function is a pointer-to-bool mismatch that
evaluates to false.  Its sole caller, subflow_check_req() on the
syncookie MP_CAPABLE path, treats false as an available token and skips
retrying key generation.

If a random local_key hashes to token 0, the server sends a SYN-ACK for
it, and mptcp_subflow_init_cookie_req() fails with -EBUSY in
__token_bucket_busy() on the third ACK, dropping the handshake.

If mptcp_token_exists() is also meant to reject token 0, it should
return true.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B18CF480B2D=
00B79FB536280A75524DB2F07@qq.com?part=3D4
