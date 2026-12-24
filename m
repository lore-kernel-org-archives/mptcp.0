Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111486;
	b=youjUtSxPHm7C9PQk4zBRNM+x292lpAl2Lex92dd4b62OHD3nNp4gTtjB64Y+wwHJDDD
	 mRaDv38olZyWj4xmtYZmWDjMOlZs8jxy1SHp8FpQMkej9UsTVyF2akC1JZZ1hMIKEZ3oY
	 nK16OfiWp2n46++EyFBp9gbPvBpjN9ph1knSsPgiToeUgriZ8l3LxK5FSgLJnyz3zaZmZ
	 IDgUDBuISbkAdtjiwLq7ZBsOaBOF+GTZQ9rCCasVtnIi6qAF821KtCxh4/PQIZ7+GYdVX
	 7msCxFi6DW9/zBwyXH1j06Se51jKfzd3kq+HxLETxe1aohFYUOVEqi8MEDChzvvWe7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111486;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=YTWW8MFhfC+TyFHncYHpWpBd/1qAhfTVV1dROyKgRN4=;
	b=VqGGjEtWMc+ZA5cfzxF7JPfQzg6m+JLDxMRjoOpQsBj959qMmoP1wAO7e7P8DI3gvJQ6
	 Ym6o7JjrG8HhSmKR24kO/W321Wa0XY/5WKnBgjI5jgBEjxrSaLUwPlMn5UwmPaTsl1tSB
	 bQt6H70xMW6kv82ORUqeWFbYOWODE41KcN9ND9pqHB5WC/vOoP/3PN7nhPptUJYuQRWSb
	 3J7fJwOJ9Brn/15vb91MJ/w5RNgsGp2I3GhK3mGqC45Soq2nu34U+PVLKOUTLVc/jwxKu
	 uU/OcEM+gntxj39GpTodFPJ3jr9v2CKShuhRdRSS0zDdA+Z7fJbm0CbGBRZEEGDh1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzjEoUpM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FB2606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:24:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzjEoUpM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674551F000D9;
	Thu, 24 Dec 2026 11:24:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111485;
	bh=YTWW8MFhfC+TyFHncYHpWpBd/1qAhfTVV1dROyKgRN4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NzjEoUpMt2TzrGDckFpvwTuG5EzgZq5IGWUxSxFPkRd8F2Fe3i+kEFRc6J+jw9OTb
	 x5RkNpEbz05NW8WEfeXCfl1XE0GLCTTZJpytWGIIpPjl+Q1O+jr2jvNbIb+2gRaBjd
	 uZGOz0ODFpDAm5Rr+Zgojbxgq4CiXOQCXCMTHBK/R9Kb+/akR0Bbf7TGkqPRYxwV7U
	 5Qsp4esMNluJR84dPnr4ZpxtUe5+vqfGHmdhtiBF+osJyZ6EVfazKJI6HZBV8sKp5I
	 jOPEuMaRDzw3gtOZonLtgiDcQ0YM3kJ2J/JxM6H7hh0BUVuSXSNEs/szMt2iPCbIiD
	 7KtwEMBekzKZQ==
Message-ID: <sashiko-outbox-287237@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v9 01/19] mptcp: pm: userspace: lookup: match
 port in priority
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-1-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-1-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:24:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: TOCTOU race across pm.lock gap in
  mptcp_pm_userspace_get_local_id()
--

commit 414362acde484a3563a16c00361d7b73ce54a311
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: userspace: lookup: match port in priority

This commit updates mptcp_userspace_pm_lookup_addr() to prefer exact port
matches over port-0 wildcard entries, and clears skc->addr.port in
mptcp_pm_userspace_get_local_id() before appending a new kernel-added entry.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index f723a134356f3..bd19e3d641579 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c

[ ... ]

> @@ -156,8 +160,8 @@ static int mptcp_pm_userspace_get_local_id(struct mpt=
cp_sock *msk,
>  	if (id !=3D -1)
>  		return id;
> =20
> -	if (skc->addr.port =3D=3D msk_sport)
> -		skc->addr.port =3D 0;
> +	/* Same ID for all the subflows using this address */
> +	skc->addr.port =3D 0;
> =20
>  	return mptcp_userspace_pm_append_new_local_addr(msk, skc, true);
>  }

[Severity: Medium]
Can clearing skc->addr.port outside msk->pm.lock race with a concurrent
userspace PM netlink command and insert a duplicate wildcard entry?

subflow_token_join_request() calls mptcp_pm_get_local_id() in softirq
without holding lock_sock(msk).  mptcp_pm_userspace_get_local_id() drops
msk->pm.lock after the lookup and reacquires it inside
mptcp_userspace_pm_append_new_local_addr():

CPU0 (softirq)                    CPU1 (netlink)
subflow_token_join_request()
  mptcp_pm_userspace_get_local_id()
    spin_lock_bh(&msk->pm.lock)
    lookup(A, port=3DP) -> NULL
    spin_unlock_bh(&msk->pm.lock)
                                  mptcp_pm_nl_announce_doit()
                                    append(A, port=3DP, id=3D5)
    skc->addr.port =3D 0
    append(A, port=3D0)             <-- misses (A, port=3DP), adds (A, port=
=3D0)

Because mptcp_userspace_pm_append_new_local_addr() compares addresses with
use_port set to true, the zeroed port does not match the concurrently added
(A, port=3DP) entry.  Previously this only affected skc->addr.port =3D=3D m=
sk_sport,
but clearing skc->addr.port unconditionally exposes all specific-port entri=
es.

As a result, subflow_token_join_request() assigns the newly allocated wildc=
ard
ID to subflow_req->local_id while mptcp_pm_is_backup() right after it match=
es
the exact-port entry and reads its backup flag.  The extra (A, port=3D0) en=
try
also stays in userspace_pm_local_addr_list and increments local_addr_used.

Holding msk->pm.lock continuously across the lookup and append avoids this
window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D1
