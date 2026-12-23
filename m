Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024858;
	b=cS1clHdJsZZwVfejiVdH+WL6rNd8F8eeoFDP356OImh42JbGRQ5JSKiBDXI0Q0U10j2i
	 FhoFBy9LFCbFMo5m7jpsQkGdyjUDXcgaZz+DKpt/ob/KC4FJX7z7UsNPGzCzwhmtKxyMP
	 zQqmwp6nlRzdSNSd1jZaGIet4Hj1osKHkYKfTWYm9M71ZKMpuq5UCMgj6bQX9BLXyRGHz
	 iPXAc33FIJVx6MUhqo9lyIm5hJAETaNwTQ17aYeet+0vb8lGoi6t4MT5kwjuVItkf3TUV
	 zWTUgzqFBnu8/isGjC7DNiyhlXxArcQZJnxW6lM3M3zga2cpMp4uufWnZuxJkHemD3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024858;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gwkj9Etowu65VV2+rYOuYb6ut6r+rhCi5gs0L4DAik0=;
	b=PI0lhdHKjIA5AgHW7/CAIxOFBWQAv3qn2Ddfo/gL+im/btTh9eRYNlELUxZVxpHI6OSN
	 pVbOjWHg7MPNbTDnOFv/zBV4O6LM2b6bXzXkQjfyEDLUBCZIGgABk+6YhDcw/8jcVDOU4
	 cFbNuWfpRhKu0IotQRGuCLIuYlaiPI6uA0puLsFzNl20BihdUo/meHjZhN9XKlLoOFAGt
	 yZZYNJdYN5zZZmo6uFSJOkMLn2ug3s0vQURu9W98GJGVtu/iWWxF66PlvE2zcYnB/iSqe
	 sv6glzLHmePBH0WmAfESzLjHdsdY/+s5vfC/IfLM0nTAA4tAPBX5jUdR5yEu24Wkbow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJHIVOnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F66C606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UJHIVOnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCCB41F000D9;
	Wed, 23 Dec 2026 11:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798024857;
	bh=gwkj9Etowu65VV2+rYOuYb6ut6r+rhCi5gs0L4DAik0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UJHIVOnDSs7cuqvQ11neQgMFj8qr2YtBB7fOVUtuxhypD5P0GksRjqQQkQtDRbYI9
	 7fZTjF6rpTYbh0BwNhoPcAkmOc8NY7qnxgaaDoHHijX0d3DSwhPYXryx7CFfQyNOuj
	 AWOWkT55I18QgZ9qhGi0yzf4ROhcom1A9Y+VurK4I8JRG9JlFptQPww2G0V7klYX1d
	 /121ArJU5uzcCD1miGihm1gK5AKBg/gDXnexyQJ5RZfyobQcsIkJHyDGomzQqCm0y3
	 J0lXXjJ7gJoHr0d9q2W6MpVoMLuapi1IuzwfcNpYjBcy3drniQu+LZYWY3NJkYcV67
	 BvN5KUK0ttkSg==
Message-ID: <sashiko-outbox-285971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v7 7/9] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-7-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
 <20261223-mptcp-reset-mpj-early-v7-7-b2675bf64324@kernel.org>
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
Date: Wed, 23 Dec 2026 11:20:57 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established read
- [Low] mptcp: skipping non-fully-established msk drops BACKUP MP_PRIO
  updates
--

commit 76503c1877aeca66cbbb5118f95fbbeb1966207b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This commit skips MPTCP connections that are not fully established when
removing endpoints, flushing endpoints, or updating endpoint flags in the
in-kernel path manager.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 939225eb8aed2..3c8659043415e 100644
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
Can this lockless READ_ONCE(msk->fully_established) reorder ahead of the
preceding endpoint update on weakly ordered architectures?

spin_unlock_bh(&pernet->lock) is release-only and mptcp_token_iter_next()
uses acquire-only refcount_inc_not_zero_acquire(), giving no StoreLoad
ordering after list_del_rcu(&entry->list).  mptcp_pm_nl_del_addr_doit()
calls synchronize_rcu() only after this scan:

CPU0                                    CPU1
mptcp_pm_nl_del_addr_doit()             __mptcp_subflow_fully_established()
  list_del_rcu(&entry->list)              WRITE_ONCE(msk->fully_established,
  spin_unlock_bh(&pernet->lock)                      true)
  mptcp_nl_remove_subflow_...()           ...
    mptcp_token_iter_next()               mptcp_worker()
    READ_ONCE(msk->fully_established)       rcu_read_lock()
      =3D=3D false  <-- skips msk               reads deleted entry
  synchronize_rcu()

The connection is then left with stale PM state referencing the deleted
endpoint, such as msk->mpc_endpoint_id or a cleared bit in
id_avail_bitmap.  mptcp_pm_nl_set_flags() -> mptcp_pm_nl_set_flags_all()
has the same ordering gap and can drop a backup or fullmesh update.

Moving synchronize_rcu() before mptcp_nl_remove_subflow_and_signal_addr()
(as in mptcp_pm_nl_flush_addrs_doit()), or adding smp_mb() after
spin_unlock_bh(&pernet->lock) in both callers, would enforce the ordering.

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
Can skipping non-fully-established sockets here permanently drop a backup
flag update (MP_PRIO) for an already TCP-established connection?

When no signal endpoints exist and either no subflow endpoints exist or
limit_extra_subflows is 0 (for example, a plain or laminar endpoint on the
initial address), mptcp_pm_kernel_init() leaves pm->work_pending false.

If MPTCP_PM_CMD_SET_FLAGS toggles MPTCP_PM_ADDR_FLAG_BACKUP after the TCP
handshake but before msk->fully_established is set, this check skips the
socket.  When the connection later becomes fully established,
mptcp_pm_fully_established() sees !pm->work_pending and skips the worker.

Previously, mptcp_pm_mp_prio_send_ack() queued subflow->send_mp_prio,
which mptcp_established_options_mp_prio() held until MPC completed and
then emitted.  With this regression, the backup update is lost unless the
flag is toggled off and back on.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223-mptcp-rese=
t-mpj-early-v7-0-b2675bf64324@kernel.org?part=3D7
