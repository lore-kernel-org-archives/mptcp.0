Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359118;
	b=T3z4bsUkwYLbCWFRqDqt03ZlPvEHpa4kUmLMNf9syoSsv0/VuC9qCzF9tdC20PnRxTKZ
	 1bKi2RdyUDBsr/8anVeOadPgI3ErOc53a7AHOrlgFjrOB7LRVJIat+jX9JBEn+DkL8+KV
	 FcH239t/0iQTauqVHOUDMsXrrEin0FxlrXOHIepQhSpO4WklrLpaYunb65Jf/FPb4R0Re
	 kDTts3/AJP7cDTpl6fXP3YGR5fNZvkX+b9WCRdoiTvOs5ZHF+iwta6BXcisEUrgWVOA7I
	 Dr9V8RUDRdk+DW/JTYA/0qLOXRDr4wuA32zMoVNZbnBdzH3aLQjSAzSNnDyIRvjZWSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359118;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=l8j/CNtanknw+U769dGDY94bAzlX1BYJrSBgW2eZGDc=;
	b=mcSjqJCoVE/7TTAAVex4L70PEXBFigubxfJ5KoAUKxFHdgSsm1cCFwn1bgD7mu6Z8jB8
	 1aAIThxbJP6symbabMlg7NiSLFvBhSBwIqB+ql6n3olA/Y8yNpW+EDUgkycgqtoV4tNXG
	 Rr4FNl0Pq04p4ZjwpIS2zg4qlMNmvrCscdlRLx6PJsXqiGFPwpYZpHU/nG4q1HCxeMq82
	 jxKf2YYRbYn4W/y4eHg4XEAOFAQNMchxhs0RTBkhJjZm5K2zeuD5h3g4I8I5uph5esdvB
	 JAaxLb0s8T/DySZIpcDyiuGm9XxBcOXY9VOvWfEySO0YcqgGRQeSErluuwWcRn99x7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz3SnPgx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A37A606A31D
	for <mptcp@lists.linux.dev>; Tue, 15 Dec 2026 18:25:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jz3SnPgx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8FBD1F00936;
	Tue, 15 Dec 2026 18:25:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359118;
	bh=l8j/CNtanknw+U769dGDY94bAzlX1BYJrSBgW2eZGDc=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Jz3SnPgxIV0yFkB3scz1rGKBck8qkOmEAukfPBPAxHbHB23lqyzliFfT7Yg7NPwVS
	 qRr7oTWcVKLgvibcuandOPJ+Ito28BFw76OErFLCtIJMxv8Rr2xIVSNJEVXWEDfyzm
	 Sa8rwWissEzwhvbPJ0gBZxsA9l8FMntDb9TZmFw/dPq8YqQQ1oqVJ+1TZCbGLvWxfg
	 QWHLw7X9T6GdVHfkav2kJEEjZJRV9zO7h5hIT72MIfQfNZ2v+e1Xm4cuNraZf1k1Pr
	 DhUFqRIq7PPIBHy7XU1YgYujpBi200R/C3C1YVLfbipS8ND79qMtTGbFfCObPcLT2g
	 POaJcYkVOhIXA==
Message-ID: <sashiko-outbox-271230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v3 4/5] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261215-mptcp-reset-mpj-early-v3-4-51bcb67cec7f@kernel.org>
References: <20261215-mptcp-reset-mpj-early-v3-0-51bcb67cec7f@kernel.org>
 <20261215-mptcp-reset-mpj-early-v3-4-51bcb67cec7f@kernel.org>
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
Date: Tue, 15 Dec 2026 18:25:17 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mptcp: skipping !fully_established msk leaves stale PM state on
  OoO ADD_ADDR
- [Low] mptcp: missing smp_mb() before lockless fully_established check
--

commit f3c90877726a670cba38413b7da4d85a3a32ef3e
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This commit skips MPTCP sockets where msk->fully_established is false when
iterating over connections to remove endpoints, flush addresses, or update
endpoint flags in the in-kernel path manager.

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
Can skipping !msk->fully_established here leave stale PM state on msk if an
out-of-order ADD_ADDR was already processed?

On an active client connection after SYN+ACK, msk->remote_key is set while
msk->fully_established is still false.  If an out-of-order segment carrying
OPTION_MPTCP_ADD_ADDR arrives before the first in-sequence segment,
check_fully_established() returns subflow->mp_capable without setting
msk->fully_established, so mptcp_pm_nl_add_addr_received() still runs.  It
calls mptcp_mpc_endpoint_setup() and fill_local_addresses_vec() before
__mptcp_subflow_connect() fails with -ENOTCONN, leaving msk->mpc_endpoint_i=
d,
MPTCP_PM_MPC_ENDPOINT_ACCOUNTED, msk->pm.id_avail_bitmap, and
msk->pm.local_addr_used mutated.

If that endpoint is deleted (or flushed in mptcp_nl_flush_addrs_list(), or
updated in mptcp_pm_nl_set_flags_all()) before the first in-sequence segment
arrives, this patch skips msk.  Once msk later becomes fully established,
mptcp_mpc_endpoint_setup() returns early because
MPTCP_PM_MPC_ENDPOINT_ACCOUNTED is already set, leaving the stale accounting
for the rest of the connection.

Should mptcp_pm_nl_add_addr_received() check mptcp_is_fully_established(sk)
before mutating endpoint accounting?

[ ... ]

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
Is a full memory barrier needed before this lockless
READ_ONCE(msk->fully_established) check?

In mptcp_pm_nl_set_flags(), the entry->flags update is followed only by
spin_unlock_bh(&pernet->lock) (release-only) and mptcp_token_iter_next()
(whose refcount_inc_not_zero() is relaxed).  On weakly ordered architecture=
s,
this load can be reordered before the entry->flags store:

CPU0                                 CPU1
mptcp_pm_nl_set_flags()              __mptcp_subflow_fully_established()
  entry->flags =3D ...                   WRITE_ONCE(msk->fully_established,
  spin_unlock_bh(&pernet->lock)                   true)
  mptcp_pm_nl_set_flags_all()          ...
    READ_ONCE(msk->fully_established)  mptcp_pm_worker()
      -> false  <-- reordered, skips     rcu_read_lock()
                                         reads stale entry->flags

mptcp_pm_nl_del_addr_doit() -> mptcp_nl_remove_subflow_and_signal_addr() has
the same gap because synchronize_rcu() runs only after the loop, so CPU1's =
PM
worker can still consume the deleted endpoint while CPU0 skips msk.  Adding
smp_mb() after spin_unlock_bh(&pernet->lock) (or moving synchronize_rcu()
before mptcp_nl_remove_subflow_and_signal_addr()) would order these accesse=
s.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-mptcp-rese=
t-mpj-early-v3-0-51bcb67cec7f@kernel.org?part=3D4
