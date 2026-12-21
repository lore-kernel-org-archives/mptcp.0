Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886688;
	b=GzsTD7v8wrH64LT034L/5/enQ5cp7zt6IO/lV1SgbHiqEKW3ASru0hJDY6gWYXRJpaob
	 G7Yq+k+XN4oMIbzl9mn5S3CCm4ugTr8yFjW8qXtOKY0Xqqd8MeWkuYU2RCFfdPr6mjP8I
	 PgjGsQLWmStkwAQF4CVemPnA+24DyKcFZ2MTBPlorCg+KzxuvS5tgq7QgjACZB0bIP7Ze
	 d0jbU3pOaRO7+T7rjhzprNXlUFztXP1y5HMCM0HzGmA9pOu3hz7iLQIJhX18I3qsh75Wu
	 fEyua/BWEBzfv0tUQSEUIgX23sW8O9FjvgHzi4bfJnDl2PKV8JnbNKynHoxClxRGOUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886688;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pfbOSlx9YwsLDtYMOojcHOjAd5tADIo2QT+vHN0OARg=;
	b=BpmRaS4hSGw/XmQKygb5ezQCQtSLoWGhYkIf2rIVcQYDU00pjt8GeJ3YscrzElxD76Jp
	 fE5yg9f0Zhs1SWNbHFtdFUH76EErFTdCd6/haezptKSam08glTb8ht9iCG6k7p9Q/8hhO
	 u4/On3RzsWsLiiZBzqCRKfV/QOS9xdraX1GKgAJHbLOS5RB+qmszTg+zfiFrSi1/bPsZ/
	 DYZpU2rDyU43rECnM+DC6jl+XVbZk/KNSQ9/Q1SX8yGgAO/8IvVe4tIpZOSGdx5+6eCnh
	 s/3yX/nsxBxEWt65KKF7/95WNG10Kg9jbpyTadhbp+ir+aATXpUcA11pBqTFG0YOfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcS78BWP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 157F0606A336
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 20:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PcS78BWP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 86C7D1F000D9;
	Mon, 21 Dec 2026 20:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797886687;
	bh=pfbOSlx9YwsLDtYMOojcHOjAd5tADIo2QT+vHN0OARg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=PcS78BWP3sQWuUlrPFumnLw2BuWQVNuziMx+85+KsaXUjTFz/SutYnn04JcQEpoHI
	 qJRO58kRvP8RMmFaBjcxHT4CTg/kiJUyYY/tTKsFS5EP1HKYXSx66MMx8Duttqnbyr
	 SAm1YxBYDELZ4HjmQ116pfJABpk/feAOWZ9C6vgN6iImw4Srps0nAORf7J5/Lo+y4i
	 6vyhHOMC4QwgcXfyQjHF1DX+bX6ftAEO7r0WW+28HEn3eF/h0Z9PHn1IKNsmo2VRuW
	 MIIYClM0bOitK7mQa2/LicaozaCNK71X3EYHyiofXCUaL+ydV0Sol98s4rCzyfE4lW
	 IlRJzbFpRxrpw==
Message-ID: <sashiko-outbox-283314@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v6 6/8] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-reset-mpj-early-v6-6-da404548d8e1@kernel.org>
References: <20261221-mptcp-reset-mpj-early-v6-0-da404548d8e1@kernel.org>
 <20261221-mptcp-reset-mpj-early-v6-6-da404548d8e1@kernel.org>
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
Date: Mon, 21 Dec 2026 20:58:07 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] mptcp: skipping non-fully-established msk drops BACKUP MP_PRIO
  updates
- [Low] mptcp: skipping fallback msk leaves ADD_ADDR timers re-arming on
  del/flush
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established check
--

commit ef67d57a3c959a912fc54280b34c20307d428a9b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This commit adds a lockless READ_ONCE(msk->fully_established) check to
skip MPTCP sockets that are not yet fully established or have fallen
back to TCP when removing, flushing, or updating flags on kernel PM
endpoints.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 1a323659bb8a7..2d430f89a2f71 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1112,7 +1112,8 @@ static int mptcp_nl_remove_subflow_and_signal_addr(=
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
Does skipping fallen-back sockets here (and in
mptcp_nl_remove_id_zero_address() and mptcp_nl_flush_addrs_list()) leave
pending ADD_ADDR timers re-arming indefinitely until socket close?

If a single-subflow connection announces a SIGNAL endpoint and then falls
back to TCP before ADD_ADDR_ECHO arrives, __mptcp_try_fallback() clears
msk->fully_established without cancelling anno_list timers.  After
fallback, mptcp_established_options() returns early before clearing
MPTCP_ADD_ADDR_SIGNAL.

Once that bit is set, mptcp_pm_add_addr_timer() sees
mptcp_pm_should_add_signal_addr(msk) is true and jumps straight to out:
without incrementing retrans_times, re-arming the timer every RTO and
pinning the anno_list entry and socket reference until TCP_CLOSE.
Checking __mptcp_check_fallback(msk) in mptcp_pm_add_addr_timer() or
cancelling anno_list timers on fallback would stop it cleanly.

[Severity: Low]
Can StoreLoad reordering on weakly ordered architectures cause this
lockless check to skip a socket whose worker still sees the deleted
endpoint?

CPU0                                 CPU1
mptcp_pm_nl_del_addr_doit()          __mptcp_subflow_fully_established()
  list_del_rcu(&entry->list)           WRITE_ONCE(msk->fully_established,
  spin_unlock_bh(&pernet->lock)                   true)
  READ_ONCE(msk->fully_established)  mptcp_worker()
    -> sees false, skips msk           rcu_read_lock()
                                       reads deleted entry <-- stale state

spin_unlock_bh(&pernet->lock) has release-only semantics, and
refcount_inc_not_zero() in mptcp_token_iter_next() is relaxed, while
synchronize_rcu() in mptcp_pm_nl_del_addr_doit() runs only after this
loop.  CPU0's load of msk->fully_established can reorder ahead of
list_del_rcu(), leaving stale per-connection PM state such as
msk->mpc_endpoint_id or a cleared id_avail_bitmap bit.

The same applies to mptcp_pm_nl_set_flags() -> mptcp_pm_nl_set_flags_all(),
where a BACKUP or FULLMESH flag update can be missed.  Moving
synchronize_rcu() ahead of mptcp_nl_remove_subflow_and_signal_addr() (as
in mptcp_pm_nl_flush_addrs_doit()) or adding smp_mb() after
spin_unlock_bh(&pernet->lock) closes this without an extra lock.

[ ... ]

> @@ -1519,7 +1523,9 @@ static void mptcp_pm_nl_set_flags_all(struct net *n=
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
Can skipping a not-yet-fully-established socket here permanently drop a
BACKUP MP_PRIO update?

When no signal endpoints and no usable subflow endpoints are configured
(for example, only a plain or laminar endpoint on the initial subflow
address, or limit_extra_subflows =3D=3D 0), mptcp_pm_kernel_init() leaves
msk->pm.work_pending false.  Before this patch, mptcp_pm_mp_prio_send_ack()
set subflow->send_mp_prio and subflow->request_bkup, which
mptcp_established_options_mp_prio() deferred until the connection became
fully established and then transmitted.

With this check, the socket is skipped during SET_FLAGS, and when it
later becomes fully established, mptcp_pm_fully_established() does not
schedule MPTCP_PM_ESTABLISHED because pm->work_pending is false.  The
worker then never runs mptcp_mpc_endpoint_setup(), so MP_PRIO is never
sent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-rese=
t-mpj-early-v6-0-da404548d8e1@kernel.org?part=3D6
