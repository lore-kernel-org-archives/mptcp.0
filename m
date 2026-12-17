Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506939;
	b=bDghDV3Ap7EmZoge9w/nxGHgBlpqXlkFztZp7C9y2vjv3U76IjyZmmGNEl/qus4P/BO0
	 TzcWbQYZKkOyGA1oeHRvVNd23xgfaxonWH/tDU9LroQ4aYppZZ953tgmXbe1xTR4FQ5hj
	 jzzh8q24/meWJI/B0MpSy53yoXSLEqDNa7omOrBvU+kGSn7l5L3JeSjOb6DXwD7wt8Bvf
	 NBZgQTjbZCTEbLwAU4+F4jP0RutyCCITTeXwPFYfQiiFG0vPranea0QlOeKU/8apCY2v8
	 xWWqEBV4gqaQOJiANTrpo3eMKWEjuzyaym6z+Z3q1V2seUtN/o8L0bH6MMfZJKlW9UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506939;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pWBtbFAesg0+YlylSSFmU0tpzAeuJw3NtjUBqtd8mu0=;
	b=U2RWf9KeGJh5oc7PUTtMOfq2CzJH9QBhhGlj80Lvn+6zSslsGoP49xx8VOozZll0G6qO
	 h0xxFmg774ctZ4rZyBftORKmgf3ca5Pd6bZqPpe7k94G2aC/Ho6LEx13zCN1g00r4zVdT
	 ymR8a7mYu4vWzAvjp7yIkGQ20rwzSTMNAfjBPT+jUODViZMgxTuv0y97ZqP6PakH0leDI
	 Zcm3q287XbQ9251u0DVy/MuUineYcEjHQw6it68OOtObLiTcFw4sRxpoFKc7StmurWz5k
	 uHkm9TObPPEbNOOAQU1K8hEoilvdk6w5nT6viu27c0DxeefN/7iEgKC481Oi/fLguWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBG7P19Q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9609F606A31D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:28:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LBG7P19Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D601F00936;
	Thu, 17 Dec 2026 11:28:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506939;
	bh=pWBtbFAesg0+YlylSSFmU0tpzAeuJw3NtjUBqtd8mu0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=LBG7P19Qa77MbDYoadXLrb1HfWAeFm585pzaE11elbx5pgHq3IBD6F1TSvZS6Ksz/
	 SCGhiVvbqc0buFIFMno+gdzYHK5cPvr52hq8zxWw9lACzNsyc1Yt8D+b/D8gszcTXw
	 TyiLb0QY4FrvwX897AG+AvRJZaJL6Z+SiobnNsILQKKvpAIFHknRU8kVPcXp13AjbD
	 7uk4lSQNU3jbiiCq38D89jfZ9N2fsrOMp+jgN/UdGDeputVaZc997VhTAdAiwLOwgn
	 fSFrsSCzeDDQ6/+agnF5i8h+h8frnF4lQ4sbTlZify61FINsSGcWq9likY0Lrbr3ZB
	 Hn2r25pR/lwnA==
Message-ID: <sashiko-outbox-275136@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v4 5/6] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-5-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
 <20261217-mptcp-reset-mpj-early-v4-5-a171e6dc2bfc@kernel.org>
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
Date: Thu, 17 Dec 2026 11:28:58 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mptcp: skipping !fully_established msk leaves stale PM state on
  OoO ADD_ADDR
- [Low] mptcp: skipping fallen-back msk leaves anno_list timers
  uncleaned on del/flush
- [Low] mptcp: missing smp_mb() before lockless fully_established check
--

commit 36295f5e7a3a731c25611f083e0b1ef846b8486d
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This patch skips MPTCP sockets where msk->fully_established is false
when iterating connections to remove endpoints, flush endpoints, or
propagate endpoint flag changes in the in-kernel path manager.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 47c6ccb0a29e4..9002109f82353 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1107,7 +1107,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(=
struct net *net,
>  		struct sock *sk =3D (struct sock *)msk;
>  		bool remove_subflow;
> =20
> -		if (mptcp_pm_is_userspace(msk))
> +		if (!READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
> =20
>  		lock_sock(sk);

[Severity: Low]
Can skipping sockets with !msk->fully_established leave stale PM state on
an active connection that receives an out-of-order ADD_ADDR?

Before the first in-sequence segment arrives, msk->fully_established is
still false while local_key and remote_key are already populated.  If an
out-of-order segment carrying ADD_ADDR arrives, check_fully_established()
returns subflow->mp_capable without setting msk->fully_established, so
mptcp_pm_nl_add_addr_received() still runs.

mptcp_pm_nl_add_addr_received() calls mptcp_mpc_endpoint_setup() and
fill_local_addresses_vec() before __mptcp_subflow_connect() fails with
-ENOTCONN and only rolls back extra_subflows.  This leaves
msk->mpc_endpoint_id, MPTCP_PM_MPC_ENDPOINT_ACCOUNTED, id_avail_bitmap,
and local_addr_used mutated.

If an endpoint is then deleted, flushed, or has its BACKUP flag changed
before the connection becomes fully established, this check (and the ones
in mptcp_nl_flush_addrs_list() and mptcp_pm_nl_set_flags_all()) skips msk.
Because MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is already set, the stale
mpc_endpoint_id, cleared id_avail_bitmap bits, and inflated local_addr_used
remain even after the connection becomes fully established.

Checking mptcp_is_fully_established(sk) at the start of
mptcp_pm_nl_add_addr_received() would prevent mutating PM state before the
connection is fully established.

[ ... ]

> @@ -1300,7 +1303,8 @@ static void mptcp_nl_flush_addrs_list(struct net *n=
et,
>  	while ((msk =3D mptcp_token_iter_next(net, &s_slot, &s_num)) !=3D NULL)=
 {
>  		struct sock *sk =3D (struct sock *)msk;
> =20
> -		if (!mptcp_pm_is_userspace(msk)) {
> +		if (READ_ONCE(msk->fully_established) &&
> +		    !mptcp_pm_is_userspace(msk)) {
>  			lock_sock(sk);
>  			mptcp_pm_flush_addrs_and_subflows(msk, rm_list, NULL);
>  			release_sock(sk);

[Severity: Low]
Will skipping !msk->fully_established sockets leave anno_list entries and
active ADD_ADDR timers running on connections that fell back to TCP?

When a single-subflow connection announces a SIGNAL endpoint and later
falls back to TCP before the peer echoes ADD_ADDR, __mptcp_try_fallback()
clears msk->fully_established without removing entries from
msk->pm.anno_list or stopping their retransmission timers.

With this check here (and in mptcp_nl_remove_subflow_and_signal_addr() and
mptcp_nl_remove_id_zero_address()), deleting or flushing endpoints no
longer calls mptcp_pm_announced_remove() on fallen-back sockets, so those
entries and timers remain active until socket close or disconnect.

> @@ -1514,7 +1518,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *n=
et,
>  	while ((msk =3D mptcp_token_iter_next(net, &s_slot, &s_num)) !=3D NULL)=
 {
>  		struct sock *sk =3D (struct sock *)msk;
> =20
> -		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
> +		if (list_empty(&msk->conn_list) ||
> +		    !READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
> =20
>  		lock_sock(sk);

[Severity: Low]
Is there a missing smp_mb() between updating pernet endpoint state and the
lockless READ_ONCE(msk->fully_established) check here and in
mptcp_nl_remove_subflow_and_signal_addr()?

In mptcp_pm_nl_set_flags() and mptcp_pm_nl_del_addr_doit(), the store to
entry->flags or list_del_rcu(&entry->list) is followed only by
spin_unlock_bh(&pernet->lock) and mptcp_token_iter_next(), whose
refcount_inc_not_zero() uses relaxed atomics.  On weakly ordered CPUs, the
load of msk->fully_established can reorder ahead of that store:

CPU0                               CPU1
mptcp_pm_nl_del_addr_doit()        __mptcp_subflow_fully_established()
  list_del_rcu(&entry->list)         WRITE_ONCE(msk->fully_established, tru=
e)
  spin_unlock_bh(&pernet->lock)      mptcp_pm_fully_established()
  READ_ONCE(msk->fully_established)    mptcp_worker()
    =3D=3D false  <-- skips msk              rcu_read_lock()
                                         reads deleted entry

CPU0 then skips msk while CPU1's PM worker still consumes the deleted
endpoint (or stale flags in mptcp_pm_nl_set_flags()), leaving stale
mpc_endpoint_id, cleared id_avail_bitmap bits, or missed BACKUP/FULLMESH
updates with nothing later cleaning them up.

Adding smp_mb() after spin_unlock_bh(&pernet->lock) (or calling
synchronize_rcu() before mptcp_nl_remove_subflow_and_signal_addr(), as
mptcp_pm_nl_flush_addrs_doit() does) would order the store before the
lockless check.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-mptcp-rese=
t-mpj-early-v4-0-a171e6dc2bfc@kernel.org?part=3D5
