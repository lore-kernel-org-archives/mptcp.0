Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798656589;
	b=RebnHcQKaUn73gAHbLZ4EZSS7dMbs5njIpDyWWu/34uX7S8keJ2bl43HkY/1P9nNv/h8
	 yo3HMWTsgiFJcLTo4C+vWbqwPaeF30AS9TNjzP+Pou+CnQVmahOgGRdFAjU/AEnw/eris
	 CgQgqIMnklxg125GNMOTcne8FcbmgBb/4Rtv8inpwF/AP7x4IiG9wfZ1fl2GXzMkMc3Yv
	 tQTrRaJ5HAKpeEk+epxJstEU7g/hokEV0tFZMfRvFU2l9jzavr1pN+n/l1XOdCCmHW1+m
	 Ii6ZhDU7ZrJ4bhTKr+/bTwNDOb5YnD7babOCnJq3P2gVBiVdQLuyssQsy9X2Nc4FDXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798656589;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Xeh9YlH4u1YGCfxS6YKb+SEGrUrz0mp0xFGTh/Eu2u0=;
	b=VCzq5ZbKaLeMOw6T6MHg/7milSpSN/VpElLPGEpT4hb2zC/3jTgDSIA7qkHszXDNDI+I
	 lDCjO7Z96W562qvm35agBbzH7FZcp+7Jp4eiowwjeboHV6nKfkQM9xiFUB4mPXciHUD5u
	 hC8bmfu7RmngS1ezCiCGJCpCHleh10WN8T+tItw2jnbCd013P4oLr19JRMdN9GNKGXoLL
	 m3JDBeIS22ZYehK2Ode6rjC75En5IqKXeNAzZNDHXU1a3+snj24QZB6adxzU///8NCRvm
	 VnEi6ULhtqgNKH405/V+s87JMc1Fbd/17S0Z71d85x+2hWPQGbUugDOmpT+Fj5e0gxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gw7iYQse;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2F25606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 18:49:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gw7iYQse
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D6491F000DB;
	Wed, 30 Dec 2026 18:49:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798656589;
	bh=Xeh9YlH4u1YGCfxS6YKb+SEGrUrz0mp0xFGTh/Eu2u0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Gw7iYQseBpNKorGrLx/I8K/w3+IHZv4CobrbQ7oUSCKJcsj9YwfdxLiA65GpsTzB1
	 jF9UYuMp7C9bGBu/ugI3aEek7TsMxVuXuSEDLKpdTrMEbAfz8xCzhEx+W1ztQhGQWB
	 81iusyhcq/rs2Uvf4Dr806KqR/dwJubmokNo2qT8ojQIj3ec5RFxuKV/D6vCOCuDPe
	 o6MNkEWBmj3r2jA0GoYMM06qW/PCdX6v2FzFvjdPoEAG2fuTIHN4QVykpvjt3qV8sz
	 Cv+iE69B7wwFIHv4qJMFlRmzONfweAY8rnBajN/eEQHmLl1UIWMBwwdYKZ//1VLRj8
	 ADsPY3dqpvoiA==
Message-ID: <sashiko-outbox-293211@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v9 06/13] mptcp: pm: kernel: use endp added
 before fully estab
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-6-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388@kernel.org>
 <20261230-mptcp-reset-mpj-early-v9-6-1d4dd1835388@kernel.org>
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
Date: Wed, 30 Dec 2026 18:49:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] mptcp: pm: missed endpoint when MPTCP_SYNC_STATE is deferred
  under lock_sock()
- [Low] mptcp: pm: mptcp_pm_nl_too_early() leaves work_pending stuck
  true
--

commit 77dfa0ffa4dc16e3bc17a389cc0de8c2fe44f901
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: use endp added before fully estab

This commit changes mptcp_nl_add_subflow_or_signal_addr() to mark
msk->pm.work_pending via a new mptcp_pm_nl_too_early() helper when an
endpoint is added before a connection is fully established, so the
endpoint is picked up once establishment completes.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 76f07a510dc7f..427c5867df629 100644
> --- a/net/mptcp/pm_kernel.c
> +++ b/net/mptcp/pm_kernel.c
> @@ -1000,6 +1000,20 @@ static bool mptcp_pm_kernel_get_priority(struct mp=
tcp_sock *msk,
>  	return backup;
>  }
> =20
> +/* The endpoints will only be looked at once fully established */
> +static bool mptcp_pm_nl_too_early(struct mptcp_sock *msk)
> +{
> +	bool too_early;
> +
> +	spin_lock_bh(&msk->pm.lock);
> +	too_early =3D !READ_ONCE(msk->fully_established);
> +	if (too_early)
> +		WRITE_ONCE(msk->pm.work_pending, true);
> +	spin_unlock_bh(&msk->pm.lock);
> +
> +	return too_early;
> +}

[Severity: Low]
Can setting msk->pm.work_pending unconditionally here leave it stuck true
for the rest of the connection?

mptcp_pm_nl_add_addr_doit() calls mptcp_nl_add_subflow_or_signal_addr()
even for endpoints with neither MPTCP_PM_ADDR_FLAG_SIGNAL nor
MPTCP_PM_ADDR_FLAG_SUBFLOW (such as a laminar endpoint).  Unlike
mptcp_pm_kernel_init(), mptcp_pm_nl_too_early() sets work_pending anyway.

Once fully established, mptcp_pm_create_subflow_or_signal_addr() leaves
the endpoint's bit set in msk->pm.id_avail_bitmap.  While extra_subflows
is below limit_extra_subflows, mptcp_pm_nl_check_work_pending() still
matches that bit in pernet->id_bitmap and never clears pm->work_pending.

That permanently bypasses the !READ_ONCE(pm->work_pending) fast paths in
mptcp_pm_subflow_established(), mptcp_pm_subflow_check_next(), and
mptcp_pm_add_addr_echoed(), scheduling no-op PM work on later subflow
events.

[ ... ]

> @@ -1010,8 +1024,7 @@ static int mptcp_nl_add_subflow_or_signal_addr(stru=
ct net *net,
>  		struct sock *sk =3D (struct sock *)msk;
>  		struct mptcp_addr_info mpc_addr;
> =20
> -		if (!READ_ONCE(msk->fully_established) ||
> -		    mptcp_pm_is_userspace(msk))
> +		if (mptcp_pm_is_userspace(msk) || __mptcp_check_fallback(msk))
>  			goto next;
> =20
>  		/* if the endp linked to the init sf is re-added with a !=3D ID */
> @@ -1019,11 +1032,15 @@ static int mptcp_nl_add_subflow_or_signal_addr(st=
ruct net *net,
>  		mpc_addr.port =3D 0; /* entries for ID0 don't have a port */
> =20
>  		lock_sock(sk);
> +		if (mptcp_pm_nl_too_early(msk))
> +			goto unlock;
> +
>  		spin_lock_bh(&msk->pm.lock);
>  		if (mptcp_addresses_equal(addr, &mpc_addr, addr->port))
>  			msk->mpc_endpoint_id =3D addr->id;
>  		mptcp_pm_create_subflow_or_signal_addr(msk);
>  		spin_unlock_bh(&msk->pm.lock);
> +unlock:
>  		release_sock(sk);

[Severity: Medium]
Can a newly added endpoint still be missed if MPTCP_SYNC_STATE is deferred
while lock_sock(sk) is held here?

CPU0                                  CPU1 (<softirq>)
mptcp_nl_add_subflow_or_signal_addr()
  lock_sock(sk)
                                      subflow_finish_connect()
                                        mptcp_propagate_state()
                                          set MPTCP_SYNC_STATE
                                          /* sk_state stays TCP_SYN_SENT */
                                      check_fully_established()
                                        msk->fully_established =3D true
                                        mptcp_pm_fully_established()
                                          /* work_pending is false */
                                          set MPTCP_PM_ALREADY_ESTABLISHED
  mptcp_pm_nl_too_early()
    /* fully_established is true */
    return false
  mptcp_pm_create_subflow_or_signal_addr()
    if (!mptcp_is_fully_established(sk))
      return;  <-- sk_state !=3D TCP_ESTABLISHED
  release_sock(sk)
    mptcp_release_cb()
      __mptcp_sync_state(sk, TCP_ESTABLISHED)

Because lock_sock(sk) is now taken while sk_state is TCP_SYN_SENT, an
incoming SYN+ACK defers the TCP_ESTABLISHED transition via
MPTCP_SYNC_STATE.  If the first DSS-ACK or ADD_ADDR arrives before
mptcp_pm_nl_too_early(), msk->fully_established becomes true first.

mptcp_pm_nl_too_early() then returns false, and
mptcp_pm_create_subflow_or_signal_addr() returns early because
mptcp_is_fully_established(sk) checks for TCP_ESTABLISHED.  When
mptcp_release_cb() later applies TCP_ESTABLISHED, PM work is not scheduled.

With MPTCP_PM_ALREADY_ESTABLISHED already set and pm->work_pending false,
the newly added endpoint is never used by this connection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-mptcp-rese=
t-mpj-early-v9-0-1d4dd1835388@kernel.org?part=3D6
