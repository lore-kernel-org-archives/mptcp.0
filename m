Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798158460;
	b=J8WANsfW9dXl3X+6EwR7yTzw0q1PRM9+XWj0QKO7o5TVcjHvgnGdbJD6bO+iJ6Lk3wU3
	 o5+kEKKEIKQOBRlwbidPvttdC5o+YYoxIjB+7jSpfSZkjsaARUAbhX7750f7uBi1kOLrp
	 ZDs5wxn86opFssqVgx5CDbdGgCT7mdjLHA9JAem4J8hS/uqlfNWDqAs0RgGzqQq6Dg0FA
	 6CwA3YNls7T+o7FxvogWmukeEvwoDx/XLRsEVFasKep6yuHQjeBjSzvAuGBWMui0LRk0U
	 UDgIcZ+KJichi0j1+ss1S8XzC3xzX93hYfS3llZgZyVgYO1FDbt0OeTIPNrkjJwWsVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798158460;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=efa+UlvsFm4Oo6VC+IFNqqDPvGA+17UeCmWjfQgvymw=;
	b=uiJyTM6gWLUVf+bjVNY1pDj1Mq2RPPVRMHu2RChn00cA7+cy1cskKPkUXM1ewfJyU4Eg
	 w7O1frN2hodsfILEXMe3uCBTMyonLaznJYIM6iv9gHKg8TLKOzg+J+AC0S75jV/mmJdbG
	 pJMRlN6s6SaCYzUNVf2YqHnoQsPtLTMz88NTCiWIfwot8B1KoCeXxwrQrkKc0qRi5M4bu
	 5Q9RD7yIQKFrK4unnCA8fhkthvXsBQWemWrtqMm2fSjVRT8PtqevDE8ti1BeT3bR9MZmA
	 D7HiHl4q5RXTp3gIys1/Nj123zho+Qi+2pzwclq0fRE+bT1xf5vgskJWYYcXXvoM51g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCb6ePg8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1F91606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 00:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCb6ePg8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91CA71F000D9;
	Fri, 25 Dec 2026 00:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798158459;
	bh=efa+UlvsFm4Oo6VC+IFNqqDPvGA+17UeCmWjfQgvymw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=MCb6ePg8gMHkCOWOZk83Z/iPnzNKs5g1VxBvcc911VvQ0fNX6Lyl5/tRMfWiMSD/J
	 jpDXRgxnKapPiui+420/CdS+E1TJNZuADtvHdSZIWn3QTCA2DUCSFKfrNg4oZN1bdF
	 q1bTMoeTSh7T+azA46Ov5KSwEDooxYC97Ki4o0gNgUP1ynHhm9oYqO9b/0T6CkFLc8
	 CWnAc0GZksgj89c/cbGTpTbt2fd+ISfK7i1UDSTjgz+WyMsO1tXR7UBNxdtkOCdFxa
	 +eDki1QD1IYVt3DQiHOE7WMsMuolT/UvzPmwVQlDpG9wcHdpHjo+8owSkWM4KgxWby
	 WNuATeTWMMjEQ==
Subject: Re: [PATCH mptcp-next v7 3/9] mptcp: no longer fully_established
 after a fallback
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, chenguang.zhao@linux.dev, gang.yan@linux.dev,
 kuba@kernel.org
Date: Fri, 25 Dec 2026 00:27:39 +0000
Message-ID: <179815845916.3131.17179390374528073140@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-3-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-3-b2675bf64324@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] After a fallback, a userspace PM SUBFLOW_CREATE request that
  reuses an already registered local address (same address, port and ID)…
- [Low] The comment in mptcp_pm_nl_add_addr_received() says 'Not fully
  established: endpoints checked later, once it is'.
- [Low] The description of MPTCP_MIB_MPJOINNOTESTABLISHED in mib.h,
  'MP_RST: JOIN on not-fully-established msk', does not match the after-…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but chk_join_nr()
  in mptcp_join.sh reads MPTcpExtMPJoinNotEstablished only from ns1 (the…

--

mptcp: no longer fully_established after a fallback

This commit clears msk->fully_established when a fallback is done, mainly to
bail out early in the PM and when handling an MP_JOIN. After a fallback, the
userspace PM now gets -ENOTCONN when creating a subflow, and MP_JOIN subflows
still being established are rejected with a counter.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index abaacbfbf07ca..3175cdf9b3ae2 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
>  		return false;
>  	}
>  
> +	WRITE_ONCE(msk->fully_established, false);

[Severity: Low]
This isn't a functional bug, but should the comment in
mptcp_pm_nl_add_addr_received() mention the fallback case too?

net/mptcp/pm_kernel.c:mptcp_pm_nl_add_addr_received() {
    ...
	/* Not fully established: endpoints checked later, once it is */
	if (!READ_ONCE(msk->fully_established)) {
		WRITE_ONCE(msk->pm.work_pending, true);
		return;
	}
    ...
}

If a fallback happens after an ADD_ADDR has been queued, but before the
worker runs, this branch is now reached with fully_established set to false
by __mptcp_try_fallback().

mptcp_incoming_options() then returns early because of MPTCP_FALLBACK_DONE,
before check_fully_established(). Apart from the unlikely race mentioned in
the v6 notes, the endpoints are not checked later, and setting
pm.work_pending has no purpose.

The equivalent comments in mptcp_finish_join() and __mptcp_subflow_connect()
were updated by this patch. The v6 notes say this one is now updated in patch
1, but at the end of the series it still only describes the too early case.

>  	msk->allow_subflows = false;
>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
> @@ -4327,7 +4328,7 @@ bool mptcp_finish_join(struct sock *ssk)
>  
>  	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
>  
> -	/* mptcp socket already closing? */
> +	/* mptcp socket already closing, or after a fallback? */
>  	if (!mptcp_is_fully_established(parent)) {
>  		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
>  		subflow->reset_reason = MPTCP_RST_EMPTCP;

[Severity: Low]
This isn't a functional bug, but is the description of this counter in
net/mptcp/mib.h still accurate for the after-fallback case?

	MPTCP_MIB_MPJOINNOTESTABLISHED,	/* MP_RST: JOIN on not-fully-established msk */

When a client-side MP_JOIN receives its SYN/ACK after a fallback,
subflow_finish_connect()->mptcp_finish_join() now increments this counter, and
the subflow is reset.

The RST carries no MP_RST option, and MPRstTx is not incremented, because
mptcp_established_options() returns before reaching the TCPHDR_RST block:

net/mptcp/options.c:mptcp_established_options() {
    ...
	if (unlikely(__mptcp_check_fallback(msk) &&
		     !mptcp_check_infinite_map(skb) &&
		     (skb || !subflow->send_infinite_map)))
		return 0;
    ...
}

Could the description mention the fallback case?

MPTCP_MIB_JOINREJECTED ("The PM rejected the JOIN request") has a similar
mismatch, because mptcp_can_accept_new_subflow() now also returns false after
a fallback. That one is resolved later in the series by "mptcp: reject MP_JOIN
earlier", which rewords the description.

[Severity: Low]
This isn't a bug introduced by this patch, but could chk_join_nr() in
tools/testing/selftests/net/mptcp/mptcp_join.sh also check this counter on the
client side?

The commit message says that MPJoinNotEstablished moves on the active side
after a fallback, via subflow_finish_connect()->mptcp_finish_join(). The
selftest only reads it in ns1, the server, and its comment describes it as a
server-side counter:

	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.
	...
	count=$(mptcp_lib_get_counter ${ns1} "MPTcpExtMPJoinNotEstablished")

An unexpected increment in ns2 would go unnoticed, and the new active-side
rejection is not covered.

Would it make sense to check the counter in ns2 as well, and to correct the
comment?

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..08b428f9c9021 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
>  	u32 remote_token;
>  	int addrlen;
>  
> -	/* The userspace PM sent the request too early? */
> +	/* Too early, e.g. from the userspace PM, or after a fallback? */
>  	if (!mptcp_is_fully_established(sk))
>  		goto err_out;

[Severity: Medium]
Can this new -ENOTCONN after a fallback cause the userspace PM to lose a local
address that was registered by an earlier request?

If the PM daemon has already announced a local address, and then asks for a
new subflow with the same address, port and ID,
mptcp_userspace_pm_append_new_local_addr() inserts nothing and returns the
existing ID:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_append_new_local_addr() {
    ...
	} else if (addr_match && id_match) {
		ret = entry->addr.id;
	}
    ...
}

After a fallback, __mptcp_subflow_connect() now fails right away, and the
error path deletes the matching entry without checking if this request added
it:

net/mptcp/pm_userspace.c:mptcp_pm_nl_subflow_create_doit() {
    ...
	err = __mptcp_subflow_connect(sk, &local, &addr_r);
	release_sock(sk);

	if (err) {
		GENL_SET_ERR_MSG_FMT(info, "connect error: %d", err);

		spin_lock_bh(&msk->pm.lock);
		mptcp_userspace_pm_delete_local_addr(msk, &entry);
		spin_unlock_bh(&msk->pm.lock);
	}
    ...
}

The previously announced address is then missing from dumps, later remove or
get requests for that ID fail with -EINVAL, and pm.local_addr_used is
decremented for an address this request did not add.

The unconditional delete already existed for other connect errors. Before this
patch, fully_established stayed true after a fallback, so a non-blocking
connect in progress was reported as a success and the entry was kept, even if
the MP_JOIN failed later. Now the delete happens each time such a request is
sent after a fallback.

The commit message mentions the new -ENOTCONN, but not this effect, and this
part of pm_userspace.c is unchanged at the end of the series.

Could the request be rejected before touching the PM address list, or the
entry only be deleted if this request inserted it?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324%40kernel.org
