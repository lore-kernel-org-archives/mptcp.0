Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798797370;
	b=wGozrD32uxkCtRmh9+BZf5NdU8ex99n8O1RirYPpEtWQpjowvn1MoIB+dj4Z4Ul3et3w
	 6cDWly34rTR2My6aT0fB7ANgBgogoS+CsFB8Pw2x24MSr2EIUqYCPsKWIcDx65G6ogFVH
	 gRGpz2iz6aB6XuGq6BJnWmrvMVzA60KGQ1up7F5rXKlIRzQ+5M8nt+ZNImTJQDMhOqIM+
	 YVe1sa6QzrlMvgI6O2PMT2uZeNCLGOd/Zoca4fKbVwXETj2x66KSP4hL0VcHJ9FgpZpgo
	 jTBR5cWm/cXJxx7E0SmqKU3x1esbJTKgCfz9ey+bZmxe2eqcrxvGB5AKxiLIB9WehlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798797370;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=B02MzMczJCd0yVtHEIDGYKoJdMh6NTqnUW0+fLtVZtA=;
	b=f2JmnGA2yvz+eYwGs79hCp6eil2k7jx0TkHJ/MeA4IyyfgyYCamvmOmsXfhmtJvPJaBZ
	 ZFdIK/ubodiDTCsxauVz8xYTN10nKzTmEoPVO+gZT7MmFvp20TX9MqaO24lXdpS3Kn6df
	 Fu1u7tCA4AaClPhJOTwmYCwoOqnIlfj0f1Fb79yjgD6kwdKtBOMBtJTDwQI9XbQLMZdoO
	 BlwMTJKpURxGKxjhxuuhavf5aHT9INmzOCiu/hCd6wiQ0KqVPM5rXvl0vw8XSiGRBw6Ri
	 hvreuWXsfbOUDgclGV1RkHDtuKC3jr3yc+lJNIFKkAfIWSZhFOwCyD4ZsnbfVfHAfFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI+LNNA6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42B82606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 09:56:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dI+LNNA6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D721F000D3;
	Fri,  1 Jan 2027 09:56:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798797369;
	bh=B02MzMczJCd0yVtHEIDGYKoJdMh6NTqnUW0+fLtVZtA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dI+LNNA6egizC256v/Cgepc41W83T9nJgruzk22/NvdBoxkbLkou/AxPv0LvDjebh
	 emegt+Bb7NtbOUmVj+kWcAFEVGK7uMEdvR62ZNqU/3dvJYCpOBfkeVk0f9k4FWmtaN
	 4z2ZnTrZOI99stxpT/VDPdlfws0w/oexwlugprsVRagvBrgcArCcZuW5vPslep/qAl
	 7ATBZkYYLVkf/jy+hla82OlL6xVImwmBbEMjbndLF6IRzU/U+FvSdVDTHNQBrNKsRq
	 IFZwFJU3C5JEOcQMy15uG65pxFLiLWFB8kmnGN+nkzrjcpyVq3jyrwn/DZt3Sykni1
	 c1Y7aT08XtawA==
Subject: Re: [PATCH mptcp-next v9 09/13] mptcp: no longer fully_established
 after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 01 Jan 2027 09:56:09 +0000
Message-ID: <179879736925.3131.5302116802593694395@kernel.org>
In-Reply-To: <20261230-mptcp-reset-mpj-early-v9-9-1d4dd1835388@kernel.org>
References: <20261230-mptcp-reset-mpj-early-v9-9-1d4dd1835388@kernel.org>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] __mptcp_try_fallback() (net/mptcp/protocol.c:97) now clears
  msk->fully_established, so false means both "not yet fully…
- [Low] At this commit, the description of MPTCP_MIB_JOINREJECTED in
  net/mptcp/mib.h:30 still says "The PM rejected the JOIN request".

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but the patch
  adds a deterministic trigger for it.
- [Low] This problem wasn't introduced by this patch, but chk_join_nr()
  in tools/testing/selftests/net/mptcp/mptcp_join.sh:1690 reads…
- [Low] This problem wasn't introduced by this patch, but the comment on
  mptcp_sock::fallback_lock in net/mptcp/protocol.h:393-396 says the…

--

mptcp: no longer fully_established after a fallback

This commit clears msk->fully_established in __mptcp_try_fallback(), so that
the PM and MP_JOIN paths can bail out early after a fallback. The userspace PM
now gets -ENOTCONN when creating a subflow on such a connection, and pending
MP_JOINs are rejected with a dedicated counter. Related comments are updated.

> diff --git a/net/mptcp/mib.h b/net/mptcp/mib.h
> index 34a065b9e8dd7..756bbf11b7cb0 100644
> --- a/net/mptcp/mib.h
> +++ b/net/mptcp/mib.h
> @@ -28,7 +28,7 @@ enum linux_mptcp_mib_field {
>  	MPTCP_MIB_MPJOINACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in ACK */
>  	MPTCP_MIB_MPJOINACKNOCTX,	/* MP_RST: no subflow context on ACK */
>  	MPTCP_MIB_JOINREJECTED,		/* The PM rejected the JOIN request */

[Severity: Low]
This isn't a runtime bug, but should the description of
MPTCP_MIB_JOINREJECTED in net/mptcp/mib.h be updated here as well?

After this patch, mptcp_can_accept_new_subflow() also returns false because
of a fallback, before looking at any PM state:

net/mptcp/subflow.c:mptcp_can_accept_new_subflow() {
	return mptcp_is_fully_established((void *)msk) &&
    ...
}

When the third ACK of an MP_JOIN is received after a fallback,
subflow_syn_recv_sock() then increments this counter with no PM decision
involved:

net/mptcp/subflow.c:subflow_syn_recv_sock() {
    ...
	if (!mptcp_can_accept_new_subflow(owner)) {
		SUBFLOW_REQ_INC_STATS(req, MPTCP_MIB_JOINREJECTED);
    ...
}

This is resolved later in the series by "mptcp: reject MP_JOIN earlier",
which changes the description to "JOIN rejected after the SYN/ACK".

> -	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */
> +	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* RST: JOIN on not-fully-established msk, or after a fallback */

[ ... ]

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index af757fec53a27..fcc124c22a862 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
>  		return false;
>  	}
>  
> +	WRITE_ONCE(msk->fully_established, false);

[Severity: Low]
Can this leave MPTCP_PM_ADD_ADDR_RECEIVED set in pm->status after a fallback?

With this write in __mptcp_try_fallback(), a false value now means either "not
yet fully established" or "fell back, and not expected to be again". The
kernel PM worker still only handles the first meaning:

net/mptcp/pm_kernel.c:__mptcp_pm_kernel_worker() {
    ...
	if (READ_ONCE(msk->fully_established)) {
		pm->status &= ~BIT(MPTCP_PM_ADD_ADDR_RECEIVED);
		mptcp_pm_nl_add_addr_received(msk);
	} else {
		/* No subflows possible yet: once fully established */
		WRITE_ONCE(pm->work_pending, true);
	}
    ...
}

Consider an ADD_ADDR queued by mptcp_pm_add_addr_received() on a fully
established msk, followed by a fallback before mptcp_worker() runs, e.g.
because the application owns the msk socket lock. The worker would then take
the else branch, keep the bit set and set work_pending.

The event it waits for is not expected to happen, because
mptcp_incoming_options() returns early on __mptcp_check_fallback(), before
calling check_fully_established().

The bit would then stay set until the msk is destroyed or disconnected. Each
later mptcp_pm_worker() run would pass the MPTCP_PM_WORK_MASK check and take
pm.lock for nothing.

The last patch of the series, "mptcp: pm: kernel: skip not fully established
msk", adds a fallback check in mptcp_pm_nl_lock_sock(), but that doesn't cover
this worker.

Could the worker drop the pending ADD_ADDR when __mptcp_check_fallback(msk) is
true, or could the comment at least mention the fallback case?

>  	msk->allow_subflows = false;

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should the
comment on fallback_lock in struct mptcp_sock refer to allow_subflows?

net/mptcp/protocol.h:
	spinlock_t	fallback_lock;	/* protects fallback,
					 * allow_infinite_fallback and
					 * allow_join
					 */

There is no allow_join field in struct mptcp_sock. The field written under
this lock in __mptcp_try_fallback(), and checked under it in
mptcp_finish_join(), is allow_subflows.

>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
> @@ -4360,7 +4361,7 @@ bool mptcp_finish_join(struct sock *ssk)
>  
>  	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
>  
> -	/* mptcp socket already closing? */
> +	/* mptcp socket already closing, or after a fallback? */
>  	if (!mptcp_is_fully_established(parent)) {
>  		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but would the
selftests notice an unexpected increment of this counter on the client side?

chk_join_nr() only reads it in ns1, and its comment says that it fires on the
server:

tools/testing/selftests/net/mptcp/mptcp_join.sh:chk_join_nr() {
    ...
	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.
    ...
	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinNotEstablished")
    ...
}

The counter is only incremented here in mptcp_finish_join(), which the active
side calls directly when processing the SYN/ACK:

subflow_finish_connect()
   mptcp_finish_join()
      MPTCP_INC_STATS(..., MPTCP_MIB_MPJOINNOTESTABLISHED)

The passive side first checks the same condition in
mptcp_can_accept_new_subflow(), and counts it as MPJoinRejected instead.

If the client in ns2 initiates an MP_JOIN and the msk falls back before the
SYN/ACK is processed, the increment would be in ns2 and go unnoticed. No
subtest sets join_not_established to a non-zero value either.

Could this counter also be checked in ns2, and the comment adapted?

>  		subflow->reset_reason = MPTCP_RST_EMPTCP;
> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0313bf7afa7ea..5200f2f90e14a 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1749,7 +1749,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
>  	u32 remote_token;
>  	int addrlen;
>  
> -	/* The userspace PM sent the request too early? */
> +	/* Too early, e.g. from the userspace PM, or after a fallback? */
>  	if (!mptcp_is_fully_established(sk))
>  		goto err_out;

[Severity: Medium]
This is a pre-existing issue, not introduced by this patch, but the patch adds
a deterministic way to trigger it: can the userspace PM lose a known local
address entry when __mptcp_subflow_connect() returns -ENOTCONN here after a
fallback?

mptcp_pm_nl_subflow_create_doit() deletes the local address on any connect
error:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	err = __mptcp_subflow_connect(sk, &local, &addr_r);
	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		spin_lock_bh(&msk->pm.lock);
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		spin_unlock_bh(&msk->pm.lock);
	}
    ...
}

It does so even when mptcp_userspace_pm_append_new_local_addr() only matched
an existing entry, and didn't allocate a new one:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
    ...
	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}
    ...
}

For example, on a connection managed by a userspace PM daemon:

  - MPTCP_PM_CMD_ANNOUNCE for address A with id N allocates the entry
  - the msk falls back, and fully_established is cleared
  - MPTCP_PM_CMD_SUBFLOW_CREATE with the same address and id matches that
    entry
  - __mptcp_subflow_connect() returns -ENOTCONN
  - the entry from the first step is unlinked and freed, and local_addr_used
    is decremented

The address is then missing from the userspace PM address queries, and a later
MPTCP_PM_CMD_REMOVE for this id fails with "address with id N not found".

Before this patch, the connect step would normally send a SYN and return 0, so
the entry was kept. The same deletion was already reachable with other connect
errors, such as a bind failure.

The v8 notes mention a fix in another series, "mptcp: pm: userspace: keep
known addr on connect error". The code is unchanged at the end of this series.

Should the error path only delete an entry created by the same request?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-reset-mpj-early-v9-0-1d4dd1835388%40kernel.org
