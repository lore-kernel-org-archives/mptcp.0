Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130905;
	b=RHtNMEanA4ph8DfLaZ43v3FrEiiGA0tFAuLFVwLsOM4dvNXKV/kjUz04HTjC9bWHDdSu
	 Tf8gz9mp2bWZWutWkThoUYKMDAQua7PWYWldfA0fvc5fou015upjUftS2ArHx/3AKoDsT
	 FSE3OebEqKDip+4y/jx+VZI/LdHeo4l1C8P2DqJX0fbqlgK3hLVsljbSdLE8ih7kjmYbQ
	 aHVMgbECBx2tx1Re/aGnf/QTYyvqNaTV9eyCNK1FvKbjc2Ucz4c2dv22MEZJxud+Kj7h8
	 iZd+ugzewirKtvmbDGlSGclLIXjNLhU6myj9BJ5o/i9cPZowIhSxFaNoqO5GzCMJG8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hT07KpLInYyuUHkW11ai+Iz0My4WcSliVrYcAIbpugw=;
	b=OSocpzydzzSzuvzoDaS04eWr1LghwoVmgqlTQQS79tjf7awwg1pHiOVcyyknywvE+WIH
	 XE/eFjF2BDVUu7luJ4xJZq31npnBAEkb0DNqSuykCVm3cKYQJE1PrqAVgPSatblz8K/8/
	 c+G7uHPX5wpfGhwqxuR7YY2M2cWOMpIBAgSWeq8+2PYtiUPojQGUWuFxkBYExFTh/2cbG
	 KInBXDZMU3fynjoRcy9pPAaf7s8fsfizwQEfJMNub47LMCt1tdod5hEeaG59EZF7r/028
	 vCxAkkFeqamSZQFNWcoO5v0Re99pi1YBpfqekFt9lwzJ2KVbpqcc3S8b9qGfiOGU1rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDm4Vytx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC8C4606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 16:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kDm4Vytx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 998711F000D9;
	Thu, 24 Dec 2026 16:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130905;
	bh=hT07KpLInYyuUHkW11ai+Iz0My4WcSliVrYcAIbpugw=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=kDm4VytxwxAk3fn2oiPzZAdJq0nNV3INrx60wbJyoh+dhE84YDyPXwkXbHumcs1bt
	 PjLx1hWlxCqDDeVPIYTAptLGZJ3iSzZscGRnz/F/ZQ4/IcBnRMuvLK4vBVlrBEzftj
	 5ZnvlOmTd/ajACyhE5dMtOAXfkQvRPwy0Lxcm3Wb589oMUQWn38w7bcHwIKkTc6H7O
	 An8qNmrZyfsNREDb/LHkxqGyDwOpEvnUHT6akpxlePZcWuC3DjTqe2ZTpl5gnTMiEE
	 J8WUDFXalPZM0yMTjQy9qhK9U0WM920ETBavRbRzJrx9iyFEFalHfVxBGUbAxaNX2X
	 UCVxHA4k6oVHw==
Message-ID: <sashiko-outbox-287528@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 3/4] mptcp: verify the token slot in
 mptcp_token_iter_next()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <2122295973@qq.com>, mptcp@lists.linux.dev
In-Reply-To: <tencent_8C614F1B48675FECE94C65D21742F6C8C408@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
 <tencent_8C614F1B48675FECE94C65D21742F6C8C408@qq.com>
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
- [Medium] mptcp: mptcp_token_iter_next() walks foreign bucket chain on
  slot mismatch
- [Low] mptcp: commit message contradicts diff on
  mptcp_token_iter_next() checks
--

commit b38ddeb9c7a42f57913689ef49a56d2119eacaf9
Author: Hang Nan <2122295973@qq.com>

mptcp: verify the token slot in mptcp_token_iter_next()

This commit re-reads the socket token after acquiring a reference in
mptcp_token_iter_next() and drops the socket if the token is zero or no
longer hashes to the current bucket slot.

> The iterator takes a reference on a socket found on the chain of the slot
> it is walking and then only re-checks net_eq().  A socket that was freed
> and whose memory has been reused by a new msk in the same network
> namespace can pass that check, and the callers in pm_kernel.c and
> mptcp_diag then use mptcp_pm state that has not been initialised yet.

[Severity: Low]
Is this paragraph still accurate after commit "mptcp: drop sockets that are
not on the token chain after the reference"?

mptcp_token_iter_next() already checks
hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) alongside net_eq().
Because sk_nulls_node.pprev is cleared before sk_refcnt is published in
sk_alloc() and sk_clone(), and the socket is not hashed until after
mptcp_pm_data_init() finishes, an uninitialized reused socket is already
rejected.  What this patch prevents on top of that is returning an
already-hashed recycled socket from a different token slot or one whose
token was cleared to 0 during teardown.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 88f0833e92c0c..0c19a93015059 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c

[ ... ]

> @@ -374,7 +375,9 @@ struct mptcp_sock *mptcp_token_iter_next(const struct=
 net *net, long *s_slot,
>  			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  				continue;
> =20
> -			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +			token =3D READ_ONCE(mptcp_sk(sk)->token);
> +			if (!token || (token & token_mask) !=3D slot ||
> +			    hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
>  			    !net_eq(sock_net(sk), net)) {
>  				sock_put(sk);
>  				continue;

[Severity: Medium]
When (token & token_mask) !=3D slot triggers here, doesn't continue keep
walking sk->sk_nulls_node.next down the foreign bucket's chain instead of
restarting token_hash[slot].msk_chain?

Because mptcp_prot uses SLAB_TYPESAFE_BY_RCU, a socket freed and
re-inserted into another bucket has its sk_nulls_node.next pointing along
that foreign bucket's chain.  Unlike mptcp_token_get_sock(),
mptcp_token_iter_next() also does not check get_nulls_value(pos) !=3D slot
after sk_nulls_for_each_rcu() exits, so once the walk reaches the foreign
nulls marker the outer loop moves to slot + 1 and silently skips all
remaining live sockets in token_hash[slot].msk_chain.

This causes mptcp_diag_dump() to omit live sockets and path-manager
operations in net/mptcp/pm_kernel.c to miss active connections.  On
post-acquire validation failure or a mismatched get_nulls_value(pos) after
the loop, resetting num to 0 and restarting the walk of bucket->msk_chain
would keep the iterator on the current slot.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B18CF480B2D=
00B79FB536280A75524DB2F07@qq.com?part=3D3
