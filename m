Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765890;
	b=iAFH8OmU3GIlfYswprdzu06NmsNmruY/ez8TYj3NWVRBhLm3CKo56y++XbBekzXdV0GJ
	 jj9ELtK3Xu59siD1qtzUHRTDZrWMfOfAPmAErqHp1znMVJhgaYMOTuqGPG0Xin74y8ACY
	 5PqCraSqk3KwSlD88YVIW7O7h1CgPHwUUocgwastib1ywVbow9daNQKBtbIjriXtN1Hrm
	 8RTskEQoyr0okPk8NJVWYgCfeNETFYwLZgoPH9g4jxfTmU/ELSUKhYNGNOjp5jRHtqSJI
	 1IDM1n0KQoLALQj+kczyGhldVyS6rQ99V5L8I+7E7BLD90tO8V+24jajanl0O9p2LeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765890;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=idTE7Tt+WFsJ1hwv2OGAN84Gfemn4B3Q1supoUMH7HA=;
	b=A4Kvo26uywQ/YaEG9i3yGp4j5Hk+leivmPjdFmEMGaRf6LiAUgT+cDumi+8tQJJ0fuM3
	 yto52WSpBW1WtHC9AB3Ci3NB6xq2Ba//CaU9JuTjNgIFD13jkUswzyDE0G3B7zR4Z7kL+
	 xvxszW8O0vYn1iatgW28UR+YIQbU+WY3irgpY7CrHUn3bbS++ez848WZf5NT3bzS2OZ9V
	 9R1touBJWjLnpyqG0KVFC4Ss13bmQJEVFuDOQyiWK+jw2OZyIUBCC3rasn6lF53HBdr0/
	 /q9jNBF9XnrSzMUyTwDpepTJs2Hc0svJxp8z2J9iDJoeJC/NsmFWNwk0q1MR3S142aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbwaWuU1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F460606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:24:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JbwaWuU1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 035171F000D9;
	Sun, 20 Dec 2026 11:24:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765890;
	bh=idTE7Tt+WFsJ1hwv2OGAN84Gfemn4B3Q1supoUMH7HA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=JbwaWuU1FDVxg/MHfq/9VpUVOE3iaLQlnxGnhoEgpRMhjG9VHyP8aBT2d82fjDP6Y
	 GKIc9rJTin+V3V6FWOgzW80EEeMNEd/WnT3SmFx5hQkGRA5IXqPA12/lLbu3tVJxD4
	 3gsAw+HF9qSocYI00j2VjRRCs3GcfmAwVNYnhk76j/2P0TrsxlDYClQtL7eZuQmyGE
	 o/uR140CPAif3X+L+kSGmgUI/5ADpKOmB82NMTAacx3K+PJcnvIiLkuhzofUEmjOn9
	 IXjDRayJ8aZ9dZ+RMmusRm4CHfxgdyiEC9Inq8HbT5dXc/lmeVP/cz6i9z0qjZTNV4
	 y68hfFhHplg7A==
Message-ID: <sashiko-outbox-280309@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v5 6/7] mptcp: pm: kernel: skip not fully
 established msk
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-6-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
 <20261220-mptcp-reset-mpj-early-v5-6-cfe29618da22@kernel.org>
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
Date: Sun, 20 Dec 2026 11:24:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: unlocked fully_established checks not re-checked under
  lock_sock()
- [Low] mptcp: skipping fallen-back msk leaves ADD_ADDR timers active on
  del/flush
- [Low] mptcp: missing StoreLoad barrier before lockless
  fully_established check
--

commit 0bab2917c450c020368256692f2eef6ba86f40c1
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: pm: kernel: skip not fully established msk

This commit adds a READ_ONCE(msk->fully_established) check to four in-kernel
PM netlink loops so that endpoint removals, flushes, and flag updates skip
MPTCP sockets that are not yet fully established or have fallen back to TCP.

> diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
> index 95810e835b6fb..6fd645785d5c5 100644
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
active ADD_ADDR retransmission timers firing until TCP_CLOSE?

When a connection falls back to TCP after announcing a SIGNAL endpoint,
__mptcp_try_fallback() clears msk->fully_established without cancelling
anno_list timers.  Deleting or flushing the endpoint now skips the socket
instead of calling mptcp_pm_announced_remove().

Because mptcp_established_options() returns 0 early after fallback,
MPTCP_ADD_ADDR_SIGNAL is never cleared once set.  mptcp_pm_add_addr_timer()
does not check for fallback, so it sees mptcp_pm_should_add_signal_addr(msk)
true and re-arms itself indefinitely, taking bh_lock_sock(sk) and walking
msk->conn_list every RTO until the socket closes.

> @@ -1158,7 +1159,9 @@ static int mptcp_nl_remove_id_zero_address(struct n=
et *net,
>  		struct mptcp_addr_info anno_addr;
>  		bool announced;
> =20
> -		if (list_empty(&msk->conn_list) || mptcp_pm_is_userspace(msk))
> +		if (list_empty(&msk->conn_list) ||
> +		    !READ_ONCE(msk->fully_established) ||
> +		    mptcp_pm_is_userspace(msk))
>  			goto next;
> =20
>  		mptcp_local_address((struct sock_common *)msk, &msk_local);

[Severity: Medium]
Can msk->fully_established and msk_local go stale between these unlocked
checks and lock_sock(sk)?

CPU0                                    CPU1
mptcp_nl_remove_id_zero_address()
  READ_ONCE(msk->fully_established) -> true
  mptcp_local_address(msk, &msk_local)
                                        lock_sock(sk)
                                        mptcp_disconnect()
                                          WRITE_ONCE(msk->fully_established,
                                                     false)
                                          mptcp_pm_data_reset(msk)
                                        release_sock(sk)
  lock_sock(sk)
  mptcp_pm_remove_addr(msk, &list)      <-- sets MPTCP_RM_ADDR_SIGNAL
  mptcp_pm_rm_subflow(msk, &list)

If the socket stays disconnected, mptcp_pm_remove_addr() leaves
MPTCP_RM_ADDR_SIGNAL and rm_list_tx dirty because no active subflow can send
it, causing a later connect() reusing the socket to send a spurious
RM_ADDR(id=3D0).  If CPU1 calls mptcp_connect() before CPU0 acquires
lock_sock(sk), mptcp_pm_rm_subflow() tears down the new, not-yet-established
connection using the stale msk_local.

The other three loops (mptcp_nl_remove_subflow_and_signal_addr(),
mptcp_nl_flush_addrs_list(), and mptcp_pm_nl_set_flags_all()) also omit
re-checking msk->fully_established after lock_sock(sk), allowing races with
mptcp_disconnect() or __mptcp_try_fallback().  Re-checking
READ_ONCE(msk->fully_established) (and reading msk_local here) under
lock_sock(sk) would close the disconnect/reconnect window without adding a
lock.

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
Is a StoreLoad barrier missing between updating entry->flags or
pernet->endp_list and the lockless READ_ONCE(msk->fully_established) here
and in mptcp_nl_remove_subflow_and_signal_addr()?

CPU0                                    CPU1
mptcp_pm_nl_set_flags()                 __mptcp_subflow_fully_established()
  entry->flags =3D ...                      WRITE_ONCE(msk->fully_establish=
ed,
  spin_unlock_bh(&pernet->lock)                      true)
  mptcp_pm_nl_set_flags_all()             schedule_work(&msk->work)
    READ_ONCE(msk->fully_established)     mptcp_worker()
      -> false (reordered)                  rcu_read_lock()
    goto next  <-- skips msk                reads stale entry->flags

spin_unlock_bh(&pernet->lock) has release-only semantics and
refcount_inc_not_zero() in mptcp_token_iter_next() is relaxed, so on weakly
ordered architectures READ_ONCE(msk->fully_established) can reorder ahead of
the entry->flags store (or list_del_rcu(&entry->list) in
mptcp_pm_nl_del_addr_doit()).

CPU0 can then skip the socket while mptcp_worker() still reads the old flags
or deleted endpoint entry, leaving stale PM state (mpc_endpoint_id,
id_avail_bitmap, or active subflows for a deleted endpoint) or a missed flag
update.  Adding smp_mb() after spin_unlock_bh(&pernet->lock) in
mptcp_pm_nl_set_flags() and mptcp_pm_nl_del_addr_doit() (or moving the
existing synchronize_rcu() ahead of
mptcp_nl_remove_subflow_and_signal_addr(), matching
mptcp_pm_nl_flush_addrs_doit()) would enforce the ordering without extra
locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mptcp-rese=
t-mpj-early-v5-0-cfe29618da22@kernel.org?part=3D6
