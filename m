Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134479;
	b=hfmJXVEnhF8NjnpcOmC4wOxoJ62WwSGt9FF8yeZsVN5V4j0599Qwbqyzx0KdGJnN0pI4
	 W0OYNODA2S8bbyimCfY8JGCytCxITMgO40K4K0QeqP5XtNdeBWwnYriMDfL7xqDs7M7DR
	 BwQl8D9vqP8uTf1Yo9YUytkPWfhHFxK1VYIf9gQkfHxdtnK7jt3XZw2NDQOXo1zGrLPxZ
	 FFCZbD3sl0MmM0948rO/WYTOXwG+BHtItGzl72x+czP1d8mcmhL+oGc3DvsDPPVgmEOGb
	 Sbw6zi03cdJgRk+AZDgqvrJLK6p3R1ubduwysf0RZTG89a482lcI3mkbWVd8Tex/P8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134479;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=M+uyGlwUy8IkQ0ScaTRnI+wiyLRjKzrB1CAE37/BsiU=;
	b=mxUX3C0QRUjWqPg23U2NiCtU79rOYeKGqYYd4IW/BDWuuxJwULBDa1jECoaPzL6NBThq
	 qr6eCzhO0ejvw8bXHH8Fms42G4b82lmj7uWrRE96y6Bb0z/15w52uFTL9xvJpKotdjxz/
	 U1GY8Y+4VFL5uo4qm7a/yD0E1OvLc0dJmtm97BFKsMagwIMkXgq8IWVfQ38b+Uhljd1Y6
	 LxBLqsXcCaejkCDFEeupkdCJOv1InkyhJniRBu/dxOWKVbO2ZcaCC4qU1h8AaW70kGUhz
	 M91LUy1bl9QbjMikxATh2AxxLLN5nUX+dR3psOeDrflr4VrsJP+OVQCLuMQAJ+zFH6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc9WOaUx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E4B4606A31A;
	Thu, 24 Dec 2026 17:47:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nc9WOaUx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA77C1F000DE;
	Thu, 24 Dec 2026 17:47:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134479;
	bh=M+uyGlwUy8IkQ0ScaTRnI+wiyLRjKzrB1CAE37/BsiU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nc9WOaUxpyDQh4uzwLf+T1bT/27/jixF4KL1CMQPL8kt7dVFhDv5QWSjfKjnptya4
	 R/yvuJf8nwe4S+MeU7PgBHFA5KIDQ9n4YHY/pnxSK8xRNq0+cu/mTwFqfxEiNAFv/t
	 QOPaQsSck0iswD5GUERdTNhZtjKfFbSbXNvtpdL1fme/goYDc9Iz3wp/j4q0Yd8f6i
	 ZCIb4ljoNwWUEeZkRpvxFdF6tL0rf6nLEASNxfZFHCIz1JWSZ0UnQbZtE2aFpA7zzL
	 t9i3ASF05mFYEblkh0d79qDK0khmEEp89rTlurXJVTy7yqei5vhZf/6e0/4EV7POeZ
	 STaomrLTIxrEg==
Subject: Re: [PATCH net v6 3/4] mptcp: verify the token slot in
 mptcp_token_iter_next()
From: netdev-bot+sashiko@kernel.org
To: 2122295973@qq.com
Cc: matttbe@kernel.org, mptcp@lists.linux.dev, netdev@vger.kernel.org,
 martineau@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 17:47:58 +0000
Message-ID: <179813447846.179043.15262070573252414242@kernel.org>
In-Reply-To: <tencent_8C614F1B48675FECE94C65D21742F6C8C408@qq.com>
References: <tencent_8C614F1B48675FECE94C65D21742F6C8C408@qq.com>
X-sashiko-severity: High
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

Critical: 0 · High: 1 · Medium: 2 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new token check in mptcp_token_iter_next() does not
  guarantee that msk->pm initialisation is visible to the reader, so the…
- [Medium] The commit message describes a failure that the code being
  patched no longer has in the form described.
- [Medium] When the new check in mptcp_token_iter_next() finds that a
  socket's token no longer maps to `slot`, it does `continue`.

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the kernel-doc
  for mptcp_token_iter_next() describes @s_num as the "start number…

--

mptcp: verify the token slot in mptcp_token_iter_next()

This commit makes mptcp_token_iter_next() re-read the msk token after taking
the socket reference. The socket is dropped if the token is zero or no longer
maps to the slot being walked.

> The iterator takes a reference on a socket found on the chain of the slot
> it is walking and then only re-checks net_eq().  A socket that was freed
> and whose memory has been reused by a new msk in the same network
> namespace can pass that check, and the callers in pm_kernel.c and
> mptcp_diag then use mptcp_pm state that has not been initialised yet.

[Severity: Medium]
Does this description still match the code being patched?

The preceding patch in this series, 07eb0769cde5 ("mptcp: drop sockets that
are not on the token chain after the reference"), already added this test to
the same condition in net/mptcp/token.c:mptcp_token_iter_next():

    if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
        !net_eq(sock_net(sk), net)) {

so the iterator no longer "only re-checks net_eq()".

An msk that is still being built has a NULL pprev until mptcp_token_accept()
or mptcp_token_new_connect() hashes it. __mptcp_init_sock() calls
mptcp_pm_data_init() before either of those, so in program order the existing
check already rejects an msk with uninitialised pm state.

What the token test additionally filters appears to be an initialised msk of
the same netns that is now hashed on a different slot. The changelog doesn't
mention that case or say why returning such a socket is harmful.

Could the changelog be rewritten around the slot-migration case and its actual
impact, or could this change be folded into the preceding patch?

> diff --git a/net/mptcp/token.c b/net/mptcp/token.c
> index 88f0833e92c0c..0c19a93015059 100644
> --- a/net/mptcp/token.c
> +++ b/net/mptcp/token.c
> @@ -352,6 +352,7 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
>  	struct mptcp_sock *ret = NULL;
>  	struct hlist_nulls_node *pos;
>  	int slot, num = 0;
> +	u32 token;
>  
>  	for (slot = *s_slot; slot <= token_mask; *s_num = 0, slot++) {

[Severity: Low]
This is a pre-existing issue and wasn't introduced by this patch, but should
the kernel-doc for @s_num in mptcp_token_iter_next() be corrected? It says:

    * @s_num: start number inside the given lock

The function takes no lock argument. @s_num is the number of entries already
visited in the chain of the current token hash slot, and the for loop above
resets it when moving to the next slot.

>  		struct token_bucket *bucket = &token_hash[slot];
> @@ -374,7 +375,9 @@ struct mptcp_sock *mptcp_token_iter_next(const struct net *net, long *s_slot,
>  			if (!refcount_inc_not_zero_acquire(&sk->sk_refcnt))
>  				continue;
>  
> -			if (hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
> +			token = READ_ONCE(mptcp_sk(sk)->token);

[Severity: High]
Can callers of mptcp_token_iter_next() still see uninitialised msk->pm state
on weakly ordered CPUs when the recycled msk hashes to the same slot?

On passive open the refcount is published before any MPTCP-specific setup, and
the token and pprev are then written with plain stores:

    sk_clone()
        smp_wmb();
        refcount_set(&newsk->sk_refcnt, 2);
    mptcp_sk_clone_init()
        __mptcp_init_sock()
            mptcp_pm_data_init(msk);
        WRITE_ONCE(msk->token, subflow_req->token);
        mptcp_token_accept()
            hlist_nulls_add_head_rcu()
                WRITE_ONCE(n->pprev, &h->first);

The acquire on the refcount only covers stores made before refcount_set(), so
it doesn't cover mptcp_pm_data_init().

The token and pprev loads here have no acquire semantics either. A reader that
reached the object through a stale pointer also has no address dependency on
the release store to the list head.

If the new token maps to the slot being walked, couldn't the reader see a
matching token and a non-NULL pprev, while later pm loads still return the
values that sock_copy() took from the listener?

Accesses made after lock_sock() look safe, but some callers read pm state
before taking the lock, for example:

net/mptcp/pm_kernel.c:mptcp_nl_flush_addrs_list() {
    ...
    if (!mptcp_pm_is_userspace(msk)) {
    ...
}

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
    ...
    info->mptcpi_extra_subflows = READ_ONCE(msk->pm.extra_subflows);
    ...
}

An msk could then be wrongly skipped or selected for an endpoint update, or
diag could report stale values.

Would this need ordering on both sides, such as a write barrier before the msk
is hashed paired with a read barrier after the hashed check in the iterator?
Another option might be to re-validate under bucket->lock after taking the
reference.

> +			if (!token || (token & token_mask) != slot ||
> +			    hlist_nulls_unhashed_lockless(&sk->sk_nulls_node) ||
>  			    !net_eq(sock_net(sk), net)) {
>  				sock_put(sk);
>  				continue;

[Severity: Medium]
Can this continue skip live sockets in the original slot when the token check
in mptcp_token_iter_next() finds that the socket moved to another bucket?

Re-hashing the recycled socket overwrites its next pointer:

include/linux/rculist_nulls.h:hlist_nulls_add_head_rcu() {
    ...
    WRITE_ONCE(n->next, first);
    ...
}

so sk_nulls_for_each_rcu() then follows the other bucket's chain. Each socket
there fails the slot check, and the walk ends on the other bucket's nulls
marker.

mptcp_token_iter_next() doesn't compare get_nulls_value(pos) with slot after
the loop, so it moves on to slot + 1.

For example, if slot A holds X, Y and Z, and X is recycled into slot B while
the reader is on it:

    before this patch: X is returned, the next call re-walks slot A from its
                       head, skips Y and returns Z
    with this patch:   X is rejected, the walk drains slot B's chain, and both
                       Y and Z are skipped

Callers such as mptcp_nl_remove_subflow_and_signal_addr(),
mptcp_nl_flush_addrs_list(), mptcp_pm_nl_set_flags_all() and
mptcp_diag_dump() make a single pass. A skipped msk could keep the subflows
and announcements of a removed endpoint, or be missing from a diag dump.

mptcp_token_get_sock() restarts in both situations, when its re-validation
fails and when the walk ends on a foreign chain:

    if (get_nulls_value(pos) != (token & token_mask))
        goto again;

Documentation/RCU/rculist_nulls.rst describes the same restart.

The missing end-of-chain check predates this patch, but the continue on a
socket known to be on another chain is new.

Should the current slot be restarted here, with num reset to 0 and *s_num
preserved, both when the slot check fails and when the final nulls value
differs from slot?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/tencent_B18CF480B2D00B79FB536280A75524DB2F07%40qq.com
