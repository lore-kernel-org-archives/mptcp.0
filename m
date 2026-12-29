Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547492;
	b=lOAjTmCrXyIIYWA6rAA/PqmTRCG4Q6JpUAWs9zLUm2D4LSD81QRKvpgMV40C1hmIdMLP
	 gJ0lr7hbVRG7tJIF/tsG+/bxMaLWx9KzZ/uoJXWOcypbh5eqavQ0qM5xiNEOXrIQqngzR
	 VdsViB7UzEw3hNWdUaSpMB9/a6kjgA9wSZECNTTs0NsL/vuEZF4e9Vox2XZJ2crfDwwk6
	 eOZcHUPQWi1Fr5x2LMM6g7eSbzxaO+LiEbt7PtwzrqJkcQktdP2NGcutM7u/Il9Hr/MMa
	 kV9s2M8ptm/uXY29+I20BX8ftN3s03pLKKy9GA28zFurVSQGut6trbxUaZq0ywxA3sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547492;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jTaB3Dy2eCblHt8RfQ20NhRVztk61x24JJj+1oX2gAo=;
	b=ONe0AsEbIwf4WIebNkq6p1SIKjaAdJPgC/Km2xeB95OuZnw1CtZL68JoYhEOyUy1IKBF
	 O5c5Kms8HcV+0NSQYxPnPBs1yh5a0Xd3XfGOVRcTVcWKRaj6Dqsci1Fhueqlpmo46iYxQ
	 d4C1Q8lTcRYZGETsxVLzoLYHWi9RFWIrgpJfsco/SkuVlYtEx+77MohXkdq8jod4+HFmd
	 OFTwyk8axjtn6p4n21RQJ99FhGOHPb4mRKmhqgNvIbkbdp9OFTL6DkXRoFifExQOn2Xql
	 qJ+K/qeBQY9wFOKTK+6kVRKsV6TlcAmn8r/jPuy6mhMb1dq2noLB3/enNPLKe8usltw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K99rbgLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F896606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 12:31:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K99rbgLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8ABF1F000DA;
	Tue, 29 Dec 2026 12:31:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798547491;
	bh=jTaB3Dy2eCblHt8RfQ20NhRVztk61x24JJj+1oX2gAo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=K99rbgLuNiMS4vTXAVmGipikqSb7uOGDBGLzeb26L3b9aPgFyHg0RngSWXbbgI3YU
	 BejaCRoq1OdFVJJzWo3DRCACAs7QbSVBiPix5BV3LZ5jC/RLNcuAMTj6LO4DmBYBYU
	 c0XvOIwvWizRbwo2nTgCgAX4Pdhfg+JweJGdDXnz2dyL0h0tA0DA3bdmY1pyZtOqFM
	 iNPUp3UqNRwrTdsE3C2fi9Ogs6fb5DUP5Mrc/LZk50gV1jY6u3loa73RZXtIiSES5t
	 98AsLllf3x7kympUOjBONeAZ1FyTJHF7zM0ddm/KzVQFYW4rH5qf3q9L6QSZVNWSvK
	 pSOxb75MKu0Pg==
Message-ID: <sashiko-outbox-291517@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v8 8/9] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261229-mptcp-reset-mpj-early-v8-8-97918e12732b@kernel.org>
References: <20261229-mptcp-reset-mpj-early-v8-0-97918e12732b@kernel.org>
 <20261229-mptcp-reset-mpj-early-v8-8-97918e12732b@kernel.org>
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
Date: Tue, 29 Dec 2026 12:31:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established read
- [Low] mptcp: mptcp_pm_nl_set_flags_all() skip drops BACKUP MP_PRIO
  updates
--

commit 1d2fddb2309783648b3afd98339cfb2d9dbf3549
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This commit skips MPTCP sockets that are not fully established when
removing endpoints, flushing endpoints, or updating endpoint flags in
the in-kernel path manager.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index bdaf600d907f5..2cb3eb16c6222 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1139,7 +1139,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(=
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
Can this lockless READ_ONCE(msk->fully_established) reorder before the
endpoint deletion or flag update on weakly ordered architectures?

In mptcp_pm_nl_del_addr_doit(), only spin_unlock_bh(&pernet->lock)
separates list_del_rcu(&entry->list) from this scan, and
synchronize_rcu() runs only afterwards.  The same applies to
mptcp_pm_nl_set_flags() before mptcp_pm_nl_set_flags_all().

mptcp_token_iter_next() uses refcount_inc_not_zero_acquire(), and a
release followed by an acquire does not provide StoreLoad ordering under
LKMM (for example on PowerPC or RISC-V):

CPU0                              CPU1
mptcp_pm_nl_del_addr_doit()
  list_del_rcu(&entry->list)
  spin_unlock_bh(&pernet->lock)
  mptcp_nl_remove_subflow_and_signal_addr()
    mptcp_token_iter_next()
                                  __mptcp_subflow_fully_established()
                                    WRITE_ONCE(msk->fully_established, true)
                                    ...
                                      mptcp_worker()
                                        rcu_read_lock()
                                        /* reads deleted entry */
    READ_ONCE(msk->fully_established)  <-- reordered, sees false
    goto next;

In this store-buffering pattern, a barrier on CPU1 alone cannot prevent
both sides from seeing stale state if CPU0 lacks a StoreLoad barrier.
CPU0 skips the socket while CPU1 uses the deleted endpoint, leaving
stale msk->mpc_endpoint_id or msk->pm.id_avail_bitmap state (or a missed
BACKUP/FULLMESH update for set_flags).

Moving synchronize_rcu() before
mptcp_nl_remove_subflow_and_signal_addr() in mptcp_pm_nl_del_addr_doit()
(as mptcp_pm_nl_flush_addrs_doit() does) or adding smp_mb() after
spin_unlock_bh(&pernet->lock) in both callers would restore ordering.

[ ... ]

> @@ -1547,7 +1551,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *n=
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
Does skipping not-yet-fully-established sockets here regress BACKUP
flag updates when msk->pm.work_pending is false?

mptcp_pm_kernel_init() sets pm->work_pending to false when there are no
signal endpoints and no usable subflow endpoints (for example, a plain
or laminar endpoint on the initial subflow address, or when
limit_extra_subflows is 0).

Previously, mptcp_pm_mp_prio_send_ack() set subflow->send_mp_prio on a
TCP-established initial subflow, and mptcp_established_options_mp_prio()
kept it pending until MPC finished.  With this check, the socket is
skipped between the TCP 3-way handshake and check_fully_established().

When the connection later becomes fully established,
mptcp_pm_fully_established() sees pm->work_pending as false and never
schedules MPTCP_PM_ESTABLISHED, so mptcp_mpc_endpoint_setup() never
runs.  Re-issuing MPTCP_PM_CMD_SET_FLAGS sees changed =3D=3D 0, so the
BACKUP MP_PRIO update is permanently lost unless the flag is toggled off
and back on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229-mptcp-rese=
t-mpj-early-v8-0-97918e12732b@kernel.org?part=3D8
