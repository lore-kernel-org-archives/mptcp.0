Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130905;
	b=AS9tsW8cjEBsKjsNXN9GM1m0tfNLHeSjHez1gnLs1FydIPtmDTar2lpnrRqUNYDZYqGK
	 AtHvmYeaoBYtzgvrRS/hBcr5/tLW9um1Jn76xVvVO5N5bp4dozDROGGPZOXi7d6vX2KRT
	 D1ISKqtlJkXlh0IIIi6u0o2d5++Ge8KFDqigvQEWDdINslCkHmrg5D+AFUM/xZZ5slnaV
	 z7Ao6jFgMGN4BMyBIPhMW311sj8hbEeuu0x3pf4X2eQRzNtcf0iWbJr/LpemGnkf+MDEv
	 F64pGpVwMf+U/f5uAr+ql4B/JMhNEXpJAKamATV3WINo5aBkZykc0P8h8BObU6awfSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130905;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oA322gChUfzHOACXeCD38k+v/3amME6FhY2Xfw6cY4k=;
	b=ZRf0KI4OymPPN3Kr0MqI+Nk67miO6500l/9M28gYgLUyzghoJdwVEP/BXkAS8wDallz7
	 ZXXd4DICC66mT/qt9iLfT417R8lEGXo6st0QuDUQHkcHSq+AjGkge0BnZkLYv5LhyZKWP
	 +Iwgn31Qz2u8UblHXSHFGVZW2JtpXqBHhgfvcoejKMUWiG4mMJJWeZQn947giSHyevmRb
	 eWVpTb30VsRKDhWwuKDi65/CHE08y6HE7QvUGW6BOnq2XyQ2BkbhKlt9UzrySk7UnNyNS
	 3Xn6Rb52Rc3FLnxdpwv3V4KbJp3jmgcDiU0JdiWjkhSQtpOul2aARvNVFC5/ew2Pohw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9BkCsTw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5FFDE606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 16:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R9BkCsTw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146011F000D9;
	Thu, 24 Dec 2026 16:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798130905;
	bh=oA322gChUfzHOACXeCD38k+v/3amME6FhY2Xfw6cY4k=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=R9BkCsTwHalJZyge1O+NWSowtg9md4jXc0Ug8DXtu0zyXcsPaVMFgPFY1uS24Pi6/
	 pDTggBtJstHhGFzT9ukpihUCSZ2o9nGRO71AtlywPLtulvKLO6kkDDZDBp56g59sy8
	 kRCJCXcbkDZg1Y9GCL8UNX4OgSb1uizsnqvsKbXyKZlC+5l1Oz+WtlR281dsl0EWA+
	 1+BHgc5MFZyEOzZLD6+fW0IaUF0wUilSoCz6GFyawlIt6nxL5SQKfWPzvXvrLinTRg
	 7chGq/wySAU1eQdxKwsqgdaVtXBtz1k7CIcEPfuBYyWn0aTjKpJiZtxPB5QZpenclp
	 Gmh/0vJw9AMYg==
Message-ID: <sashiko-outbox-287527@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v6 2/4] mptcp: drop sockets that are not on the
 token chain after the reference
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <2122295973@qq.com>, mptcp@lists.linux.dev
In-Reply-To: <tencent_CE0569FA8B2EDDA9CCF922D5FE91B8EB8905@qq.com>
References: <20261223164811.81548-1-2122295973@qq.com>
 <tencent_CE0569FA8B2EDDA9CCF922D5FE91B8EB8905@qq.com>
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
Date: Thu, 24 Dec 2026 16:48:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: missing pprev release/acquire ordering in token
  lookups
--

commit 0983c92894b6e94da39ce1673e1ca78efeb602c9
Author: Hang Nan <2122295973@qq.com>

mptcp: drop sockets that are not on the token chain after the reference

This patch adds an hlist_nulls_unhashed_lockless() check after taking a
reference in mptcp_token_get_sock() and mptcp_token_iter_next() so
sockets that are not hashed on a token chain are rejected.

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 3429b43a9f7c3..88f0833e92c0c 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -312,7 +312,8 @@ struct mptcp_sock *mptcp_token_get_sock(struct net *n=
et, u32 token)
>  		if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  			goto not_found;
> =20
> -		if (READ_ONCE(msk->token) !=3D token ||
> +		if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +		    READ_ONCE(msk->token) !=3D token ||
>  		    !net_eq(sock_net(sk), net)) {
>  			sock_put(sk);
>  			goto again;
> @@ -373,7 +374,8 @@ struct mptcp_sock *mptcp_token_iter_next(const struct=
 net *net, long *s_slot,
>  			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  				continue;
> =20
> -			if (!net_eq(sock_net(sk), net)) {
> +			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +			    !net_eq(sock_net(sk), net)) {
>  				sock_put(sk);
>  				continue;
>  			}

[Severity: Medium]
Can weakly ordered CPUs still observe a partially initialized mptcp_sock
through mptcp_token_get_sock() and mptcp_token_iter_next() because
sk_nulls_node.pprev lacks release/acquire ordering?

refcount_inc_not_zero_acquire() only pairs with sk_clone()'s smp_wmb(),
before mptcp_sk_clone_init() runs.  mptcp_token_accept() then takes
spin_lock_bh(&bucket->lock) (acquire-only) and calls
hlist_nulls_add_head_rcu(), setting n->pprev with a relaxed WRITE_ONCE().

A stale-pointer RCU reader already has sk without following
bucket->msk_chain.first, and hlist_nulls_unhashed_lockless() is a relaxed
READ_ONCE(h->pprev).  That control dependency does not order later reads
of msk fields on weakly ordered architectures (ARM64, PowerPC, RISC-V):

CPU0                                  CPU1
sk_clone()
  sk_node_init() /* pprev =3D NULL */
  smp_wmb()
  refcount_set(&newsk->sk_refcnt, 2)
                                      mptcp_token_iter_next() /* stale sk */
                                        refcount_inc_not_zero_acquire()
mptcp_sk_clone_init()
  inet_sk(nsk)->pinet6 =3D ...
  __mptcp_init_sock()
  mptcp_token_accept()
    __sk_nulls_add_node_rcu()
      WRITE_ONCE(n->pprev, &h->first) /* relaxed, can reorder above */
                                        hlist_nulls_unhashed_lockless()
                                          /* relaxed READ_ONCE(pprev) */
                                      inet_diag_msg_attrs_fill()
                                        inet6_sk(sk)->tclass
                                          <-- stale listener pinet6

Lockless callers such as mptcp_diag_dump() -> inet_sk_diag_fill() ->
inet_diag_msg_attrs_fill() can read a stale listener pinet6 pointer and
hit a use-after-free if the listener closes concurrently.
mptcp_token_new_connect() has the same relaxed n->pprev store.

Should the hashing paths order msk initialization before setting pprev
(such as smp_wmb() before __sk_nulls_add_node_rcu()), paired with
smp_rmb() or smp_load_acquire() after checking pprev in both lookups?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_B18CF480B2D=
00B79FB536280A75524DB2F07@qq.com?part=3D2
