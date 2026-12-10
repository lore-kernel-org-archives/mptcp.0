Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886187;
	b=BepsgqDD2B0U5PiaqCtGLbQl8wOoIA6EcwqSZWPMg5a12a8l5X0IBQpMtzYODCwkULde
	 zypP9nX7eYOa9TilesgTxVKVrymjufOGKj+qapkWmYqPxh2ieWPgAULvG6KHShIOLcT5u
	 sV8s1taJoSsbV4KfWFrkHaT1Q0WltoARnUex8vbxEEvxhaaNT5cB84VGxVCTdhvnakCN2
	 h6qvYu6+/1Zv+EQs8LDcoiY5/tSV7Uij0HRZ0dlHfKDkrOvXcx77V0NuZ+tQ19UiTtjJA
	 S0sDUgg4+95reeerU9CT33IlQ97M4AivHXDw7e3mmvRGJ66v8CHe/gMZ8x82MGlKlhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886187;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KWWTRp4BL3BeMM80LRk0ZjX3oSebIxXO5R7H7CD2S18=;
	b=mfHbhVBk1lFNZsy45Hc1u6px/QPZbFYlnntG1Wm+wH2lDXUkkIq1vpqdOFvv+iZXX1er
	 j/EMSxBKJsde9Ej/tsyDmF0BMSMWOUEht0DrQ2+L6fr4pz13O7bFSlYGAKyN0uUiIDDQy
	 6caR6ee/WPKGcq+tSAZtIfevfx92Mjd2O56/kGyMb1tdnaB4a0nrsbCtPrdEcK6GdDVC9
	 S8424Xvc9n234N+cmkh8Cy/9lOOUEwVwAjv6Y6Ng9NDw7Kj8/mMcisFY2CmUfmEIB2YLM
	 OoYFvUzNCfqwL01PNxYZycl97/qSTKIpuoMZh/af6FgfNnmcX1Ddin4atSbs+vKs2Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeyLHav2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93200606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 07:03:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeyLHav2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11F0B1F0092B;
	Thu, 10 Dec 2026 07:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796886187;
	bh=KWWTRp4BL3BeMM80LRk0ZjX3oSebIxXO5R7H7CD2S18=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OeyLHav2k0dcALRo/Mq+Si4QJ7TPCgCmYxC16ebCRfXN0Dar0YEgG5KGLziwRmtCV
	 cG0hBcD4zkUqvXr8a4bFtWYRHyJnA0GFTHF0pU9QgXZmpfehLPMY74sBlVbBdbiQI0
	 TbnsaLnjiDyYsSwITZ09o/spOXlOWPo7un70q+KQnyS7FfLc7uosijkIFSDLRu/YuN
	 AWhWnMTlJUdb9BeHVdy35RR0HAO0C9IKAfQBGWfEm2svNwDYZlWWughmC+gTrUz4oP
	 62akSzD3/k6ssHThHsmzmxm33ciJB2Yi8/shSXk1dA4ehQTi+VroZCdW1mT+ub7VnN
	 ojDDG5SqH2x/A==
Message-ID: <sashiko-outbox-260370@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v16 09/12] mptcp: handle RECVERR setsockopt
 on the msk during fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <82cf7dec6f63376d5bcd9912485ea25dccc26aa6.1796884991.git.tanggeliang@kylinos.cn>
References: <cover.1796884991.git.tanggeliang@kylinos.cn>
 <82cf7dec6f63376d5bcd9912485ea25dccc26aa6.1796884991.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 07:03:06 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: wrong errno for SOL_IPV6 RECVERR on AF_INET fallback when
  IPV6=3Dn
--

commit 431798e6042425abb8b188f2678a2f512559fca9
Author: Geliang Tang <geliang@kernel.org>

mptcp: handle RECVERR setsockopt on the msk during fallback

This commit routes IP_RECVERR/IPV6_RECVERR and their RFC4884 variants
through the MPTCP setsockopt path even after early TCP fallback, so both
the msk and the subflow update their flags and purge their error queues.

> diff --git a/net/mptcp/sockopt.c b/net/mptcp/sockopt.c
> index 22a00eb003afd..f3fb525158d9a 100644
> --- a/net/mptcp/sockopt.c
> +++ b/net/mptcp/sockopt.c
> @@ -1009,6 +1009,16 @@ static int mptcp_setsockopt_sol_tcp(struct mptcp_s=
ock *msk, int optname,
>  	return ret;
>  }
> =20
> +static bool mptcp_opt_is_recverr(int level, int optname)
> +{
> +	if (level =3D=3D SOL_IP)
> +		return optname =3D=3D IP_RECVERR || optname =3D=3D IP_RECVERR_RFC4884;
> +	if (level =3D=3D SOL_IPV6)
> +		return optname =3D=3D IPV6_RECVERR ||
> +		       optname =3D=3D IPV6_RECVERR_RFC4884;
> +	return false;
> +}
> +
>  int mptcp_setsockopt(struct sock *sk, int level, int optname,
>  		     sockptr_t optval, unsigned int optlen)
>  {
> @@ -1032,7 +1042,7 @@ int mptcp_setsockopt(struct sock *sk, int level, in=
t optname,
>  	lock_sock(sk);
>  	ssk =3D __mptcp_tcp_fallback(msk);
>  	release_sock(sk);
> -	if (ssk)
> +	if (ssk && !mptcp_opt_is_recverr(level, optname))
>  		return tcp_setsockopt(ssk, level, optname, optval, optlen);

[Severity: Low]
When CONFIG_IPV6 is disabled, does this change the error returned for
SOL_IPV6 RECVERR options on a fallen-back AF_INET socket from -ENOPROTOOPT
to -EOPNOTSUPP?

Previously, mptcp_setsockopt() delegated to tcp_setsockopt(ssk, ...),
where ip_setsockopt() returned -ENOPROTOOPT for non-SOL_IP levels.  Now
mptcp_opt_is_recverr() matches SOL_IPV6 unconditionally and routes into
mptcp_setsockopt_v6() -> mptcp_setsockopt_recverr():

net/mptcp/sockopt.c:mptcp_setsockopt_recverr() {
    ...
#if IS_ENABLED(CONFIG_IPV6)
	else if (level =3D=3D SOL_IPV6) {
		if (sk->sk_family !=3D AF_INET6)
			return -ENOPROTOOPT;
		ret =3D ipv6_setsockopt(sk, level, optname, optval, optlen);
	}
#endif
	else
		return -EOPNOTSUPP;
    ...
}

With CONFIG_IPV6=3Dn, the SOL_IPV6 branch is compiled out and execution
falls through to -EOPNOTSUPP, diverging from plain IPv4 TCP and
CONFIG_IPV6=3Dy MPTCP.  Returning -ENOPROTOOPT for SOL_IPV6 when CONFIG_IPV6
is disabled would preserve consistent error handling.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796884991.gi=
t.tanggeliang@kylinos.cn?part=3D9
