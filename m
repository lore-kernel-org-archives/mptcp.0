Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656662;
	b=kBy/rjKThPEVNOm6hGxVgmH4I8SRyv8yCQonwNEp+C/hjlIS9yK0i4Nv8XexMR6C0DGe
	 8QqA8A+N/9ZI7FNUt1E/P+hr+RkrE73Q2zr5UphiSlnmIsAwSLNdNlwhLNCA+LZodYQad
	 JQPEdvx7Ot2OYQPOUuY4g/0yiOcf4PdEsIAqGBtfx+spdOxoW5p6HTtSG05QmZyiY9aUc
	 Ls7V9CYsq2QiH/kFdm5xS1ZdVn7T7IR6hgM0uLyEC5q8ewFkroADeP0oIvKo1eSVnacI+
	 eZQJxzzI9ugX6zxBiutUX6b6cUht7h4Q8tbLjbCB+7/kEzYzYM9AutneYFbOLp79vPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656662;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Sm1wj4zKjrAeKjLZJsVDu1//wayAix5tPsWDXSGics8=;
	b=1YSfXT03igl6D2mg5Vb6jmBcHq689k0TQM2YA3rg2JjFyGm8FtlJoEI7FJPrKxXv/77P
	 DLaJvrGSYjv4BzyWMeXKM9cFRuW5aaWXjz8xYU/T6ysx2cfnlCkxD0f86xgolik0KlPBO
	 1yzpeAJa5idpMK3p63l7bWvnektHpb0aDP6lM6bz8wd3K8rc+HLEl2793yn1hh2bBVp86
	 dtslBA2tYP/hgX0lTvbQiX2yNo8a00/bcAJXINsp1WFWLHWKq+WpxmqnU/o0kFyWjUCuE
	 8XFwoyaEtYVa1UVN6v4F/WP8uxvdL+KDhugpij0wFQGSpPoOILSKfFNIzk4DY/T2icw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtYbCrw2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E469A606A683
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jtYbCrw2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0201F000DA;
	Wed, 30 Dec 2026 18:51:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656661;
	bh=Sm1wj4zKjrAeKjLZJsVDu1//wayAix5tPsWDXSGics8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jtYbCrw2quOS6M0pmFTunzEqJzoQ4Q357xBFCqHDYxnXTmYQrjrz0qi3AE7T0aWwR
	 SSGI/ozmj9QjxRL30FOSVCUubjq3ku9SFRyd9LkC/iqytUE7s4cwYCKBsF6dXP9cpx
	 atgn0c3xA+p76aqykd8p3Yz4SefgY2FdBS4V2zsVyT8wt+ep6y+Y6t8U8fFsoRnw9Y
	 eQeVyBN5UeXMi6aeey7sLhVWIJzesGTDl/reOhRDrp4SrvgOP/l78tZJIRF//+diq6
	 q4JiZt31rzBFX1lHZGCB+F4OWM4LSAaUIXkzJkyCChFhUeBN60Y/Q0L4VJUO+3DZax
	 t9T1OjXszBr+w==
Message-ID: <sashiko-outbox-293213@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net mptcp-next v9 02/13] mptcp: pm: kernel:
 C-flag: use announced endp
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-2-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
 <20261230-mptcp-reset-mpj-early-v9-2-1d4dd1835388@kernel.org>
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
Date: Wed, 30 Dec 2026 18:51:01 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: C-flag check skips fullmesh subflows when
  add_addr_accepted is 0
- [Medium] mptcp: pm.lock drop race bypasses limit_add_addr_accepted on
  C-flag
- [Medium] mptcp: repeated C-flag ADD_ADDR amplifies subflow socket
  creation
--

commit 507b1d50c91963078589f1c26e5020fec0e228f2
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: C-flag: use announced endp

This commit extends mptcp_pm_add_addr_c_flag_case() to also apply when
add_addr_accepted is 0, and updates fill_local_addresses_vec_c_flag() and
fill_local_addresses_vec_fullmesh() to consider subflow endpoints that were
already announced as signal endpoints.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 8cb5c7771eceb..76f07a510dc7f 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c

[ ... ]

> @@ -595,28 +593,32 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *=
msk,
>  {
>  	u8 limit_extra_subflows =3D mptcp_pm_get_limit_extra_subflows(msk);
>  	struct pm_nl_pernet *pernet =3D pm_nl_get_pernet_from_msk(msk);
> -	u8 endp_subflow_max =3D mptcp_pm_get_endp_subflow_max(msk);
>  	struct sock *sk =3D (struct sock *)msk;
> +	struct mptcp_pm_addr_entry *entry;
>  	struct mptcp_pm_local *local;
>  	int i =3D 0;
> =20
> -	while (msk->pm.local_addr_used < endp_subflow_max) {
> -		local =3D &locals[i];
> -
> -		if (!select_local_address(pernet, msk, local))
> -			break;
> -
> -		__clear_bit(local->addr.id, msk->pm.id_avail_bitmap);
> +	rcu_read_lock();
> +	list_for_each_entry_rcu(entry, &pernet->endp_list, list) {
> +		bool is_id0 =3D entry->addr.id =3D=3D msk->mpc_endpoint_id;
> =20
> -		if (local->addr.id =3D=3D msk->mpc_endpoint_id)
> +		if (!(entry->flags & MPTCP_PM_ADDR_FLAG_SUBFLOW))
>  			continue;
> =20
> -		/* Increment before checking families, similar to non C-flag */
> -		msk->pm.local_addr_used++;
> +		/* Already marked as used if announced: also a 'signal' endp */
> +		if (__test_and_clear_bit(entry->addr.id,
> +					 msk->pm.id_avail_bitmap) && !is_id0)
> +			msk->pm.local_addr_used++;
> =20
> -		if (!mptcp_pm_addr_families_match(sk, &local->addr, remote))
> +		if (is_id0 ||
> +		    !mptcp_pm_addr_families_match(sk, &entry->addr, remote))
>  			continue;
> =20
> +		local =3D &locals[i];
> +		local->addr =3D entry->addr;
> +		local->flags =3D entry->flags;
> +		local->ifindex =3D entry->ifindex;
> +
>  		msk->pm.extra_subflows++;
>  		i++;
> =20
> @@ -624,6 +626,7 @@ fill_local_addresses_vec_c_flag(struct mptcp_sock *ms=
k,
>  		    i =3D=3D locals_size)
>  			break;
>  	}
> +	rcu_read_unlock();
> =20
>  	return i;
>  }

[Severity: Medium]
Can a C-flag peer force repeated subflow socket creation here when
limit_add_addr_accepted is 0?

fill_local_addresses_vec_c_flag() no longer skips endpoints whose
id_avail_bitmap bit is already cleared, and mptcp_pm_add_addr_c_flag_case()
stays true as long as add_addr_accepted is 0.  If a peer sends ADD_ADDR with
an unroutable or invalid address (such as multicast or broadcast), each
__mptcp_subflow_connect() fails synchronously and calls
mptcp_pm_close_subflow(), leaving extra_subflows unwound and
add_addr_accepted at 0.

Every subsequent ADD_ADDR then re-enters mptcp_pm_nl_add_addr_received()
under lock_sock(sk) and repeats up to min(limit_extra_subflows, 8) full
socket create, bind, SHA-256, connect, and teardown cycles instead of just
echoing an ADD_ADDR ACK.  Alternating ADD_ADDR and RM_ADDR also resets
add_addr_accepted to 0 and reopens the same path.

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 9b0abbc6ad4ce..f6074729aa830 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1317,7 +1317,8 @@ static inline void mptcp_pm_close_subflow(struct mp=
tcp_sock *msk)
>  static inline bool mptcp_pm_add_addr_c_flag_case(struct mptcp_sock *msk)
>  {
>  	return READ_ONCE(msk->pm.remote_deny_join_id0) &&
> -	       msk->pm.local_addr_used =3D=3D 0 &&
> +	       (msk->pm.local_addr_used =3D=3D 0 ||
> +		msk->pm.add_addr_accepted =3D=3D 0) &&
>  	       mptcp_pm_get_limit_add_addr_accepted(msk) =3D=3D 0 &&
>  	       msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk);
>  }

[Severity: Medium]
Does adding msk->pm.add_addr_accepted =3D=3D 0 cause
mptcp_pm_create_subflow_or_signal_addr() to skip fullmesh subflow creation?

With default limit_add_addr_accepted =3D=3D 0, limit_extra_subflows >=3D 2,=
 a
signal+subflow endpoint, and a subflow+fullmesh endpoint against a C-flag
peer, announcing the signal+subflow endpoint sets local_addr_used to 1.
When the peer joins it via an incoming MP_JOIN from a non-zero remote ID,
add_addr_accepted stays 0 and mptcp_pm_nl_subflow_established() calls
mptcp_pm_create_subflow_or_signal_addr().

Before this patch, local_addr_used =3D=3D 1 made
mptcp_pm_add_addr_c_flag_case() return false so
fill_remote_addresses_fullmesh() could create the fullmesh subflow to the
non-zero remote ID.  Now mptcp_pm_create_subflow_or_signal_addr() exits
early whenever add_addr_accepted is 0, which also stops
mptcp_pm_nl_fullmesh() from recreating subflows after toggling FULLMESH.

[Severity: Medium]
Can a back-to-back ADD_ADDR race with the pm.lock drop in
mptcp_pm_nl_add_addr_received() and bypass limit_add_addr_accepted =3D=3D 0?

With limit_add_addr_accepted =3D=3D 0, limit_extra_subflows =3D=3D 2, and o=
ne
subflow endpoint, add_addr_accepted stays 0 across the pm.lock drop around
__mptcp_subflow_connect().  Because __mptcp_pm_kernel_worker() already
cleared MPTCP_PM_ADD_ADDR_RECEIVED, a second ADD_ADDR arriving in softirq
sees mptcp_pm_add_addr_c_flag_case() return true and queues itself:

kworker                           <softirq>
__mptcp_pm_kernel_worker()
  clear MPTCP_PM_ADD_ADDR_RECEIVED
  mptcp_pm_nl_add_addr_received()
    fill_local_addresses_vec_c_flag()
      /* add_addr_accepted =3D=3D 0 */
    spin_unlock_bh(&msk->pm.lock)
                                  mptcp_pm_add_addr_received(addr2)
                                    spin_lock_bh(&pm->lock)
                                    mptcp_pm_add_addr_c_flag_case()
                                      /* true: add_addr_accepted =3D=3D 0 */
                                    mptcp_pm_schedule_work()
                                      /* queues addr2 */
                                    spin_unlock_bh(&pm->lock)
    __mptcp_subflow_connect(addr1)
    spin_lock_bh(&msk->pm.lock)
    msk->pm.add_addr_accepted++
  /* rescheduled for addr2 */
  mptcp_pm_nl_add_addr_received()
    fill_local_addresses_vec()
      fill_local_address_any()    <-- bypasses limit_add_addr_accepted

When the rescheduled worker runs for addr2, mptcp_pm_nl_add_addr_received()
does not re-check accept_addr or mptcp_pm_add_addr_c_flag_case().
fill_local_addresses_vec() sees c_flag_case =3D=3D false and falls through =
to
fill_local_address_any(), creating an IPADDRANY subflow to addr2 despite
limit_add_addr_accepted =3D=3D 0 and incrementing add_addr_accepted to 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rese=
t-mpj-early-v9-0-1d4dd1835388@kernel.org?part=3D2
